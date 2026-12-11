import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/utils/analytics_calculator.dart';
import 'package:aspends_tracker/core/utils/category_tree.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction _tx(double amount, DateTime date,
        {String category = 'Food',
        String account = 'Cash',
        bool isIncome = false,
        bool isTransfer = false}) =>
    Transaction(
      amount: amount,
      note: '',
      category: category,
      account: account,
      date: date,
      isIncome: isIncome,
      isTransfer: isTransfer,
    );

void main() {
  // Wednesday 16 Sep 2026.
  final now = DateTime(2026, 9, 16, 14);

  group('AnalyticsPeriod', () {
    test('containing() finds each kind of period', () {
      AnalyticsPeriod p(AnalyticsRange r) => AnalyticsPeriod.containing(r, now);
      expect(p(AnalyticsRange.day).start, DateTime(2026, 9, 16));
      expect(p(AnalyticsRange.day).endExclusive, DateTime(2026, 9, 17));
      expect(p(AnalyticsRange.week).start, DateTime(2026, 9, 14));
      expect(p(AnalyticsRange.week).endExclusive, DateTime(2026, 9, 21));
      expect(p(AnalyticsRange.month).start, DateTime(2026, 9, 1));
      expect(p(AnalyticsRange.month).endExclusive, DateTime(2026, 10, 1));
      expect(p(AnalyticsRange.year).endExclusive, DateTime(2027, 1, 1));
      expect(p(AnalyticsRange.month).days, 30);
      expect(p(AnalyticsRange.year).days, 365);
    });

    test('previous and next walk whole periods, across year ends', () {
      final jan = AnalyticsPeriod.containing(
          AnalyticsRange.month, DateTime(2026, 1, 31));
      expect(jan.previous.start, DateTime(2025, 12, 1));
      expect(jan.next.start, DateTime(2026, 2, 1));
      expect(jan.next.days, 28);
      expect(jan.next.previous.start, jan.start);

      final week = AnalyticsPeriod.containing(
          AnalyticsRange.week, DateTime(2026, 1, 1));
      expect(week.start, DateTime(2025, 12, 29));
      expect(week.previous.start, DateTime(2025, 12, 22));
      expect(week.next.start, DateTime(2026, 1, 5));

      final day =
          AnalyticsPeriod.containing(AnalyticsRange.day, DateTime(2026, 3, 1));
      expect(day.previous.start, DateTime(2026, 2, 28));
    });

    test('isCurrent', () {
      final month = AnalyticsPeriod.containing(AnalyticsRange.month, now);
      expect(month.isCurrent(now), isTrue);
      expect(month.previous.isCurrent(now), isFalse);
      expect(AnalyticsPeriod.containing(AnalyticsRange.all, now).isCurrent(now),
          isTrue);
    });
  });

  group('summarise', () {
    final tree = CategoryTree(
        ['Food', 'Groceries', 'Travel'], {'Groceries': 'Food'});
    final txs = [
      _tx(5000, DateTime(2026, 9, 1, 9), isIncome: true, category: 'Salary'),
      _tx(300, DateTime(2026, 9, 2, 13)), // Wed
      _tx(200, DateTime(2026, 9, 9, 13), category: 'Groceries'), // Wed
      _tx(100, DateTime(2026, 9, 14, 20), category: 'Travel'), // Mon
      _tx(900, DateTime(2026, 9, 10), isTransfer: true),
      _tx(400, DateTime(2026, 8, 20)), // previous month
      _tx(1000, DateTime(2026, 8, 1), isIncome: true, category: 'Salary'),
      _tx(70, DateTime(2026, 9, 3), account: 'Card'),
    ];
    final month = AnalyticsPeriod.containing(AnalyticsRange.month, now);

    test('totals, deltas and the daily average', () {
      final s = AnalyticsCalculator.summarise(txs, month, now: now, tree: tree);
      expect(s.income, 5000);
      expect(s.spending, 670);
      expect(s.net, 4330);
      expect(s.previousSpending, 400);
      expect(s.spendingChange, closeTo(0.675, 1e-9));
      expect(s.incomeChange, 4.0);
      expect(s.elapsedDays, 16, reason: '1st to 16th so far');
      expect(s.averagePerDay, 670 / 16);
      expect(s.transactions.length, 6, reason: 'transfer listed, not summed');
      expect(s.transactions.first.date, DateTime(2026, 9, 14, 20));
    });

    test('categories roll sub-categories up and sort largest first', () {
      final s = AnalyticsCalculator.summarise(txs, month, now: now, tree: tree);
      expect(s.categories.map((c) => c.name), ['Food', 'Travel']);
      final food = s.categories.first;
      expect(food.amount, 570);
      expect(food.count, 3);
      expect(food.share, closeTo(570 / 670, 1e-9));
      expect(s.categories.fold(0.0, (a, c) => a + c.share), closeTo(1, 1e-9));
    });

    test('an account filter limits everything to that wallet', () {
      final s = AnalyticsCalculator.summarise(txs, month,
          now: now, tree: tree, account: 'Card');
      expect(s.spending, 70);
      expect(s.income, 0);
      expect(s.previousSpending, 0);
      expect(s.spendingChange, isNull);
    });

    test('weekday totals are Monday-first', () {
      final s = AnalyticsCalculator.summarise(txs, month, now: now, tree: tree);
      expect(s.weekdaySpending, [100, 0, 500, 70, 0, 0, 0]);
    });

    test('a finished period averages over all its days', () {
      final s = AnalyticsCalculator.summarise(txs, month.previous, now: now);
      expect(s.elapsedDays, 31);
      expect(s.spending, 400);
    });

    test('all time has no comparison and averages from the first entry', () {
      final all = AnalyticsPeriod.containing(AnalyticsRange.all, now);
      final s = AnalyticsCalculator.summarise(txs, all, now: now);
      expect(s.previousSpending, isNull);
      expect(s.spendingChange, isNull);
      expect(s.elapsedDays, 47); // 1 Aug .. 16 Sep inclusive
      expect(s.buckets.map((b) => b.start),
          [DateTime(2026, 8, 1), DateTime(2026, 9, 1)]);
    });

    test('an empty ledger summarises to zeros', () {
      final s = AnalyticsCalculator.summarise(const [], month, now: now);
      expect(s.isEmpty, isTrue);
      expect(s.averagePerDay, 0);
      expect(s.savingsRate, isNull);
      expect(s.categories, isEmpty);
      expect(s.buckets.length, 5);
    });
  });

  group('buckets', () {
    List<FlowBucket> buckets(AnalyticsRange range, List<Transaction> txs) =>
        AnalyticsCalculator.summarise(
                txs, AnalyticsPeriod.containing(range, now), now: now)
            .buckets;

    test('a day is six 4-hour blocks', () {
      final b = buckets(AnalyticsRange.day, [
        _tx(10, DateTime(2026, 9, 16, 3, 59)),
        _tx(20, DateTime(2026, 9, 16, 4)),
        _tx(30, DateTime(2026, 9, 16, 23, 59), isIncome: true),
      ]);
      expect(b.length, 6);
      expect(b.map((x) => x.spending), [10, 20, 0, 0, 0, 0]);
      expect(b.last.income, 30);
      expect(b.first.unit, BucketUnit.hours);
    });

    test('a week is seven days', () {
      final b = buckets(AnalyticsRange.week,
          [_tx(10, DateTime(2026, 9, 14)), _tx(5, DateTime(2026, 9, 20, 23))]);
      expect(b.length, 7);
      expect(b.first.spending, 10);
      expect(b.last.spending, 5);
    });

    test('a month is split into weeks starting on the 1st', () {
      final b = buckets(AnalyticsRange.month, [
        _tx(1, DateTime(2026, 9, 7)),
        _tx(2, DateTime(2026, 9, 8)),
        _tx(4, DateTime(2026, 9, 29)),
        _tx(8, DateTime(2026, 9, 30)),
      ]);
      expect(b.map((x) => x.start.day), [1, 8, 15, 22, 29]);
      expect(b.map((x) => x.spending), [1, 2, 0, 0, 12]);
    });

    test('a year is twelve months, and transfers are left out', () {
      final b = buckets(AnalyticsRange.year, [
        _tx(10, DateTime(2026, 1, 31)),
        _tx(99, DateTime(2026, 2, 1), isTransfer: true),
        _tx(7, DateTime(2026, 12, 31, 23)),
      ]);
      expect(b.length, 12);
      expect(b[0].spending, 10);
      expect(b[1].spending, 0);
      expect(b[11].spending, 7);
    });

    test('all time switches from months to years for a long history', () {
      final short = buckets(AnalyticsRange.all,
          [_tx(1, DateTime(2025, 6, 1)), _tx(1, DateTime(2026, 9, 1))]);
      expect(short.first.unit, BucketUnit.month);
      expect(short.length, 16);

      final long = buckets(AnalyticsRange.all,
          [_tx(1, DateTime(2022, 6, 1)), _tx(2, DateTime(2026, 9, 1))]);
      expect(long.first.unit, BucketUnit.year);
      expect(long.map((x) => x.start.year), [2022, 2023, 2024, 2025, 2026]);
      expect(long.last.spending, 2);
    });
  });
}
