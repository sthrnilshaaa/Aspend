import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/recurring_rule.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/recurring_repository.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/utils/recurrence_calculator.dart';
import 'package:aspends_tracker/core/view_models/recurring_view_model.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

RecurringRule _rule({
  RecurrenceFrequency frequency = RecurrenceFrequency.monthly,
  required DateTime nextDue,
  DateTime? endDate,
  bool autoPost = true,
  bool active = true,
  bool isIncome = false,
  double amount = 100,
}) =>
    RecurringRule(
      amount: amount,
      note: 'Rent',
      category: 'Housing',
      account: 'Bank',
      isIncome: isIncome,
      frequencyName: frequency.name,
      nextDue: nextDue,
      endDate: endDate,
      autoPost: autoPost,
      active: active,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RecurrenceCalculator.next', () {
    test('daily and weekly step by days, across month and year ends', () {
      expect(
          RecurrenceCalculator.next(
              DateTime(2026, 12, 31), RecurrenceFrequency.daily, 31),
          DateTime(2027, 1, 1));
      expect(
          RecurrenceCalculator.next(
              DateTime(2026, 2, 26), RecurrenceFrequency.weekly, 26),
          DateTime(2026, 3, 5));
    });

    test('monthly on the 31st clamps to short months and returns to the 31st',
        () {
      var d = DateTime(2026, 1, 31);
      final seen = <DateTime>[];
      for (var i = 0; i < 4; i++) {
        d = RecurrenceCalculator.next(d, RecurrenceFrequency.monthly, 31);
        seen.add(d);
      }
      expect(seen, [
        DateTime(2026, 2, 28),
        DateTime(2026, 3, 31),
        DateTime(2026, 4, 30),
        DateTime(2026, 5, 31),
      ]);
    });

    test('monthly rolls December into January', () {
      expect(
          RecurrenceCalculator.next(
              DateTime(2026, 12, 15), RecurrenceFrequency.monthly, 15),
          DateTime(2027, 1, 15));
    });

    test('yearly on 29 Feb falls back to the 28th in common years', () {
      expect(
          RecurrenceCalculator.next(
              DateTime(2028, 2, 29), RecurrenceFrequency.yearly, 29),
          DateTime(2029, 2, 28));
      expect(
          RecurrenceCalculator.next(
              DateTime(2031, 2, 28), RecurrenceFrequency.yearly, 29),
          DateTime(2032, 2, 29));
    });
  });

  group('RecurrenceCalculator.dueDates', () {
    final now = DateTime(2026, 9, 16, 14);

    test('lists every occurrence up to and including today', () {
      final rule = _rule(
          frequency: RecurrenceFrequency.weekly,
          nextDue: DateTime(2026, 9, 2));
      expect(RecurrenceCalculator.dueDates(rule, now), [
        DateTime(2026, 9, 2),
        DateTime(2026, 9, 9),
        DateTime(2026, 9, 16),
      ]);
    });

    test('nothing is due for a future, paused or ended rule', () {
      expect(
          RecurrenceCalculator.dueDates(
              _rule(nextDue: DateTime(2026, 9, 17)), now),
          isEmpty);
      expect(
          RecurrenceCalculator.dueDates(
              _rule(nextDue: DateTime(2026, 9, 1), active: false), now),
          isEmpty);
      expect(
          RecurrenceCalculator.dueDates(
              _rule(
                  nextDue: DateTime(2026, 9, 1),
                  endDate: DateTime(2026, 8, 31)),
              now),
          isEmpty);
    });

    test('stops at the end date', () {
      final rule = _rule(
          frequency: RecurrenceFrequency.daily,
          nextDue: DateTime(2026, 9, 10),
          endDate: DateTime(2026, 9, 12));
      expect(RecurrenceCalculator.dueDates(rule, now).length, 3);
    });

    test('a long gap is capped per pass', () {
      final rule = _rule(
          frequency: RecurrenceFrequency.daily, nextDue: DateTime(2020, 1, 1));
      expect(RecurrenceCalculator.dueDates(rule, now).length,
          RecurrenceCalculator.maxCatchUp);
    });
  });

  test('RecurringRule json round trips and rejects bad values', () {
    final rule = _rule(
        nextDue: DateTime(2026, 1, 31, 17, 45),
        endDate: DateTime(2027, 1, 1),
        autoPost: false);
    expect(rule.nextDue, DateTime(2026, 1, 31), reason: 'time is dropped');
    final copy = RecurringRule.fromJson(rule.toJson());
    expect(copy.id, rule.id);
    expect(copy.anchorDay, 31);
    expect(copy.frequency, RecurrenceFrequency.monthly);
    expect(copy.endDate, DateTime(2027, 1, 1));
    expect(copy.autoPost, isFalse);

    final base = rule.toJson();
    expect(() => RecurringRule.fromJson({...base, 'amount': -1}),
        throwsFormatException);
    expect(() => RecurringRule.fromJson({...base, 'nextDue': null}),
        throwsFormatException);
    expect(() => RecurringRule.fromJson({...base, 'anchorDay': 40}),
        throwsFormatException);
    expect(
        RecurringRule.fromJson({...base, 'frequency': 'hourly'}).frequency,
        RecurrenceFrequency.monthly);
  });

  group('RecurringViewModel', () {
    late Directory tempDir;
    late Box<Transaction> txBox;
    late Box<double> balanceBox;
    late Box<RecurringRule> ruleBox;
    late TransactionViewModel ledger;
    late RecurringViewModel recurring;
    final now = DateTime(2026, 9, 16, 14);

    setUpAll(() async {
      tempDir = await Directory.systemTemp.createTemp('aspends_recurring');
      Hive.init(tempDir.path);
      Hive.registerAdapter(TransactionAdapter());
      Hive.registerAdapter(RecurringRuleAdapter());
    });

    setUp(() async {
      txBox = await Hive.openBox<Transaction>(AppConstants.transactionsBox);
      balanceBox = await Hive.openBox<double>(AppConstants.balanceBox);
      ruleBox = await Hive.openBox<RecurringRule>(AppConstants.recurringBox);
      await Hive.openBox(AppConstants.settingsBox);
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      for (final channel in ['home_widget', 'PonnamKarthik/fluttertoast']) {
        messenger.setMockMethodCallHandler(
            MethodChannel(channel), (_) async => null);
      }
      ledger = TransactionViewModel(TransactionRepository(), SettingsRepository());
      recurring = RecurringViewModel(RecurringRepository());
    });

    tearDown(() async {
      ledger.dispose();
      recurring.dispose();
      await txBox.clear();
      await balanceBox.clear();
      await ruleBox.clear();
    });

    tearDownAll(() async {
      await Hive.close();
      await tempDir.delete(recursive: true);
    });

    test('posts every missed occurrence once and moves the schedule on',
        () async {
      await recurring.addRule(_rule(nextDue: DateTime(2026, 7, 31)));

      expect(await recurring.processDue(ledger, now: now), 2);

      expect(txBox.values.map((t) => t.date),
          [DateTime(2026, 7, 31, 9), DateTime(2026, 8, 31, 9)]);
      expect(txBox.values.every((t) => t.note == 'Rent' && !t.isIncome),
          isTrue);
      // Not treated as an auto-detected transaction.
      expect(txBox.values.every((t) => t.source == null), isTrue);
      expect(ledger.totalBalance, -200);
      expect(recurring.rules.single.nextDue, DateTime(2026, 9, 30));

      // A second pass has nothing left to do.
      expect(await recurring.processDue(ledger, now: now), 0);
      expect(txBox.length, 2);
    });

    test('an occurrence already in the ledger is not recorded twice',
        () async {
      await recurring.addRule(_rule(nextDue: DateTime(2026, 9, 1)));
      await recurring.processDue(ledger, now: now);
      expect(txBox.length, 1);

      // Simulate the schedule being rewound (a restore, or an interrupted
      // run that saved the transaction but not the new date).
      final rule = recurring.rules.single..nextDue = DateTime(2026, 9, 1);
      await recurring.saveRule(rule);

      expect(await recurring.processDue(ledger, now: now), 0);
      expect(txBox.length, 1);
      expect(recurring.rules.single.nextDue, DateTime(2026, 10, 1));
    });

    test('a rule past its end date switches itself off', () async {
      await recurring.addRule(_rule(
          frequency: RecurrenceFrequency.daily,
          nextDue: DateTime(2026, 9, 14),
          endDate: DateTime(2026, 9, 15)));
      expect(await recurring.processDue(ledger, now: now), 2);
      expect(recurring.rules.single.active, isFalse);
    });

    test('remind-only rules wait for the user', () async {
      await recurring.addRule(_rule(
          frequency: RecurrenceFrequency.weekly,
          nextDue: DateTime(2026, 9, 9),
          autoPost: false,
          isIncome: true,
          amount: 500));

      expect(await recurring.processDue(ledger, now: now), 0);
      expect(txBox.isEmpty, isTrue);
      expect(recurring.pendingDue(now).map((d) => d.date),
          [DateTime(2026, 9, 9), DateTime(2026, 9, 16)]);

      final rule = recurring.rules.single;
      await recurring.recordNext(rule, ledger);
      expect(txBox.values.single.amount, 500);
      expect(ledger.totalBalance, 500);
      expect(recurring.pendingDue(now).map((d) => d.date),
          [DateTime(2026, 9, 16)]);

      await recurring.skipNext(rule);
      expect(recurring.pendingDue(now), isEmpty);
      expect(txBox.length, 1);
      expect(rule.nextDue, DateTime(2026, 9, 23));
    });
  });
}
