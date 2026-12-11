import '../models/transaction.dart';
import 'category_tree.dart';
import 'currency_converter.dart';
import 'trend_calculator.dart';

/// The spans the analytics screen can show.
enum AnalyticsRange { day, week, month, year, all }

/// One concrete span of time: [start] inclusive, [endExclusive] exclusive.
/// Weeks start on Monday, matching the rest of the app.
class AnalyticsPeriod {
  final AnalyticsRange range;
  final DateTime start;
  final DateTime endExclusive;

  const AnalyticsPeriod(this.range, this.start, this.endExclusive);

  /// The period of kind [range] that contains [anchor]. For
  /// [AnalyticsRange.all] the span is unbounded in practice.
  factory AnalyticsPeriod.containing(AnalyticsRange range, DateTime anchor) {
    final d = DateTime(anchor.year, anchor.month, anchor.day);
    switch (range) {
      case AnalyticsRange.day:
        return AnalyticsPeriod(range, d, DateTime(d.year, d.month, d.day + 1));
      case AnalyticsRange.week:
        final monday = DateTime(d.year, d.month, d.day - (d.weekday - 1));
        return AnalyticsPeriod(range, monday,
            DateTime(monday.year, monday.month, monday.day + 7));
      case AnalyticsRange.month:
        return AnalyticsPeriod(range, DateTime(d.year, d.month, 1),
            DateTime(d.year, d.month + 1, 1));
      case AnalyticsRange.year:
        return AnalyticsPeriod(
            range, DateTime(d.year, 1, 1), DateTime(d.year + 1, 1, 1));
      case AnalyticsRange.all:
        return AnalyticsPeriod(range, DateTime(1970), DateTime(9999));
    }
  }

  bool contains(DateTime date) =>
      !date.isBefore(start) && date.isBefore(endExclusive);

  bool get isAllTime => range == AnalyticsRange.all;

  /// The period of the same kind immediately before this one.
  AnalyticsPeriod get previous => isAllTime
      ? this
      : AnalyticsPeriod.containing(
          range, start.subtract(const Duration(hours: 12)));

  /// The period of the same kind immediately after this one.
  AnalyticsPeriod get next =>
      isAllTime ? this : AnalyticsPeriod.containing(range, endExclusive);

  /// True when [now] falls inside this period — there is nothing "next" to
  /// browse to from the current period.
  bool isCurrent(DateTime now) => isAllTime || contains(now);

  /// Calendar days in the period.
  int get days => isAllTime ? 0 : _daysBetween(start, endExclusive);

  static int _daysBetween(DateTime a, DateTime b) =>
      DateTime.utc(b.year, b.month, b.day)
          .difference(DateTime.utc(a.year, a.month, a.day))
          .inDays;
}

/// A top-level category's share of the period's spending.
class CategoryShare {
  final String name;
  final double amount;
  final int count;

  /// 0..1 of total spending.
  final double share;

  const CategoryShare(this.name, this.amount, this.count, this.share);
}

/// How a [FlowBucket] is sized, which decides how its label is written.
enum BucketUnit { hours, day, weekOfMonth, month, year }

/// Income and spending inside one slice of the period.
class FlowBucket {
  final DateTime start;
  final BucketUnit unit;
  final double income;
  final double spending;

  const FlowBucket(this.start, this.unit, this.income, this.spending);

  FlowBucket _plus(double income, double spending) =>
      FlowBucket(start, unit, this.income + income, this.spending + spending);
}

/// Everything the analytics screen shows for one period, computed once.
///
/// All amounts are in the base currency, transfers between the user's own
/// wallets are left out, and sub-categories are rolled up into their parent.
class AnalyticsSummary {
  final AnalyticsPeriod period;
  final List<Transaction> transactions;
  final double income;
  final double spending;

  /// Spending and income in the period before, or null when there is no
  /// "before" (all time).
  final double? previousSpending;
  final double? previousIncome;

  /// Days used for the daily average: the days of the period that have
  /// already happened, or for all time the days since the first entry.
  final int elapsedDays;

  /// Largest first.
  final List<CategoryShare> categories;
  final List<FlowBucket> buckets;

  /// Total spending per weekday, Monday first.
  final List<double> weekdaySpending;
  final List<NetFlowPoint> netFlow;

  const AnalyticsSummary({
    required this.period,
    required this.transactions,
    required this.income,
    required this.spending,
    required this.previousSpending,
    required this.previousIncome,
    required this.elapsedDays,
    required this.categories,
    required this.buckets,
    required this.weekdaySpending,
    required this.netFlow,
  });

  double get net => income - spending;
  double get averagePerDay => elapsedDays <= 0 ? 0 : spending / elapsedDays;
  double? get savingsRate => TrendCalculator.savingsRate(income, spending);
  bool get isEmpty => transactions.isEmpty;

  /// Relative change against the previous period, e.g. 0.12 for 12% more.
  /// Null when there is nothing to compare with.
  static double? change(double current, double? previous) =>
      previous == null || previous <= 0 ? null : (current - previous) / previous;

  double? get spendingChange => change(spending, previousSpending);
  double? get incomeChange => change(income, previousIncome);
}

/// Pure aggregation for the analytics screen.
class AnalyticsCalculator {
  AnalyticsCalculator._();

  /// Summarises [all] for [period]. [account] limits everything to one
  /// wallet (a transfer counts for a wallet only as money in or out of it,
  /// so it stays excluded). [tree] rolls sub-categories up.
  static AnalyticsSummary summarise(
    Iterable<Transaction> all,
    AnalyticsPeriod period, {
    required DateTime now,
    String? account,
    CategoryTree tree = CategoryTree.empty,
  }) {
    final previous = period.isAllTime ? null : period.previous;
    final inPeriod = <Transaction>[];
    var income = 0.0, spending = 0.0;
    var prevIncome = 0.0, prevSpending = 0.0;
    DateTime? first;

    for (final t in all) {
      if (account != null && t.account != account) continue;
      if (period.contains(t.date)) {
        inPeriod.add(t);
        if (first == null || t.date.isBefore(first)) first = t.date;
        if (TrendCalculator.isIncome(t)) income += t.baseAmount;
        if (TrendCalculator.isSpending(t)) spending += t.baseAmount;
      } else if (previous != null && previous.contains(t.date)) {
        if (TrendCalculator.isIncome(t)) prevIncome += t.baseAmount;
        if (TrendCalculator.isSpending(t)) prevSpending += t.baseAmount;
      }
    }
    inPeriod.sort((a, b) => b.date.compareTo(a.date));

    return AnalyticsSummary(
      period: period,
      transactions: inPeriod,
      income: income,
      spending: spending,
      previousIncome: previous == null ? null : prevIncome,
      previousSpending: previous == null ? null : prevSpending,
      elapsedDays: _elapsedDays(period, now, first),
      categories: _categories(inPeriod, spending, tree),
      buckets: _buckets(inPeriod, period),
      weekdaySpending: _weekdays(inPeriod),
      netFlow: TrendCalculator.cumulativeNetFlow(inPeriod),
    );
  }

  static int _elapsedDays(AnalyticsPeriod period, DateTime now, DateTime? first) {
    final today = DateTime(now.year, now.month, now.day + 1);
    if (period.isAllTime) {
      if (first == null) return 0;
      return AnalyticsPeriod._daysBetween(first, today).clamp(1, 1 << 30);
    }
    // A period still in progress is averaged over the days so far, not the
    // days it will eventually have.
    final end = today.isBefore(period.endExclusive) ? today : period.endExclusive;
    return AnalyticsPeriod._daysBetween(period.start, end).clamp(1, 1 << 30);
  }

  static List<CategoryShare> _categories(
      List<Transaction> txs, double total, CategoryTree tree) {
    final amount = <String, double>{};
    final count = <String, int>{};
    for (final t in txs) {
      if (!TrendCalculator.isSpending(t)) continue;
      final root = tree.rootOf(t.category);
      amount[root] = (amount[root] ?? 0) + t.baseAmount;
      count[root] = (count[root] ?? 0) + 1;
    }
    return [
      for (final e in amount.entries)
        CategoryShare(
            e.key, e.value, count[e.key]!, total <= 0 ? 0 : e.value / total),
    ]..sort((a, b) => b.amount.compareTo(a.amount));
  }

  static List<double> _weekdays(List<Transaction> txs) {
    final totals = List<double>.filled(7, 0);
    for (final t in txs) {
      if (TrendCalculator.isSpending(t)) {
        totals[t.date.weekday - 1] += t.baseAmount;
      }
    }
    return totals;
  }

  /// Slices the period so the bar chart has a readable number of columns:
  /// 4-hour blocks for a day, days for a week, weeks for a month, months
  /// for a year, and months or years for all time. Empty slices are kept so
  /// gaps in activity show as gaps.
  static List<FlowBucket> _buckets(
      List<Transaction> txs, AnalyticsPeriod period) {
    final starts = <DateTime>[];
    late final BucketUnit unit;
    late final DateTime Function(DateTime) bucketOf;
    final s = period.start;

    switch (period.range) {
      case AnalyticsRange.day:
        unit = BucketUnit.hours;
        for (var h = 0; h < 24; h += 4) {
          starts.add(DateTime(s.year, s.month, s.day, h));
        }
        bucketOf = (d) => DateTime(d.year, d.month, d.day, d.hour - d.hour % 4);
      case AnalyticsRange.week:
        unit = BucketUnit.day;
        for (var i = 0; i < 7; i++) {
          starts.add(DateTime(s.year, s.month, s.day + i));
        }
        bucketOf = (d) => DateTime(d.year, d.month, d.day);
      case AnalyticsRange.month:
        unit = BucketUnit.weekOfMonth;
        final last = DateTime(s.year, s.month + 1, 0).day;
        for (var day = 1; day <= last; day += 7) {
          starts.add(DateTime(s.year, s.month, day));
        }
        bucketOf = (d) => DateTime(d.year, d.month, d.day - (d.day - 1) % 7);
      case AnalyticsRange.year:
        unit = BucketUnit.month;
        for (var m = 1; m <= 12; m++) {
          starts.add(DateTime(s.year, m, 1));
        }
        bucketOf = (d) => DateTime(d.year, d.month, 1);
      case AnalyticsRange.all:
        if (txs.isEmpty) return const [];
        final dates = txs.map((t) => t.date);
        final first = dates.reduce((a, b) => a.isBefore(b) ? a : b);
        final last = dates.reduce((a, b) => a.isAfter(b) ? a : b);
        final months =
            (last.year - first.year) * 12 + last.month - first.month + 1;
        if (months <= 18) {
          unit = BucketUnit.month;
          for (var i = 0; i < months; i++) {
            starts.add(DateTime(first.year, first.month + i, 1));
          }
          bucketOf = (d) => DateTime(d.year, d.month, 1);
        } else {
          unit = BucketUnit.year;
          for (var y = first.year; y <= last.year; y++) {
            starts.add(DateTime(y, 1, 1));
          }
          bucketOf = (d) => DateTime(d.year, 1, 1);
        }
    }

    final byStart = {for (final b in starts) b: FlowBucket(b, unit, 0, 0)};
    for (final t in txs) {
      if (t.isTransfer) continue;
      final key = bucketOf(t.date);
      final bucket = byStart[key];
      if (bucket == null) continue;
      byStart[key] = t.isIncome
          ? bucket._plus(t.baseAmount, 0)
          : bucket._plus(0, t.baseAmount);
    }
    return [for (final b in starts) byStart[b]!];
  }
}
