import '../models/budget.dart';
import '../models/transaction.dart';
import 'currency_converter.dart';

/// Returns every category name a budget for [category] covers — the
/// category itself plus, once sub-categories exist, its children.
typedef CategoryExpander = Set<String> Function(String category);

/// A half-open time window: [start] inclusive, [endExclusive] exclusive.
class PeriodWindow {
  final DateTime start;
  final DateTime endExclusive;

  const PeriodWindow(this.start, this.endExclusive);

  bool contains(DateTime date) =>
      !date.isBefore(start) && date.isBefore(endExclusive);

  /// Whole days left in the window counting today, never less than 1 so a
  /// "per day" figure can always be derived.
  int daysLeft(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final days = endExclusive.difference(today).inHours / 24;
    return days.ceil().clamp(1, 366);
  }
}

/// Where a budget stands in its current period.
class BudgetProgress {
  final Budget budget;
  final double spent;
  final PeriodWindow window;
  final List<Transaction> transactions;

  const BudgetProgress({
    required this.budget,
    required this.spent,
    required this.window,
    required this.transactions,
  });

  double get limit => budget.amount;
  double get remaining => limit - spent;
  bool get isOver => spent > limit;

  /// 0..1 for a progress bar; an empty or zero limit reads as full once
  /// anything is spent, rather than dividing by zero.
  double get ratio {
    if (limit <= 0) return spent > 0 ? 1 : 0;
    return (spent / limit).clamp(0.0, 1.0);
  }

  /// What can still be spent per remaining day without going over.
  double dailyAllowance(DateTime now) {
    if (remaining <= 0) return 0;
    return remaining / window.daysLeft(now);
  }
}

/// Pure budget maths over the transaction ledger. No storage, no Flutter —
/// everything here is a function of its arguments so it can be unit tested
/// and reused by the home card, the budgets screen and budget alerts.
class BudgetCalculator {
  BudgetCalculator._();

  /// The current period window containing [now]. Weeks start on Monday,
  /// matching the app's existing "Week" range filter.
  static PeriodWindow windowFor(BudgetPeriod period, DateTime now) {
    switch (period) {
      case BudgetPeriod.weekly:
        final monday = DateTime(now.year, now.month, now.day)
            .subtract(Duration(days: now.weekday - 1));
        final start = DateTime(monday.year, monday.month, monday.day);
        return PeriodWindow(
            start, DateTime(start.year, start.month, start.day + 7));
      case BudgetPeriod.monthly:
        return PeriodWindow(
            DateTime(now.year, now.month, 1), DateTime(now.year, now.month + 1, 1));
      case BudgetPeriod.yearly:
        return PeriodWindow(DateTime(now.year, 1, 1), DateTime(now.year + 1, 1, 1));
    }
  }

  /// Only real spending counts: income is not spending, and a transfer
  /// between the user's own accounts never left their pocket.
  static bool isSpending(Transaction t) => !t.isIncome && !t.isTransfer;

  static String _norm(String value) => value.trim().toLowerCase();

  static Set<String> _covered(String category, CategoryExpander? expand) {
    final names = expand?.call(category) ?? {category};
    return names.map(_norm).toSet()..add(_norm(category));
  }

  static BudgetProgress progress(
    Budget budget,
    Iterable<Transaction> transactions,
    DateTime now, {
    CategoryExpander? expand,
  }) {
    final window = windowFor(budget.period, now);
    final covered = _covered(budget.category, expand);
    final account = budget.account;

    final matched = transactions
        .where((t) =>
            isSpending(t) &&
            window.contains(t.date) &&
            covered.contains(_norm(t.category)) &&
            (account == null || t.account == account))
        .toList()
      ..sort((a, b) => b.baseAmount.compareTo(a.baseAmount));

    // In the base currency, since a budget can span wallets.
    final spent = matched.fold(0.0, (sum, t) => sum + t.baseAmount);
    return BudgetProgress(
      budget: budget,
      spent: spent,
      window: window,
      transactions: matched,
    );
  }

  /// Total spending in the calendar month containing [now] — what the
  /// overall monthly budget is measured against.
  static double monthSpending(Iterable<Transaction> transactions, DateTime now) {
    final window = windowFor(BudgetPeriod.monthly, now);
    return transactions
        .where((t) => isSpending(t) && window.contains(t.date))
        .fold(0.0, (sum, t) => sum + t.baseAmount);
  }
}
