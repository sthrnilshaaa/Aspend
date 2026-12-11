import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/view_models/liquid_navbar_view_model.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/screens/chart_page.dart';
import 'package:aspends_tracker/widgets/analytics/category_breakdown.dart';
import 'package:aspends_tracker/widgets/analytics/flow_bar_chart.dart';
import 'package:aspends_tracker/widgets/analytics/kpi_tile.dart';
import 'package:aspends_tracker/widgets/transaction_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';

/// Optional: `--dart-define=CHART_SHOTS=<dir>` writes PNGs of the screen at
/// each tested size, for looking at the layout by eye.
const _shotsDir = String.fromEnvironment('CHART_SHOTS');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late ThemeViewModel settings;
  late TransactionViewModel ledger;
  final boxes = <Box>[];

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspends_charts');
    Hive.init(tempDir.path);
    Hive.registerAdapter(TransactionAdapter());
    if (_shotsDir.isNotEmpty) await _loadFonts();
  });

  setUp(() async {
    boxes
      ..clear()
      ..addAll([
        await Hive.openBox<Transaction>(AppConstants.transactionsBox),
        await Hive.openBox<double>(AppConstants.balanceBox),
        await Hive.openBox(AppConstants.settingsBox),
      ]);
    await boxes[2].put(AppConstants.accountsKey, ['Cash', 'Bank']);
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in ['home_widget', 'PonnamKarthik/fluttertoast']) {
      messenger.setMockMethodCallHandler(
          MethodChannel(channel), (_) async => null);
    }
    // The page's tour targets need the overlay the app shell registers.
    ShowcaseView.register(skipIfTargetNotPresent: true);
    settings = ThemeViewModel(SettingsRepository());
    ledger = TransactionViewModel(TransactionRepository(), SettingsRepository());
  });

  tearDown(() async {
    ShowcaseView.get().unregister();
    settings.dispose();
    ledger.dispose();
    for (final box in boxes) {
      await box.clear();
    }
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  /// Two months of varied activity ending today, across two wallets.
  Future<void> seed() async {
    final now = DateTime.now();
    final categories = [
      'Food', 'Transport', 'Shopping', 'Bills', 'Health', 'Education',
      'Entertainment', 'A category with a rather long name',
    ];
    final txs = <Transaction>[
      for (var day = 0; day < 60; day++)
        for (var n = 0; n < 2; n++)
          Transaction(
            amount: 120.0 + (day * 37 + n * 911) % 2400,
            note: 'Entry $day-$n',
            category: categories[(day + n * 3) % categories.length],
            account: (day + n).isEven ? 'Cash' : 'Bank',
            date: now.subtract(Duration(days: day, hours: n * 5)),
            isIncome: false,
          ),
      for (var month = 0; month < 3; month++)
        Transaction(
          amount: 85000,
          note: 'Salary',
          category: 'Salary',
          account: 'Bank',
          date: DateTime(now.year, now.month - month, 1, 10),
          isIncome: true,
        ),
      Transaction(
          amount: 5000,
          note: 'Move',
          category: 'Transfer',
          account: 'Bank',
          date: now,
          isIncome: false,
          isTransfer: true,
          toAccount: 'Cash'),
    ];
    await ledger.addTransactions(txs);
  }

  Future<void> pump(WidgetTester tester,
      {required Size size,
      Locale locale = const Locale('en'),
      Brightness brightness = Brightness.light}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeViewModel>.value(value: settings),
        ChangeNotifierProvider<TransactionViewModel>.value(value: ledger),
        ChangeNotifierProvider(create: (_) => LiquidNavbarViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF048753), brightness: brightness),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RepaintBoundary(child: ChartPage()),
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  Future<void> shot(WidgetTester tester, String name) async {
    if (_shotsDir.isEmpty) return;
    await expectLater(find.byType(RepaintBoundary).first,
        matchesGoldenFile('$_shotsDir/$name.png'));
  }

  const phone = Size(360, 760);
  const tablet = Size(900, 1100);
  const desktop = Size(1400, 1000);

  testWidgets('an empty ledger shows the empty state at every size',
      (tester) async {
    for (final size in [phone, tablet, desktop]) {
      await pump(tester, size: size);
      expect(find.byType(KpiTile), findsNothing);
    }
  });

  for (final entry in {
    'phone': phone,
    'tablet': tablet,
    'desktop': desktop,
  }.entries) {
    testWidgets('lays out with data on a ${entry.key}', (tester) async {
      await tester.runAsync(seed);
      for (final locale in const [Locale('en'), Locale('ar'), Locale('de')]) {
        await pump(tester, size: entry.value, locale: locale);
        expect(find.byType(KpiTile), findsNWidgets(4));
        expect(find.byType(FlowBarChart), findsOneWidget);
      }
      // The tall capture shows the whole page rather than one screenful.
      await pump(tester, size: Size(entry.value.width, 2600));
      await shot(tester, 'charts_${entry.key}_light');
      await pump(tester,
          size: Size(entry.value.width, 2600), brightness: Brightness.dark);
      await shot(tester, 'charts_${entry.key}_dark');
    });
  }

  testWidgets('every range renders', (tester) async {
    await tester.runAsync(seed);
    await pump(tester, size: phone);
    for (final label in ['All', 'Day', 'Week', 'Year', 'Month']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: label);
      expect(find.byType(KpiTile), findsNWidgets(4), reason: label);
    }
  });

  testWidgets('browsing back a period and returning to today', (tester) async {
    await tester.runAsync(seed);
    await pump(tester, size: phone);
    final thisMonth = tester
        .widget<Text>(find
            .descendant(
                of: find.byType(Row), matching: find.textContaining('20'))
            .first)
        .data;

    expect(find.byTooltip('Go to current period'), findsNothing);
    await tester.tap(find.byTooltip('Previous period'));
    await tester.pumpAndSettle();
    expect(find.text(thisMonth!), findsNothing);
    expect(find.byTooltip('Go to current period'), findsOneWidget);

    // Tapping the period label returns to the current one.
    await tester.tap(find.byTooltip('Go to current period'));
    await tester.pumpAndSettle();
    expect(find.text(thisMonth), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the wallet filter narrows the figures', (tester) async {
    await tester.runAsync(seed);
    await pump(tester, size: phone);
    String income() => tester
        .widget<KpiTile>(find.byType(KpiTile).first)
        .value;
    final all = income();

    await tester.tap(find.byTooltip('Account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cash').last);
    await tester.pumpAndSettle();
    expect(income(), isNot(all), reason: 'salary is paid into Bank');
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping a category filters the history, and again clears it',
      (tester) async {
    await tester.runAsync(seed);
    await pump(tester, size: const Size(360, 3000));

    final breakdown = find.byType(CategoryBreakdown);
    final first = find.descendant(of: breakdown, matching: find.byType(InkWell));
    final before = tester.widgetList(find.byType(TransactionTile)).length;

    await tester.tap(first.first);
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsOneWidget);
    final filtered = tester.widgetList(find.byType(TransactionTile)).length;
    expect(filtered, lessThan(before));
    expect(filtered, greaterThan(0));

    await tester.tap(first.first);
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

/// Real fonts for the optional screenshots; without them text renders as
/// blocks. Every weight maps to the one DM Sans file the app bundles.
Future<void> _loadFonts() async {
  final dmSans = File('assets/font/DMSans_36pt-Bold.ttf').readAsBytes();
  for (final variant in ['regular', '500', '600', '700', '800', '900']) {
    final loader = FontLoader('DMSans_$variant')
      ..addFont(dmSans.then((b) => ByteData.view(b.buffer)));
    await loader.load();
  }
  const fonts = '/opt/flutter/bin/cache/artifacts/material_fonts';
  for (final e in {
    'MaterialIcons': '$fonts/MaterialIcons-Regular.otf',
    'Roboto': '$fonts/Roboto-Bold.ttf',
  }.entries) {
    final file = File(e.value);
    if (!file.existsSync()) continue;
    final loader = FontLoader(e.key)
      ..addFont(file.readAsBytes().then((b) => ByteData.view(b.buffer)));
    await loader.load();
  }
}
