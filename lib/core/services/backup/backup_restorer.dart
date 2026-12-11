import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

import '../../const/app_constants.dart';
import '../../models/budget.dart';
import '../../models/goal.dart';
import '../../models/recurring_rule.dart';
import '../../models/person.dart';
import '../../models/person_transaction.dart';
import '../../models/transaction.dart';
import '../../repositories/settings_repository.dart';
import '../../utils/currency_converter.dart';
import 'backup_data.dart';

/// How records that already exist on this device are treated on restore.
enum RestoreStrategy {
  /// Keep what is here; add only what is missing.
  merge,

  /// Add what is missing and update matching records from the backup.
  overwrite,
}

/// Writes a parsed [BackupData] into the app's Hive boxes.
///
/// Everything is validated before this runs, so the only failures left are
/// storage errors. If one happens part-way, every box is put back exactly
/// as it was — same records under the same keys — and the photos extracted
/// for this restore are deleted.
class BackupRestorer {
  static const String _balanceKey = 'currentBalance';

  Box<Transaction> get _txBox =>
      Hive.box<Transaction>(AppConstants.transactionsBox);
  Box<Person> get _peopleBox => Hive.box<Person>(AppConstants.peopleBox);
  Box<PersonTransaction> get _personTxBox =>
      Hive.box<PersonTransaction>(AppConstants.personTransactionsBox);
  Box<Budget> get _budgetBox => Hive.box<Budget>(AppConstants.budgetsBox);
  Box<Goal> get _goalBox => Hive.box<Goal>(AppConstants.goalsBox);
  Box<GoalItem> get _goalItemBox =>
      Hive.box<GoalItem>(AppConstants.goalItemsBox);
  Box<RecurringRule> get _recurringBox =>
      Hive.box<RecurringRule>(AppConstants.recurringBox);
  Box get _settingsBox => Hive.box(AppConstants.settingsBox);
  Box<double> get _balanceBox => Hive.box<double>(AppConstants.balanceBox);

  /// [images] maps an archive entry name to the file it was extracted to.
  Future<void> apply(
    BackupData data, {
    required RestoreStrategy strategy,
    Map<String, String> images = const {},
  }) async {
    final snapshot = _Snapshot.take(this);
    try {
      await _apply(data, strategy, images);
    } catch (e) {
      debugPrint('Restore failed, rolling back: $e');
      await snapshot.restore(this);
      for (final path in images.values) {
        try {
          await File(path).delete();
        } catch (_) {}
      }
      rethrow;
    }
  }

  Future<void> _apply(
    BackupData data,
    RestoreStrategy strategy,
    Map<String, String> images,
  ) async {
    final overwrite = strategy == RestoreStrategy.overwrite;
    final ledgerWasEmpty = _txBox.isEmpty;
    final balanceBefore = _balanceBox.get(_balanceKey) ?? 0.0;
    // Transactions whose effect on the total must be added (+1) or taken
    // back out (-1). Summed at the end, once the restored settings say
    // which currency each wallet holds.
    final balanceChanges = <(Transaction, double)>[];

    // --- Transactions -----------------------------------------------------
    final existingTx = <String, Transaction>{
      for (final t in _txBox.values) _txSignature(t): t,
    };
    final txKeyMap = <int, int>{};
    final addedTx = <BackupTransaction>[];

    for (final item in data.transactions) {
      final incoming = item.transaction
        ..imagePaths = _resolveImages(item.transaction.imagePaths, images,
            legacy: data.formatVersion < 2);
      final match = existingTx[_txSignature(incoming)];
      if (match == null) {
        final key = await _txBox.add(incoming);
        balanceChanges.add((incoming, 1));
        addedTx.add(item);
        if (item.oldKey != null) txKeyMap[item.oldKey!] = key;
      } else {
        if (overwrite) {
          balanceChanges.add((match.copy(), -1));
          balanceChanges.add((match, 1));
          match
            ..imagePaths = incoming.imagePaths
            ..bankName = incoming.bankName
            ..reference = incoming.reference
            ..balanceAfter = incoming.balanceAfter
            ..originalText = incoming.originalText
            ..source = incoming.source
            ..isTransfer = incoming.isTransfer
            ..toAccount = incoming.toAccount;
          await match.save();
        }
        if (item.oldKey != null) txKeyMap[item.oldKey!] = match.key as int;
      }
    }

    // --- People -----------------------------------------------------------
    final existingPeople = <String, Person>{
      for (final p in _peopleBox.values) p.name.trim().toLowerCase(): p,
    };
    for (final incoming in data.people) {
      incoming.photoPath = _resolveImage(incoming.photoPath, images,
          legacy: data.formatVersion < 2);
      final nameKey = incoming.name.trim().toLowerCase();
      final match = existingPeople[nameKey];
      if (match == null) {
        await _peopleBox.add(incoming);
        existingPeople[nameKey] = incoming;
      } else if (overwrite) {
        match
          ..photoPath = incoming.photoPath ?? match.photoPath
          ..upiId = incoming.upiId ?? match.upiId;
        await match.save();
      }
    }

    // --- Person transactions ---------------------------------------------
    final existingPersonTx = <String, PersonTransaction>{
      for (final t in _personTxBox.values) _personTxSignature(t): t,
    };
    final personTxKeyMap = <int, int>{};
    final addedPersonTx = <BackupPersonTransaction>[];

    for (final item in data.personTransactions) {
      final incoming = item.transaction;
      final match = existingPersonTx[_personTxSignature(incoming)];
      if (match == null) {
        final key = await _personTxBox.add(incoming);
        addedPersonTx.add(item);
        if (item.oldKey != null) personTxKeyMap[item.oldKey!] = key;
      } else {
        if (overwrite) {
          match
            ..category = incoming.category
            ..account = incoming.account;
          await match.save();
        }
        if (item.oldKey != null) {
          personTxKeyMap[item.oldKey!] = match.key as int;
        }
      }
    }

    // --- Links between the two ledgers ------------------------------------
    // Only records added by this restore are linked. A link is set only
    // when the backup named its partner and that partner now exists here;
    // otherwise it stays empty, because a wrong link is worse than none —
    // deleting one side would delete an unrelated record on the other.
    for (final item in addedTx) {
      final partner = personTxKeyMap[item.linkedPersonOldKey];
      if (partner != null) {
        item.transaction.linkedPersonKey = partner;
        await item.transaction.save();
      }
    }
    for (final item in addedPersonTx) {
      final partner = txKeyMap[item.linkedTransactionOldKey];
      if (partner != null) {
        item.transaction.linkedTransactionKey = partner;
        await item.transaction.save();
      }
    }

    // --- Budgets ----------------------------------------------------------
    for (final incoming in data.budgets) {
      final match = _budgetBox.values
          .where((b) =>
              b.id == incoming.id ||
              (b.category.trim().toLowerCase() ==
                      incoming.category.trim().toLowerCase() &&
                  b.account == incoming.account &&
                  b.periodName == incoming.periodName))
          .firstOrNull;
      if (match == null) {
        await _budgetBox.add(incoming);
      } else if (overwrite) {
        match
          ..category = incoming.category
          ..amount = incoming.amount
          ..periodName = incoming.periodName
          ..account = incoming.account;
        await match.save();
      }
    }

    // --- Goals and their checklists ---------------------------------------
    // Matched by id, which survives a backup round trip. A checklist item
    // whose goal isn't present (neither here nor in the backup) is dropped
    // rather than stored where nothing can ever show it.
    final goalsById = <String, Goal>{for (final g in _goalBox.values) g.id: g};
    for (final incoming in data.goals) {
      final match = goalsById[incoming.id];
      if (match == null) {
        await _goalBox.add(incoming);
        goalsById[incoming.id] = incoming;
      } else if (overwrite) {
        match
          ..title = incoming.title
          ..note = incoming.note
          ..targetAmount = incoming.targetAmount
          ..savedAmount = incoming.savedAmount
          ..deadline = incoming.deadline
          ..pinned = incoming.pinned;
        await match.save();
      }
    }
    final itemsById = <String, GoalItem>{
      for (final i in _goalItemBox.values) i.id: i,
    };
    for (final incoming in data.goalItems) {
      if (!goalsById.containsKey(incoming.goalId)) continue;
      final match = itemsById[incoming.id];
      if (match == null) {
        await _goalItemBox.add(incoming);
        itemsById[incoming.id] = incoming;
      } else if (overwrite) {
        match
          ..title = incoming.title
          ..price = incoming.price
          ..link = incoming.link
          ..done = incoming.done;
        await match.save();
      }
    }

    // --- Recurring rules --------------------------------------------------
    // Matched by id. A restored rule keeps the next-due date it had when
    // the backup was made; occurrences that came due since then are caught
    // up on the next pass, and the per-occurrence reference stops any that
    // the restored ledger already holds from being recorded twice.
    final rulesById = <String, RecurringRule>{
      for (final r in _recurringBox.values) r.id: r,
    };
    for (final incoming in data.recurringRules) {
      final match = rulesById[incoming.id];
      if (match == null) {
        await _recurringBox.add(incoming);
        rulesById[incoming.id] = incoming;
      } else if (overwrite) {
        match
          ..amount = incoming.amount
          ..note = incoming.note
          ..category = incoming.category
          ..account = incoming.account
          ..isIncome = incoming.isIncome
          ..frequencyName = incoming.frequencyName
          ..anchorDay = incoming.anchorDay
          ..endDate = incoming.endDate
          ..autoPost = incoming.autoPost
          ..active = incoming.active
          // Never move a schedule backwards: that would re-post
          // occurrences this device has already dealt with.
          ..nextDue = incoming.nextDue.isAfter(match.nextDue)
              ? incoming.nextDue
              : match.nextDue;
        await match.save();
      }
    }

    // --- Settings ---------------------------------------------------------
    for (final entry in data.settings.entries) {
      final value = _coerceLike(_settingsBox.get(entry.key), entry.value);
      if (value != null) await _settingsBox.put(entry.key, value);
    }

    // --- Balance ----------------------------------------------------------
    // The balance is a stored figure the user may have corrected by hand,
    // not a sum of the ledger. Restoring onto an empty install takes the
    // backup's figure as it was. Merging into existing data instead moves
    // the current balance by exactly what the restore added or changed, so
    // the two ledgers combine without one overwriting the other's total.
    final double newBalance;
    if (ledgerWasEmpty && data.balance != null) {
      newBalance = data.balance!;
    } else {
      final converter = CurrencyConverter.fromSettings(SettingsRepository());
      var balanceDelta = 0.0;
      for (final (t, sign) in balanceChanges) {
        if (t.isTransfer) continue;
        final amount = converter.toBase(t.amount, t.account);
        balanceDelta += sign * (t.isIncome ? amount : -amount);
      }
      newBalance = balanceBefore + balanceDelta;
    }
    await _balanceBox.put(_balanceKey, newBalance);
  }

  static String _txSignature(Transaction t) => [
        t.amount.toStringAsFixed(2),
        t.date.millisecondsSinceEpoch,
        t.note,
        t.category,
        t.account,
        t.isIncome,
      ].join('\u0001');

  static String _personTxSignature(PersonTransaction t) => [
        t.personName,
        t.amount.toStringAsFixed(2),
        t.date.millisecondsSinceEpoch,
        t.note,
        t.isIncome,
      ].join('\u0001');

  /// Turns a path stored in a backup into one valid on this device.
  ///
  /// Version-2 backups store archive entry names, which are swapped for the
  /// extracted file (or dropped when the photo wasn't in the archive).
  /// Version-1 backups stored the original device path; it is kept only if
  /// that exact file is still here, which is true when restoring on the
  /// phone that made the backup.
  static String? _resolveImage(String? path, Map<String, String> images,
      {required bool legacy}) {
    if (path == null) return null;
    if (path.startsWith(BackupFormat.imagesPrefix)) return images[path];
    if (legacy && File(path).existsSync()) return path;
    return null;
  }

  static List<String>? _resolveImages(
      List<String>? paths, Map<String, String> images,
      {required bool legacy}) {
    if (paths == null) return null;
    final resolved = [
      for (final path in paths)
        if (_resolveImage(path, images, legacy: legacy) case final String p) p,
    ];
    return resolved.isEmpty ? null : resolved;
  }

  /// Makes a restored settings value match the type the app already stores
  /// under that key, or returns null to skip it. Without this a backup
  /// holding the wrong type for a known key (text where a number belongs)
  /// would be saved and then crash the app every time it reads the setting.
  static Object? _coerceLike(Object? current, Object? incoming) {
    if (incoming == null) return null;
    if (current == null) return incoming;
    if (current is double) return incoming is num ? incoming.toDouble() : null;
    if (current is int) {
      return incoming is num && incoming == incoming.roundToDouble()
          ? incoming.toInt()
          : null;
    }
    if (current is bool) return incoming is bool ? incoming : null;
    if (current is String) return incoming is String ? incoming : null;
    if (current is List) return incoming is List ? incoming : null;
    if (current is Map) return incoming is Map ? incoming : null;
    return null;
  }
}

/// The state of every box a restore writes to, captured before it starts.
///
/// Records are copied when the snapshot is taken, not when it is used: a
/// restore edits matching records in place, so holding on to the live
/// objects would snapshot the very changes being undone.
class _Snapshot {
  final Map<dynamic, Transaction> transactions;
  final Map<dynamic, Person> people;
  final Map<dynamic, PersonTransaction> personTransactions;
  final Map<dynamic, Budget> budgets;
  final Map<dynamic, Goal> goals;
  final Map<dynamic, GoalItem> goalItems;
  final Map<dynamic, RecurringRule> recurringRules;
  final Map<dynamic, dynamic> settings;
  final double? balance;

  _Snapshot._(this.transactions, this.people, this.personTransactions,
      this.budgets, this.goals, this.goalItems, this.recurringRules,
      this.settings, this.balance);

  factory _Snapshot.take(BackupRestorer r) => _Snapshot._(
        r._txBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._peopleBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._personTxBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._budgetBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._goalBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._goalItemBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        r._recurringBox.toMap().map((k, v) => MapEntry(k, v.copy())),
        Map.of(r._settingsBox.toMap()),
        r._balanceBox.get(BackupRestorer._balanceKey),
      );

  /// Puts every box back under its original keys, so links that refer to
  /// those keys still point at the right records.
  Future<void> restore(BackupRestorer r) async {
    try {
      await r._txBox.clear();
      await r._txBox.putAll(transactions);
      await r._peopleBox.clear();
      await r._peopleBox.putAll(people);
      await r._personTxBox.clear();
      await r._personTxBox.putAll(personTransactions);
      await r._budgetBox.clear();
      await r._budgetBox.putAll(budgets);
      await r._goalBox.clear();
      await r._goalBox.putAll(goals);
      await r._goalItemBox.clear();
      await r._goalItemBox.putAll(goalItems);
      await r._recurringBox.clear();
      await r._recurringBox.putAll(recurringRules);
      await r._settingsBox.clear();
      await r._settingsBox.putAll(settings);
      if (balance == null) {
        await r._balanceBox.delete(BackupRestorer._balanceKey);
      } else {
        await r._balanceBox.put(BackupRestorer._balanceKey, balance!);
      }
    } catch (e) {
      debugPrint('Rollback failed: $e');
    }
  }
}
