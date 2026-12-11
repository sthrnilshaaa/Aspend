import 'package:hive/hive.dart';

import '../utils/id_generator.dart';
import '../utils/json_reader.dart';

part 'budget.g.dart';

/// How often a [Budget] resets. Stored by [name], never by index, so
/// reordering or adding values can't silently change saved budgets.
enum BudgetPeriod {
  weekly,
  monthly,
  yearly;

  static BudgetPeriod fromName(String? name) => BudgetPeriod.values.firstWhere(
        (p) => p.name == name,
        orElse: () => BudgetPeriod.monthly,
      );
}

/// A spending limit for one expense category that renews every [period].
///
/// The amount already spent is never stored: it is derived from the
/// transaction ledger each time (see `BudgetCalculator`), so editing or
/// deleting a transaction can't leave a budget out of step.
@HiveType(typeId: 6)
class Budget extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String category;

  @HiveField(2)
  double amount;

  /// A [BudgetPeriod.name].
  @HiveField(3)
  String periodName;

  /// Limits the budget to one account/wallet; null covers every account.
  @HiveField(4)
  String? account;

  @HiveField(5)
  DateTime createdAt;

  Budget({
    String? id,
    required this.category,
    required this.amount,
    String? periodName,
    this.account,
    DateTime? createdAt,
  })  : id = id ?? IdGenerator.newId(),
        periodName = periodName ?? BudgetPeriod.monthly.name,
        createdAt = createdAt ?? DateTime.now();

  BudgetPeriod get period => BudgetPeriod.fromName(periodName);

  /// A detached copy keeping the same [id], safe to store as a new record.
  Budget copy() => Budget(
        id: id,
        category: category,
        amount: amount,
        periodName: periodName,
        account: account,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'amount': amount,
        'period': periodName,
        'account': account,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Budget.fromJson(Map<String, dynamic> json) => Budget(
        id: JsonReader.optionalString(json, 'id'),
        category: JsonReader.string(json, 'category'),
        amount: JsonReader.amount(json, 'amount'),
        periodName:
            BudgetPeriod.fromName(JsonReader.optionalString(json, 'period'))
                .name,
        account: JsonReader.optionalString(json, 'account'),
        createdAt: JsonReader.optionalDate(json, 'createdAt'),
      );
}
