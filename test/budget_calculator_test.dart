import 'package:aspends_tracker/core/models/budget.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/utils/budget_calculator.dart';
import 'package:aspends_tracker/core/utils/json_reader.dart';
import 'package:aspends_tracker/core/utils/money_format.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction _tx(
  double amount,
  DateTime date, {
  String category = 'Food',
  String account = 'Cash',
  bool isIncome = false,
  bool isTransfer = false,
}) =>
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
  final now = DateTime(2026, 9, 16, 14, 30);

  group('windowFor', () {
    test('weekly runs Monday to the next Monday', () {
      final w = BudgetCalculator.windowFor(BudgetPeriod.weekly, now);
      expect(w.start, DateTime(2026, 9, 14));
      expect(w.endExclusive, DateTime(2026, 9, 21));
    });

    test('monthly covers the calendar month, including December rollover',
        () {
      final w = BudgetCalculator.windowFor(
          BudgetPeriod.monthly, DateTime(2026, 12, 31, 23, 59));
      expect(w.start, DateTime(2026, 12, 1));
      expect(w.endExclusive, DateTime(2027, 1, 1));
      expect(w.contains(DateTime(2026, 12, 31, 23, 59, 59)), isTrue);
      expect(w.contains(DateTime(2027, 1, 1)), isFalse);
    });

    test('yearly covers the calendar year', () {
      final w = BudgetCalculator.windowFor(BudgetPeriod.yearly, now);
      expect(w.start, DateTime(2026, 1, 1));
      expect(w.endExclusive, DateTime(2027, 1, 1));
    });

    test('daysLeft counts today and never drops below one', () {
      final w = BudgetCalculator.windowFor(BudgetPeriod.monthly, now);
      expect(w.daysLeft(now), 15); // 16th..30th inclusive
      expect(w.daysLeft(DateTime(2026, 9, 30, 23)), 1);
    });
  });

  group('progress', () {
    final budget = Budget(category: 'Food', amount: 1000);

    test('sums only spending in the category and period', () {
      final p = BudgetCalculator.progress(
        budget,
        [
          _tx(200, DateTime(2026, 9, 1)),
          _tx(300, DateTime(2026, 9, 16), category: ' food '),
          _tx(999, DateTime(2026, 8, 31, 23, 59)), // previous month
          _tx(999, DateTime(2026, 9, 5), category: 'Travel'),
          _tx(999, DateTime(2026, 9, 5), isIncome: true),
          _tx(999, DateTime(2026, 9, 5), isTransfer: true),
        ],
        now,
      );
      expect(p.spent, 500);
      expect(p.remaining, 500);
      expect(p.ratio, 0.5);
      expect(p.isOver, isFalse);
      expect(p.transactions.map((t) => t.amount), [300, 200]);
    });

    test('an account budget ignores other accounts', () {
      final scoped = Budget(category: 'Food', amount: 100, account: 'Card');
      final p = BudgetCalculator.progress(
        scoped,
        [
          _tx(40, DateTime(2026, 9, 2), account: 'Card'),
          _tx(70, DateTime(2026, 9, 2), account: 'Cash'),
        ],
        now,
      );
      expect(p.spent, 40);
    });

    test('over budget clamps the ratio and zeroes the daily allowance', () {
      final p = BudgetCalculator.progress(
          budget, [_tx(1500, DateTime(2026, 9, 2))], now);
      expect(p.isOver, isTrue);
      expect(p.ratio, 1.0);
      expect(p.dailyAllowance(now), 0);
    });

    test('daily allowance spreads what is left over the remaining days', () {
      final p = BudgetCalculator.progress(
          budget, [_tx(250, DateTime(2026, 9, 2))], now);
      expect(p.dailyAllowance(now), 750 / 15);
    });

    test('a zero limit does not divide by zero', () {
      final zero = Budget(category: 'Food', amount: 0);
      expect(BudgetCalculator.progress(zero, const [], now).ratio, 0);
      expect(
          BudgetCalculator.progress(zero, [_tx(1, DateTime(2026, 9, 2))], now)
              .ratio,
          1);
    });

    test('expand lets a parent budget cover its sub-categories', () {
      final p = BudgetCalculator.progress(
        budget,
        [
          _tx(100, DateTime(2026, 9, 2), category: 'Groceries'),
          _tx(50, DateTime(2026, 9, 2), category: 'Food'),
        ],
        now,
        expand: (c) => {c, 'Groceries'},
      );
      expect(p.spent, 150);
    });
  });

  test('monthSpending excludes income and transfers', () {
    final total = BudgetCalculator.monthSpending([
      _tx(100, DateTime(2026, 9, 1)),
      _tx(50, DateTime(2026, 9, 30, 23, 59), category: 'Travel'),
      _tx(500, DateTime(2026, 9, 3), isIncome: true),
      _tx(500, DateTime(2026, 9, 3), isTransfer: true),
      _tx(500, DateTime(2026, 10, 1)),
    ], now);
    expect(total, 150);
  });

  group('Budget json', () {
    test('round trips', () {
      final b = Budget(
          category: 'Food',
          amount: 250.5,
          periodName: BudgetPeriod.weekly.name,
          account: 'Card');
      final copy = Budget.fromJson(b.toJson());
      expect(copy.id, b.id);
      expect(copy.category, 'Food');
      expect(copy.amount, 250.5);
      expect(copy.period, BudgetPeriod.weekly);
      expect(copy.account, 'Card');
    });

    test('an unknown period falls back to monthly', () {
      final b = Budget.fromJson(
          {'category': 'Food', 'amount': 10, 'period': 'fortnightly'});
      expect(b.period, BudgetPeriod.monthly);
    });

    test('rejects malformed values', () {
      expect(() => Budget.fromJson({'category': 'Food', 'amount': 'lots'}),
          throwsFormatException);
      expect(() => Budget.fromJson({'category': 'Food', 'amount': -5}),
          throwsFormatException);
      expect(
          () => Budget.fromJson({'category': 'Food', 'amount': double.nan}),
          throwsFormatException);
      expect(() => Budget.fromJson({'category': 7, 'amount': 5}),
          throwsFormatException);
      expect(
          () => Budget.fromJson({
                'category': 'x' * (JsonReader.maxTextLength + 1),
                'amount': 5,
              }),
          throwsFormatException);
    });
  });

  group('MoneyFormat.parse', () {
    test('accepts plain, grouped and comma-decimal input', () {
      expect(MoneyFormat.parse('1500'), 1500);
      expect(MoneyFormat.parse(' 1,500.50 '), 1500.5);
      expect(MoneyFormat.parse('12,5'), 12.5);
    });

    test('rejects empty, zero, negative and non-numeric input', () {
      for (final bad in ['', '0', '-5', 'abc', '1e400', '..']) {
        expect(MoneyFormat.parse(bad), isNull, reason: bad);
      }
    });
  });
}
