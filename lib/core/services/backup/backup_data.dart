import '../../models/budget.dart';
import '../../models/goal.dart';
import '../../models/recurring_rule.dart';
import '../../models/person.dart';
import '../../models/person_transaction.dart';
import '../../models/transaction.dart';
import '../../utils/json_reader.dart';

/// Names and limits that define the backup file format.
class BackupFormat {
  BackupFormat._();

  /// Version 1 was a bare JSON file. Version 2 is a ZIP holding
  /// [jsonEntry] plus the attached photos under [imagesPrefix].
  static const int currentVersion = 2;

  static const String jsonEntry = 'backup.json';
  static const String imagesPrefix = 'images/';

  /// Hard ceilings applied while reading. A backup is a file the user
  /// picked, so it is treated as untrusted: these stop a damaged or crafted
  /// file from exhausting memory or disk during restore.
  static const int maxBackupFileBytes = 512 * 1024 * 1024;
  static const int maxJsonBytes = 64 * 1024 * 1024;
  static const int maxImageBytes = 25 * 1024 * 1024;
  static const int maxImages = 20000;
  static const int maxRecords = 500000;

  /// Settings that describe this device or guard this install rather than
  /// the user's data. They are never written to a backup and never read
  /// from one — otherwise restoring a file could switch the app lock off,
  /// skip onboarding, or claim permissions this device hasn't granted.
  static const Set<String> deviceOnlySettings = {
    'appLockEnabled',
    'introCompleted',
    'introCompletedAt',
    'lastActiveTime',
    'autoDetectionEnabled',
    'isFirstTimeAutoSelection',
    // Depends on this device's notification permission.
    'dailyReminderEnabled',
  };
}

/// A transaction from a backup together with the Hive keys it had in the
/// install that wrote it. Keys are reassigned on restore, so the old ones
/// are carried only to rebuild the links between the two ledgers.
class BackupTransaction {
  final Transaction transaction;
  final int? oldKey;
  final int? linkedPersonOldKey;

  const BackupTransaction(this.transaction, this.oldKey, this.linkedPersonOldKey);
}

class BackupPersonTransaction {
  final PersonTransaction transaction;
  final int? oldKey;
  final int? linkedTransactionOldKey;

  const BackupPersonTransaction(
      this.transaction, this.oldKey, this.linkedTransactionOldKey);
}

/// A fully parsed and validated backup. Building one never touches
/// storage: a malformed file fails here with a [FormatException], before
/// anything in the app's own data has been changed.
class BackupData {
  final int formatVersion;
  final List<BackupTransaction> transactions;
  final List<Person> people;
  final List<BackupPersonTransaction> personTransactions;
  final List<Budget> budgets;
  final List<Goal> goals;
  final List<GoalItem> goalItems;
  final List<RecurringRule> recurringRules;
  final Map<String, dynamic> settings;
  final double? balance;

  const BackupData({
    required this.formatVersion,
    required this.transactions,
    required this.people,
    required this.personTransactions,
    required this.budgets,
    required this.goals,
    required this.goalItems,
    required this.recurringRules,
    required this.settings,
    required this.balance,
  });

  /// Every archive image entry the records refer to.
  Set<String> get referencedImages => {
        for (final t in transactions)
          ...?t.transaction.imagePaths?.where(_isArchiveImage),
        for (final p in people)
          if (p.photoPath != null && _isArchiveImage(p.photoPath!))
            p.photoPath!,
      };

  static bool _isArchiveImage(String path) =>
      path.startsWith(BackupFormat.imagesPrefix);

  factory BackupData.fromJson(Map<String, dynamic> json) {
    final version =
        JsonReader.integer(json, 'formatVersion', fallback: 1, min: 1);
    if (version > BackupFormat.currentVersion) {
      throw const FormatException(
          'This backup was made by a newer version of the app');
    }

    List<Map<String, dynamic>> records(String key) {
      final list = JsonReader.asList(json[key], key);
      if (list.length > BackupFormat.maxRecords) {
        throw FormatException('"$key" has too many entries');
      }
      return [for (final item in list) JsonReader.asMap(item, key)];
    }

    final settingsRaw = json['settings'];
    final settings = <String, dynamic>{};
    if (settingsRaw != null) {
      JsonReader.asMap(settingsRaw, 'settings').forEach((key, value) {
        if (BackupFormat.deviceOnlySettings.contains(key)) return;
        if (_isPlainJson(value, 0)) settings[key] = value;
      });
    }

    return BackupData(
      formatVersion: version,
      transactions: [
        for (final item in records('transactions'))
          BackupTransaction(
            Transaction.fromJson(item),
            JsonReader.optionalInteger(item, 'key'),
            JsonReader.optionalInteger(item, 'linkedPersonKey'),
          ),
      ],
      people: [for (final item in records('people')) Person.fromJson(item)],
      personTransactions: [
        for (final item in records('personTransactions'))
          BackupPersonTransaction(
            PersonTransaction.fromJson(item),
            JsonReader.optionalInteger(item, 'key'),
            JsonReader.optionalInteger(item, 'linkedTransactionKey'),
          ),
      ],
      budgets: [for (final item in records('budgets')) Budget.fromJson(item)],
      goals: [for (final item in records('goals')) Goal.fromJson(item)],
      goalItems: [
        for (final item in records('goalItems')) GoalItem.fromJson(item),
      ],
      recurringRules: [
        for (final item in records('recurringRules'))
          RecurringRule.fromJson(item),
      ],
      settings: settings,
      balance: JsonReader.optionalSignedAmount(json, 'balance'),
    );
  }

  /// True for values built only from JSON primitives, lists and string-keyed
  /// maps, to a sane depth — the only shapes a settings value may have.
  static bool _isPlainJson(Object? value, int depth) {
    if (depth > 6) return false;
    if (value == null || value is bool || value is String) return true;
    if (value is num) return value.isFinite;
    if (value is List) return value.every((v) => _isPlainJson(v, depth + 1));
    if (value is Map) {
      return value.entries.every(
          (e) => e.key is String && _isPlainJson(e.value, depth + 1));
    }
    return false;
  }

  /// Keeps only the settings that are safe and meaningful to carry to
  /// another install, in a form `jsonEncode` accepts.
  static Map<String, dynamic> exportableSettings(Map<dynamic, dynamic> raw) {
    final out = <String, dynamic>{};
    raw.forEach((key, value) {
      if (key is! String) return;
      if (BackupFormat.deviceOnlySettings.contains(key)) return;
      final normalised = _normalise(value);
      if (_isPlainJson(normalised, 0)) out[key] = normalised;
    });
    return out;
  }

  /// Hive hands back `Map<dynamic, dynamic>`; JSON needs string keys.
  static Object? _normalise(Object? value) {
    if (value is Map) {
      return {
        for (final e in value.entries) e.key.toString(): _normalise(e.value),
      };
    }
    if (value is List) return [for (final v in value) _normalise(v)];
    return value;
  }
}
