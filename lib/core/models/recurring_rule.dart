import 'package:hive/hive.dart';

import '../utils/id_generator.dart';
import '../utils/json_reader.dart';

part 'recurring_rule.g.dart';

/// How often a [RecurringRule] repeats. Stored by [name], never by index.
enum RecurrenceFrequency {
  daily,
  weekly,
  monthly,
  yearly;

  static RecurrenceFrequency fromName(String? name) =>
      RecurrenceFrequency.values.firstWhere(
        (f) => f.name == name,
        orElse: () => RecurrenceFrequency.monthly,
      );
}

/// A transaction that repeats on a schedule — rent, salary, a subscription.
///
/// When [autoPost] is on, each occurrence is added to the ledger by itself
/// once its date arrives. When it is off the rule only reminds: the
/// occurrence waits in the "due" list until the user records or skips it.
@HiveType(typeId: 9)
class RecurringRule extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amount;

  @HiveField(2)
  String note;

  @HiveField(3)
  String category;

  @HiveField(4)
  String account;

  @HiveField(5)
  bool isIncome;

  /// A [RecurrenceFrequency.name].
  @HiveField(6)
  String frequencyName;

  /// Day of the month the schedule is anchored to (1–31). Kept separately
  /// from [nextDue] so a rule set for the 31st returns to the 31st after a
  /// shorter month clamps it to the 28th or 30th.
  @HiveField(7)
  int anchorDay;

  /// The next occurrence that has not been recorded or skipped yet
  /// (date only; the time of day is ignored).
  @HiveField(8)
  DateTime nextDue;

  /// Last date an occurrence may fall on; null repeats indefinitely.
  @HiveField(9)
  DateTime? endDate;

  @HiveField(10)
  bool autoPost;

  @HiveField(11)
  bool active;

  @HiveField(12)
  DateTime createdAt;

  RecurringRule({
    String? id,
    required this.amount,
    required this.note,
    required this.category,
    required this.account,
    required this.isIncome,
    String? frequencyName,
    int? anchorDay,
    required DateTime nextDue,
    this.endDate,
    this.autoPost = true,
    this.active = true,
    DateTime? createdAt,
  })  : id = id ?? IdGenerator.newId(),
        frequencyName = frequencyName ?? RecurrenceFrequency.monthly.name,
        nextDue = DateTime(nextDue.year, nextDue.month, nextDue.day),
        anchorDay = anchorDay ?? nextDue.day,
        createdAt = createdAt ?? DateTime.now();

  RecurrenceFrequency get frequency =>
      RecurrenceFrequency.fromName(frequencyName);

  /// A detached copy keeping the same [id], safe to store as a new record.
  RecurringRule copy() => RecurringRule(
        id: id,
        amount: amount,
        note: note,
        category: category,
        account: account,
        isIncome: isIncome,
        frequencyName: frequencyName,
        anchorDay: anchorDay,
        nextDue: nextDue,
        endDate: endDate,
        autoPost: autoPost,
        active: active,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'note': note,
        'category': category,
        'account': account,
        'isIncome': isIncome,
        'frequency': frequencyName,
        'anchorDay': anchorDay,
        'nextDue': nextDue.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'autoPost': autoPost,
        'active': active,
        'createdAt': createdAt.toIso8601String(),
      };

  factory RecurringRule.fromJson(Map<String, dynamic> json) {
    final nextDue = JsonReader.date(json, 'nextDue');
    return RecurringRule(
      id: JsonReader.optionalString(json, 'id'),
      amount: JsonReader.amount(json, 'amount'),
      note: JsonReader.string(json, 'note', fallback: ''),
      category: JsonReader.string(json, 'category'),
      account: JsonReader.string(json, 'account'),
      isIncome: JsonReader.boolean(json, 'isIncome'),
      frequencyName: RecurrenceFrequency.fromName(
              JsonReader.optionalString(json, 'frequency'))
          .name,
      anchorDay: JsonReader.integer(json, 'anchorDay',
          fallback: nextDue.day, min: 1, max: 31),
      nextDue: nextDue,
      endDate: JsonReader.optionalDate(json, 'endDate'),
      autoPost: JsonReader.boolean(json, 'autoPost', fallback: true),
      active: JsonReader.boolean(json, 'active', fallback: true),
      createdAt: JsonReader.optionalDate(json, 'createdAt'),
    );
  }
}
