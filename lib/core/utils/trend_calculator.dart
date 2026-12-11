import '../models/transaction.dart';
import 'currency_converter.dart';

/// The running balance of income minus spending at the end of [day].
class NetFlowPoint {
  final DateTime day;
  final double cumulative;

  const NetFlowPoint(this.day, this.cumulative);
}

/// Spending in a period next to spending in the equally long period
/// immediately before it.
class PeriodComparison {
  final double current;
  final double previous;

  const PeriodComparison(this.current, this.previous);

  /// Relative change, e.g. 0.12 for 12% more. Null when there is nothing
  /// to compare against.
  double? get change => previous <= 0 ? null : (current - previous) / previous;
}

/// Pure trend maths over the ledger, shared by the analytics charts.
class TrendCalculator {
  TrendCalculator._();

  /// Most points drawn on a line chart; longer spans are thinned out.
  static const int maxPoints = 120;

  static bool isIncome(Transaction t) => t.isIncome && !t.isTransfer;
  static bool isSpending(Transaction t) => !t.isIncome && !t.isTransfer;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// One point per day from the first to the last transaction, each holding
  /// the running total so far. Days without transactions carry the previous
  /// value forward, so the line is flat rather than broken. Transfers are
  /// ignored: moving money between your own accounts isn't a flow.
  static List<NetFlowPoint> cumulativeNetFlow(
      Iterable<Transaction> transactions) {
    final byDay = <DateTime, double>{};
    for (final t in transactions) {
      if (t.isTransfer) continue;
      final day = _day(t.date);
      byDay[day] = (byDay[day] ?? 0) + t.baseEffect;
    }
    if (byDay.isEmpty) return const [];

    final days = byDay.keys.toList()..sort();
    final first = days.first;
    final span = days.last.difference(first).inDays;

    final points = <NetFlowPoint>[];
    var running = 0.0;
    for (var i = 0; i <= span; i++) {
      final day = DateTime(first.year, first.month, first.day + i);
      running += byDay[day] ?? 0;
      points.add(NetFlowPoint(day, running));
    }
    return _thin(points);
  }

  static List<NetFlowPoint> _thin(List<NetFlowPoint> points) {
    if (points.length <= maxPoints) return points;
    final step = (points.length / maxPoints).ceil();
    return [
      for (var i = 0; i < points.length - 1; i += step) points[i],
      points.last,
    ];
  }

  /// Spending between [start] and [end] (inclusive of both days) against
  /// the same number of days directly before [start].
  static PeriodComparison spendingVsPrevious(
      Iterable<Transaction> transactions, DateTime start, DateTime end) {
    final from = _day(start);
    final toExclusive = _day(end).add(const Duration(days: 1));
    final length = toExclusive.difference(from).inDays;
    final previousFrom = DateTime(from.year, from.month, from.day - length);

    var current = 0.0, previous = 0.0;
    for (final t in transactions) {
      if (!isSpending(t)) continue;
      if (!t.date.isBefore(from) && t.date.isBefore(toExclusive)) {
        current += t.baseAmount;
      } else if (!t.date.isBefore(previousFrom) && t.date.isBefore(from)) {
        previous += t.baseAmount;
      }
    }
    return PeriodComparison(current, previous);
  }

  /// Share of income that wasn't spent, e.g. 0.25 for 25%. Negative when
  /// spending exceeded income; null when there was no income at all.
  static double? savingsRate(double income, double spending) =>
      income <= 0 ? null : (income - spending) / income;
}
