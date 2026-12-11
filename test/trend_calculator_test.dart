import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/utils/trend_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction _tx(double amount, DateTime date,
        {bool isIncome = false, bool isTransfer = false}) =>
    Transaction(
      amount: amount,
      note: '',
      category: 'c',
      account: 'a',
      date: date,
      isIncome: isIncome,
      isTransfer: isTransfer,
    );

void main() {
  group('cumulativeNetFlow', () {
    test('accumulates by day and carries gaps forward', () {
      final points = TrendCalculator.cumulativeNetFlow([
        _tx(1000, DateTime(2026, 9, 1, 9), isIncome: true),
        _tx(200, DateTime(2026, 9, 1, 18)),
        _tx(300, DateTime(2026, 9, 4)),
        _tx(5000, DateTime(2026, 9, 2), isTransfer: true),
      ]);
      expect(points.map((p) => p.day.day), [1, 2, 3, 4]);
      expect(points.map((p) => p.cumulative), [800, 800, 800, 500]);
    });

    test('is empty with no transactions or only transfers', () {
      expect(TrendCalculator.cumulativeNetFlow(const []), isEmpty);
      expect(
          TrendCalculator.cumulativeNetFlow(
              [_tx(5, DateTime(2026, 9, 2), isTransfer: true)]),
          isEmpty);
    });

    test('crosses month ends and daylight-saving changes without gaps', () {
      final points = TrendCalculator.cumulativeNetFlow([
        _tx(10, DateTime(2026, 2, 27), isIncome: true),
        _tx(10, DateTime(2026, 3, 30), isIncome: true),
      ]);
      expect(points.length, 32);
      expect(points.last.day, DateTime(2026, 3, 30));
      expect(points.last.cumulative, 20);
    });

    test('long spans are thinned but keep the true final total', () {
      final points = TrendCalculator.cumulativeNetFlow([
        for (var i = 0; i < 730; i++)
          _tx(1, DateTime(2024, 1, 1 + i), isIncome: true),
      ]);
      expect(points.length, lessThanOrEqualTo(TrendCalculator.maxPoints + 1));
      expect(points.last.cumulative, 730);
    });
  });

  group('spendingVsPrevious', () {
    final txs = [
      _tx(100, DateTime(2026, 9, 1)),
      _tx(50, DateTime(2026, 9, 7, 23, 59)),
      _tx(60, DateTime(2026, 8, 25)), // previous week
      _tx(40, DateTime(2026, 8, 31, 23, 59)), // previous week
      _tx(999, DateTime(2026, 8, 24, 23, 59)), // too old
      _tx(999, DateTime(2026, 9, 3), isIncome: true),
      _tx(999, DateTime(2026, 9, 3), isTransfer: true),
    ];

    test('compares against the equally long period before', () {
      final c = TrendCalculator.spendingVsPrevious(
          txs, DateTime(2026, 9, 1), DateTime(2026, 9, 7, 15));
      expect(c.current, 150);
      expect(c.previous, 100);
      expect(c.change, 0.5);
    });

    test('has no change figure without earlier spending', () {
      final c = TrendCalculator.spendingVsPrevious(
          [_tx(10, DateTime(2026, 9, 1))],
          DateTime(2026, 9, 1),
          DateTime(2026, 9, 1));
      expect(c.current, 10);
      expect(c.change, isNull);
    });
  });

  test('savingsRate', () {
    expect(TrendCalculator.savingsRate(1000, 750), 0.25);
    expect(TrendCalculator.savingsRate(1000, 1500), -0.5);
    expect(TrendCalculator.savingsRate(0, 100), isNull);
  });
}
