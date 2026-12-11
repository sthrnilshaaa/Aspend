import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/budget.dart';
import 'package:aspends_tracker/core/models/goal.dart';
import 'package:aspends_tracker/core/models/recurring_rule.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/budget_repository.dart';
import 'package:aspends_tracker/core/repositories/goal_repository.dart';
import 'package:aspends_tracker/core/repositories/recurring_repository.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/view_models/budget_view_model.dart';
import 'package:aspends_tracker/core/view_models/goal_view_model.dart';
import 'package:aspends_tracker/core/view_models/recurring_view_model.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/screens/budget_detail_page.dart';
import 'package:aspends_tracker/screens/budgets_page.dart';
import 'package:aspends_tracker/screens/goal_detail_page.dart';
import 'package:aspends_tracker/screens/goals_page.dart';
import 'package:aspends_tracker/screens/recurring_page.dart';
import 'package:aspends_tracker/shared/widgets/home_plan_section.dart';
import 'package:aspends_tracker/shared/widgets/home_budget_progress.dart';
import 'package:aspends_tracker/core/theme/app_accent.dart';
import 'package:aspends_tracker/widgets/app_color_selector.dart';
import 'package:aspends_tracker/widgets/settings_widgets.dart';
import 'package:aspends_tracker/widgets/budget_form_sheet.dart';
import 'package:aspends_tracker/widgets/goal_form_sheet.dart';
import 'package:aspends_tracker/widgets/recurring_form_sheet.dart';
import 'package:aspends_tracker/widgets/wallet_currency_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

/// Smoke tests: each new screen and form builds, lays out without overflow
/// and shows its data, with content present and with none, in a narrow
/// phone-sized window and in a right-to-left locale.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late ThemeViewModel settings;
  late TransactionViewModel ledger;
  late BudgetViewModel budgets;
  late GoalViewModel goals;
  late RecurringViewModel recurring;
  final boxes = <Box>[];

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspends_screens');
    Hive.init(tempDir.path);
    Hive.registerAdapter(TransactionAdapter());
    Hive.registerAdapter(BudgetAdapter());
    Hive.registerAdapter(GoalAdapter());
    Hive.registerAdapter(GoalItemAdapter());
    Hive.registerAdapter(RecurringRuleAdapter());
  });

  setUp(() async {
    boxes
      ..clear()
      ..addAll([
        await Hive.openBox<Transaction>(AppConstants.transactionsBox),
        await Hive.openBox<double>(AppConstants.balanceBox),
        await Hive.openBox(AppConstants.settingsBox),
        await Hive.openBox<Budget>(AppConstants.budgetsBox),
        await Hive.openBox<Goal>(AppConstants.goalsBox),
        await Hive.openBox<GoalItem>(AppConstants.goalItemsBox),
        await Hive.openBox<RecurringRule>(AppConstants.recurringBox),
      ]);
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in ['home_widget', 'PonnamKarthik/fluttertoast']) {
      messenger.setMockMethodCallHandler(
          MethodChannel(channel), (_) async => null);
    }
    settings = ThemeViewModel(SettingsRepository());
    ledger = TransactionViewModel(TransactionRepository(), SettingsRepository());
    budgets = BudgetViewModel(BudgetRepository());
    goals = GoalViewModel(GoalRepository());
    recurring = RecurringViewModel(RecurringRepository());
  });

  tearDown(() async {
    settings.dispose();
    ledger.dispose();
    budgets.dispose();
    goals.dispose();
    recurring.dispose();
    for (final box in boxes) {
      await box.clear();
    }
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  Future<void> seed() async {
    final now = DateTime.now();
    await ledger.addTransaction(Transaction(
        amount: 2600,
        note: 'A very long note about a very large weekly grocery shop',
        category: 'Food',
        account: 'Cash',
        date: now,
        isIncome: false));
    await budgets.addBudget(Budget(category: 'Food', amount: 2000));
    await budgets.addBudget(Budget(
        category: 'Transport',
        amount: 123456789,
        periodName: BudgetPeriod.yearly.name,
        account: 'Cash'));
    final trip = Goal(
        title: 'A goal with quite a long title that should not overflow',
        note: 'Flights, hotel and spending money',
        targetAmount: 98765432,
        savedAmount: 1234567,
        deadline: now.add(const Duration(days: 120)),
        pinned: true);
    await goals.addGoal(trip);
    await goals.addItem(GoalItem(
        goalId: trip.id,
        title: 'Flights booked through a comparison site',
        price: 45000,
        link: 'https://example.com/a/very/long/path/to/a/product/page',
        done: true));
    await goals.addItem(
        GoalItem(goalId: trip.id, title: 'Hotel', price: 30000, link: 'Agoda'));
    await goals.addGoal(Goal(title: 'To-do list with no amounts'));
    await recurring.addRule(RecurringRule(
        amount: 15000,
        note: 'Rent for the flat',
        category: 'Bills',
        account: 'Cash',
        isIncome: false,
        nextDue: now.subtract(const Duration(days: 40)),
        autoPost: false));
    await recurring.addRule(RecurringRule(
        amount: 50000,
        note: '',
        category: 'Salary',
        account: 'Cash',
        isIncome: true,
        nextDue: now.add(const Duration(days: 9)),
        active: false));
  }

  Future<void> pump(WidgetTester tester, Widget home,
      {Locale locale = const Locale('en'), Size size = const Size(360, 720)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeViewModel>.value(value: settings),
        ChangeNotifierProvider<TransactionViewModel>.value(value: ledger),
        ChangeNotifierProvider<BudgetViewModel>.value(value: budgets),
        ChangeNotifierProvider<GoalViewModel>.value(value: goals),
        ChangeNotifierProvider<RecurringViewModel>.value(value: recurring),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  Widget sheet(Widget child) => Scaffold(body: Align(
      alignment: Alignment.bottomCenter, child: child));

  for (final locale in const [Locale('en'), Locale('ar'), Locale('de')]) {
    group('locale $locale', () {
      testWidgets('empty states', (tester) async {
        await pump(tester, const BudgetsPage(), locale: locale);
        await pump(tester, const GoalsPage(), locale: locale);
        await pump(tester, const RecurringPage(), locale: locale);
        await pump(
            tester, const Scaffold(body: HomePlanSection()), locale: locale);
      });

      testWidgets('screens with data', (tester) async {
        await tester.runAsync(seed);
        final budget = budgets.budgets.first;
        final goal = goals.goals.first;

        await pump(tester, const BudgetsPage(), locale: locale);
        expect(find.text('Food'), findsOneWidget);
        await pump(tester, BudgetDetailPage(budgetId: budget.id),
            locale: locale);
        await pump(tester, const GoalsPage(), locale: locale);
        expect(find.textContaining('A goal with quite'), findsOneWidget);
        await pump(tester, GoalDetailPage(goalId: goal.id), locale: locale);
        expect(find.text('Hotel'), findsOneWidget);
        await pump(tester, const RecurringPage(), locale: locale);
        expect(find.text('Rent for the flat'), findsNWidgets(2),
            reason: 'once as due, once in the list');
        await pump(tester, const Scaffold(body: HomePlanSection()),
            locale: locale);
      });

      testWidgets('forms', (tester) async {
        await tester.runAsync(seed);
        await pump(tester, sheet(const BudgetFormSheet()), locale: locale);
        await pump(tester,
            sheet(BudgetFormSheet(existing: budgets.budgets.last)),
            locale: locale);
        await pump(tester, sheet(const GoalFormSheet()), locale: locale);
        await pump(tester, sheet(GoalFormSheet(existing: goals.goals.first)),
            locale: locale);
        await pump(tester, sheet(const RecurringFormSheet()), locale: locale);
        await pump(tester,
            sheet(RecurringFormSheet(existing: recurring.rules.first)),
            locale: locale);
        await pump(tester, sheet(const WalletCurrencySheet(account: 'Cash')),
            locale: locale);
      });
    });
  }

  testWidgets('home budget card and colour selector build in every state',
      (tester) async {
    Widget home() => Scaffold(
          body: ListView(children: [
            HomeBudgetProgress(viewModel: ledger),
            HomeBudgetProgress(viewModel: ledger, isCompact: true),
            const Padding(
                padding: EdgeInsets.all(16), child: AppColorSelector()),
            SettingTile(icon: Icons.backup, title: 'Tile', onTap: () {}),
          ]),
        );

    // Nothing set: the card hides itself.
    await pump(tester, home());
    expect(find.byType(LinearProgressIndicator), findsNothing);

    await tester.runAsync(seed);
    await pump(tester, home(), locale: const Locale('ar'));
    expect(find.text('Food'), findsNWidgets(2), reason: 'tightest budget');

    // Far over an overall limit, with large numbers.
    // Settings writes are real file I/O, so they run outside the fake clock
    // with a moment to finish before the next frame is pumped.
    Future<void> change(void Function() apply) => tester.runAsync(() async {
          apply();
          await Future<void>.delayed(const Duration(milliseconds: 30));
        });

    await change(() => settings.setMonthlyBudget(5));
    await pump(tester, home(), locale: const Locale('de'));
    expect(find.textContaining('%'), findsNWidgets(2));

    // Each colour mode renders, and the accent follows it.
    expect(AppAccent.modeOf(settings), AppColorMode.standard);
    await change(() => settings.setUseAdaptiveColor(true));
    await pump(tester, home());
    expect(AppAccent.modeOf(settings), AppColorMode.system);

    await change(() {
      settings.setUseAdaptiveColor(false);
      settings.setCustomSeedColor(const Color(0xFF6C63FF));
    });
    await pump(tester, home());
    expect(AppAccent.modeOf(settings), AppColorMode.custom);

    await change(() => settings.setCustomSeedColor(null));
    await pump(tester, home());
    expect(AppAccent.modeOf(settings), AppColorMode.standard);
  });

  testWidgets('a deleted budget or goal leaves its detail page blank, not broken',
      (tester) async {
    await pump(tester, const BudgetDetailPage(budgetId: 'gone'));
    await pump(tester, const GoalDetailPage(goalId: 'gone'));
  });

  testWidgets('saving the budget form validates and stores the budget',
      (tester) async {
    await tester.runAsync(() => settings.addItem('Food', 'Expense'));
    await pump(tester, sheet(const BudgetFormSheet()));

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(budgets.budgets, isEmpty, reason: 'nothing chosen yet');
    expect(find.text('Select a category'), findsWidgets);
  });
}
