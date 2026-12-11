import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/const/app_currencies.dart';
import 'package:aspends_tracker/core/models/budget.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/utils/budget_calculator.dart';
import 'package:aspends_tracker/core/utils/currency_converter.dart';
import 'package:aspends_tracker/core/utils/trend_calculator.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

Transaction _tx(double amount, String account,
        {bool isIncome = false,
        bool isTransfer = false,
        String? toAccount,
        String category = 'Food'}) =>
    Transaction(
      amount: amount,
      note: '',
      category: category,
      account: account,
      date: DateTime(2026, 9, 10),
      isIncome: isIncome,
      isTransfer: isTransfer,
      toAccount: toAccount,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    CurrencyConverter.current = CurrencyConverter(base: AppCurrencies.fallback);
  });

  group('CurrencyConverter', () {
    final converter = CurrencyConverter(
      base: AppCurrencies.byCode('INR'),
      accountCurrencies: {'Travel card': 'USD', 'Euro stash': 'EUR'},
      rates: {'USD': 80, 'EUR': 100, 'GBP': -5, 'JPY': double.nan},
    );

    test('a wallet without a currency uses the base at exactly 1', () {
      expect(converter.currencyOf('Cash').code, 'INR');
      expect(converter.isForeign('Cash'), isFalse);
      expect(converter.toBase(250, 'Cash'), 250);
      expect(converter.toBase(250, null), 250);
    });

    test('a foreign wallet converts at its rate, matched ignoring case', () {
      expect(converter.currencyOf(' travel CARD ').code, 'USD');
      expect(converter.symbolFor('Travel card'), '\$');
      expect(converter.isForeign('Travel card'), isTrue);
      expect(converter.toBase(10, 'Travel card'), 800);
    });

    test('transfers convert between two foreign wallets', () {
      expect(converter.convert(100, 'Travel card', 'Euro stash'), 80);
      expect(converter.convert(100, 'Cash', 'Travel card'), 1.25);
      expect(converter.convert(100, 'Cash', 'Bank'), 100);
    });

    test('unusable rates are ignored rather than poisoning totals', () {
      expect(converter.storedRate('GBP'), isNull);
      expect(converter.storedRate('JPY'), isNull);
      expect(converter.rateOf('GBP'), 1);
      expect(converter.rateOf('JPY'), 1);
      expect(converter.rateOf('INR'), 1);
    });
  });

  test('budgets and trends add amounts in the base currency', () {
    CurrencyConverter.current = CurrencyConverter(
      base: AppCurrencies.byCode('INR'),
      accountCurrencies: {'Travel card': 'USD'},
      rates: {'USD': 80},
    );
    final txs = [_tx(500, 'Cash'), _tx(10, 'Travel card')];
    final now = DateTime(2026, 9, 16);

    final progress =
        BudgetCalculator.progress(Budget(category: 'Food', amount: 2000), txs, now);
    expect(progress.spent, 1300);
    // Largest first by real value: 10 USD outweighs 500 INR.
    expect(progress.transactions.first.account, 'Travel card');
    expect(BudgetCalculator.monthSpending(txs, now), 1300);
    expect(TrendCalculator.cumulativeNetFlow(txs).single.cumulative, -1300);
  });

  group('ledger', () {
    late Directory tempDir;
    late Box<Transaction> txBox;
    late Box<double> balanceBox;
    late Box settingsBox;
    late ThemeViewModel settings;
    late TransactionViewModel ledger;

    setUpAll(() async {
      tempDir = await Directory.systemTemp.createTemp('aspends_currency');
      Hive.init(tempDir.path);
      Hive.registerAdapter(TransactionAdapter());
    });

    setUp(() async {
      txBox = await Hive.openBox<Transaction>(AppConstants.transactionsBox);
      balanceBox = await Hive.openBox<double>(AppConstants.balanceBox);
      settingsBox = await Hive.openBox(AppConstants.settingsBox);
      await settingsBox.put(AppConstants.currencyCodeKey, 'INR');
      await settingsBox.put(AppConstants.accountsKey, ['Cash', 'Travel card']);
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      for (final channel in ['home_widget', 'PonnamKarthik/fluttertoast']) {
        messenger.setMockMethodCallHandler(
            MethodChannel(channel), (_) async => null);
      }
      settings = ThemeViewModel(SettingsRepository());
      ledger = TransactionViewModel(TransactionRepository(), SettingsRepository());
    });

    tearDown(() async {
      settings.dispose();
      ledger.dispose();
      await txBox.clear();
      await balanceBox.clear();
      await settingsBox.clear();
    });

    tearDownAll(() async {
      await Hive.close();
      await tempDir.delete(recursive: true);
    });

    Future<void> makeTravelCardUsd(double rate) async {
      final previous = settings.converter;
      await settings.setAccountCurrency(
          'Travel card', AppCurrencies.byCode('USD'),
          rate: rate);
      await ledger.rebaseBalance(previous);
    }

    test('the total is kept in base while each wallet keeps its own currency',
        () async {
      await makeTravelCardUsd(80);
      await ledger.addTransaction(_tx(1000, 'Cash', isIncome: true));
      await ledger.addTransaction(_tx(10, 'Travel card'));

      expect(ledger.totalBalance, 1000 - 800);
      expect(ledger.balanceForAccount('Cash'), 1000);
      expect(ledger.balanceForAccount('Travel card'), -10);
      expect(ledger.totalSpend, 800);
      expect(ledger.totalIncome, 1000);

      // Editing and deleting undo exactly what was added.
      final usd = ledger.transactions.firstWhere((t) => t.account == 'Travel card');
      await ledger.updateTransaction(usd, _tx(20, 'Travel card'));
      expect(ledger.totalBalance, 1000 - 1600);
      await ledger.deleteTransaction(
          ledger.transactions.firstWhere((t) => t.account == 'Travel card'));
      expect(ledger.totalBalance, 1000);
    });

    test('a transfer arrives converted and leaves the total unchanged',
        () async {
      await makeTravelCardUsd(80);
      await ledger.addTransaction(_tx(8000, 'Cash', isIncome: true));
      await ledger.addTransaction(
          _tx(4000, 'Cash', isTransfer: true, toAccount: 'Travel card'));

      expect(ledger.balanceForAccount('Cash'), 4000);
      expect(ledger.balanceForAccount('Travel card'), 50);
      expect(ledger.totalBalance, 8000);
    });

    test('changing a wallet\'s currency or rate re-bases the stored total',
        () async {
      await ledger.addTransaction(_tx(1000, 'Cash', isIncome: true));
      await ledger.addTransaction(_tx(10, 'Travel card'));
      expect(ledger.totalBalance, 990, reason: 'both in INR so far');

      await makeTravelCardUsd(80);
      expect(ledger.totalBalance, 1000 - 800);

      await makeTravelCardUsd(90);
      expect(ledger.totalBalance, 1000 - 900);

      // Back to the base currency.
      final previous = settings.converter;
      await settings.setAccountCurrency('Travel card', null);
      await ledger.rebaseBalance(previous);
      expect(ledger.totalBalance, 990);
      expect(settings.converter.isForeign('Travel card'), isFalse);
    });

    test('renaming or deleting a wallet carries its currency along', () async {
      await makeTravelCardUsd(80);
      await settings.updateItem('Travel card', 'Forex card', 'Account');
      expect(settings.converter.currencyOf('Forex card').code, 'USD');
      expect(settings.converter.isForeign('Travel card'), isFalse);

      await settings.removeItem('Forex card', 'Account');
      expect(SettingsRepository().getAccountCurrencies(), isEmpty);
    });
  });
}
