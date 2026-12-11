import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/budget.dart';
import 'package:aspends_tracker/core/models/person_transaction.dart';
import 'package:aspends_tracker/core/models/recurring_rule.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/services/ledger_references.dart';
import 'package:aspends_tracker/core/utils/category_tree.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

Transaction _tx(String category, String account,
        {bool isIncome = false, bool isTransfer = false, String? toAccount}) =>
    Transaction(
      amount: 10,
      note: '',
      category: category,
      account: account,
      date: DateTime(2026, 9, 1),
      isIncome: isIncome,
      isTransfer: isTransfer,
      toAccount: toAccount,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CategoryTree', () {
    final categories = ['Food', 'Travel', 'Groceries', 'Dining', 'Fuel', 'Rent'];
    final tree = CategoryTree(categories, {
      'Groceries': 'Food',
      'dining': 'FOOD',
      'Fuel': 'Travel',
    });

    test('orders each parent ahead of its children', () {
      expect(tree.ordered,
          ['Food', 'Groceries', 'Dining', 'Travel', 'Fuel', 'Rent']);
    });

    test('answers parent, child and root questions case-insensitively', () {
      expect(tree.parentOf('groceries'), 'Food');
      expect(tree.parentOf('Food'), isNull);
      expect(tree.childrenOf('food'), ['Groceries', 'Dining']);
      expect(tree.rootOf('Dining'), 'Food');
      expect(tree.rootOf('Rent'), 'Rent');
      expect(tree.rootOf('Deleted long ago'), 'Deleted long ago');
      expect(tree.expand('Food'), {'Food', 'Groceries', 'Dining'});
      expect(tree.expand('Rent'), {'Rent'});
      expect(tree.displayName('Fuel'), 'Travel › Fuel');
      expect(tree.displayName('Rent'), 'Rent');
    });

    test('covers a category and its children, not its siblings or parent',
        () {
      expect(tree.covers('Food', 'Food'), isTrue);
      expect(tree.covers('Food', 'groceries'), isTrue);
      expect(tree.covers('Groceries', 'Food'), isFalse);
      expect(tree.covers('Groceries', 'Dining'), isFalse);
      expect(tree.covers('Food', 'Fuel'), isFalse);
    });

    test('offers only parents that keep the tree one level deep', () {
      expect(tree.eligibleParents('Rent'), ['Food', 'Travel']);
      expect(tree.eligibleParents('Groceries'), ['Food', 'Travel', 'Rent']);
      expect(tree.eligibleParents('Food'), isEmpty,
          reason: 'it already has children');
      expect(tree.eligibleParents(null), ['Food', 'Travel', 'Rent']);
    });

    test('ignores links that are stale, circular or too deep', () {
      final messy = CategoryTree(['A', 'B', 'C', 'D'], {
        'A': 'A', // its own parent
        'B': 'Gone', // parent no longer exists
        'Gone': 'A', // child no longer exists
        'C': 'D', // fine
        'D': 'A', // would put C two levels down
      });
      expect(messy.parentOf('A'), isNull);
      expect(messy.parentOf('B'), isNull);
      // Neither half of the chain is honoured; nothing ends up nested twice.
      for (final c in ['A', 'B', 'C', 'D']) {
        final parent = messy.parentOf(c);
        if (parent != null) expect(messy.parentOf(parent), isNull);
      }
      expect(messy.ordered.toSet(), {'A', 'B', 'C', 'D'});

      final loop = CategoryTree(['X', 'Y'], {'X': 'Y', 'Y': 'X'});
      expect(loop.parentOf('X'), isNull);
      expect(loop.parentOf('Y'), isNull);
    });

    test('the empty tree is harmless', () {
      expect(CategoryTree.empty.ordered, isEmpty);
      expect(CategoryTree.empty.rootOf('Food'), 'Food');
      expect(CategoryTree.empty.covers('Food', 'food'), isTrue);
    });
  });

  group('renaming', () {
    late Directory tempDir;
    late Box<Transaction> txBox;
    late Box<PersonTransaction> personTxBox;
    late Box<Budget> budgetBox;
    late Box<RecurringRule> ruleBox;
    late Box settingsBox;

    setUpAll(() async {
      tempDir = await Directory.systemTemp.createTemp('aspends_rename');
      Hive.init(tempDir.path);
      Hive.registerAdapter(TransactionAdapter());
      Hive.registerAdapter(PersonTransactionAdapter());
      Hive.registerAdapter(BudgetAdapter());
      Hive.registerAdapter(RecurringRuleAdapter());
    });

    setUp(() async {
      txBox = await Hive.openBox<Transaction>(AppConstants.transactionsBox);
      personTxBox = await Hive.openBox<PersonTransaction>(
          AppConstants.personTransactionsBox);
      budgetBox = await Hive.openBox<Budget>(AppConstants.budgetsBox);
      ruleBox = await Hive.openBox<RecurringRule>(AppConstants.recurringBox);
      settingsBox = await Hive.openBox(AppConstants.settingsBox);
    });

    tearDown(() async {
      for (final box in [txBox, personTxBox, budgetBox, ruleBox, settingsBox]) {
        await box.clear();
      }
    });

    tearDownAll(() async {
      await Hive.close();
      await tempDir.delete(recursive: true);
    });

    test('a category rename reaches every record of the same kind', () async {
      await txBox.addAll([
        _tx('Food', 'Cash'),
        _tx('food', 'Cash'),
        _tx('Food', 'Cash', isIncome: true), // income list: different category
        _tx('Travel', 'Cash'),
      ]);
      await personTxBox.add(PersonTransaction(
          personName: 'A',
          amount: 5,
          note: '',
          date: DateTime(2026, 9, 1),
          isIncome: false,
          category: 'Food'));
      await budgetBox.add(Budget(category: 'Food', amount: 100));
      await ruleBox.add(RecurringRule(
          amount: 1,
          note: '',
          category: 'Food',
          account: 'Cash',
          isIncome: false,
          nextDue: DateTime(2026, 10, 1)));

      final changed = await LedgerReferences.renameCategory('Food', 'Meals',
          isIncome: false);

      expect(changed, 5);
      expect(txBox.values.map((t) => t.category),
          ['Meals', 'Meals', 'Food', 'Travel']);
      expect(personTxBox.values.single.category, 'Meals');
      expect(budgetBox.values.single.category, 'Meals');
      expect(ruleBox.values.single.category, 'Meals');
    });

    test('an account rename covers both sides of a transfer', () async {
      await txBox.addAll([
        _tx('Food', 'Cash'),
        _tx('Transfer', 'Bank', isTransfer: true, toAccount: 'Cash'),
        _tx('Food', 'Bank'),
      ]);
      await budgetBox.add(Budget(category: 'Food', amount: 1, account: 'Cash'));

      await LedgerReferences.renameAccount('Cash', 'Wallet');

      expect(txBox.values.map((t) => t.account), ['Wallet', 'Bank', 'Bank']);
      expect(txBox.values.elementAt(1).toAccount, 'Wallet');
      expect(budgetBox.values.single.account, 'Wallet');
    });

    test('the settings view model keeps the hierarchy in step', () async {
      await settingsBox.put(AppConstants.expenseCategoriesKey,
          ['Food', 'Groceries', 'Dining', 'Rent']);
      final vm = ThemeViewModel(SettingsRepository());
      addTearDown(vm.dispose);

      await vm.setCategoryParent('Groceries', 'Food', isIncome: false);
      await vm.setCategoryParent('Dining', 'Food', isIncome: false);
      expect(vm.expenseTree.childrenOf('Food'), ['Groceries', 'Dining']);

      // A second level is refused.
      await vm.setCategoryParent('Rent', 'Groceries', isIncome: false);
      expect(vm.expenseTree.parentOf('Rent'), isNull);
      await vm.setCategoryParent('Food', 'Rent', isIncome: false);
      expect(vm.expenseTree.parentOf('Food'), isNull);

      // Renaming the parent keeps its children, and renames the ledger.
      await txBox.add(_tx('Food', 'Cash'));
      await vm.updateItem('Food', 'Meals', 'Expense');
      expect(vm.expenseTree.childrenOf('Meals'), ['Groceries', 'Dining']);
      expect(txBox.values.single.category, 'Meals');

      // Renaming a child keeps it under its parent.
      await vm.updateItem('Dining', 'Eating out', 'Expense');
      expect(vm.expenseTree.parentOf('Eating out'), 'Meals');

      // Moving one back to the top level.
      await vm.setCategoryParent('Groceries', null, isIncome: false);
      expect(vm.expenseTree.parentOf('Groceries'), isNull);

      // Deleting the parent frees its remaining children.
      await vm.removeItem('Meals', 'Expense');
      expect(vm.expenseTree.parentOf('Eating out'), isNull);
      expect(vm.expenseCategories, ['Groceries', 'Eating out', 'Rent']);

      // And it all survives a reload from storage.
      await vm.setCategoryParent('Eating out', 'Groceries', isIncome: false);
      final reloaded = ThemeViewModel(SettingsRepository());
      addTearDown(reloaded.dispose);
      expect(reloaded.expenseTree.parentOf('Eating out'), 'Groceries');
    });
  });
}
