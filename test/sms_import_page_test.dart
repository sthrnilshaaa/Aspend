import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/screens/sms_import_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

const _debit =
    'Alert: Your account XX1234 has been debited by Rs. 500.00 for a purchase at AMAZON. Ref: TXN123456.';
const _credit =
    'HDFC Bank: Rs 1200.00 credited to a/c XX5678 from Zomato via UPI. Ref: 1234567890.';

/// Records what the page asks to import. Real Hive writes can't complete under
/// a widget test's fake clock, and persistence is covered in sms_import_test.dart.
class _RecordingViewModel extends TransactionViewModel {
  _RecordingViewModel()
      : super(TransactionRepository(), SettingsRepository());

  List<Transaction>? added;

  @override
  Future<void> addTransactions(List<Transaction> ts) async => added = ts;
}

Map<String, dynamic> _sms(String body, int day) => {
      'sender': 'AX-HDFCBK',
      'body': body,
      'timestamp': DateTime(2026, 9, day, 10, 30).millisecondsSinceEpoch,
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late ThemeViewModel theme;
  late _RecordingViewModel vm;

  var smsPermission = true;
  var inbox = <Map<String, dynamic>>[];
  var permissionRequests = 0;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspend_import_page_test');
    Hive.init(tempDir.path);
    Hive.registerAdapter(TransactionAdapter());
  });

  setUp(() async {
    await Hive.openBox<Transaction>(AppConstants.transactionsBox);
    await Hive.openBox<double>(AppConstants.balanceBox);
    final settings = await Hive.openBox(AppConstants.settingsBox);
    smsPermission = true;
    inbox = [_sms(_debit, 1), _sms(_credit, 2)];
    permissionRequests = 0;

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('transaction_detection'), (call) async {
      switch (call.method) {
        case 'checkSmsPermission':
          return smsPermission;
        case 'requestSmsPermission':
          permissionRequests++;
          return true;
        case 'querySmsHistory':
          return inbox;
      }
      return null;
    });
    for (final name in ['home_widget', 'PonnamKarthik/fluttertoast']) {
      messenger.setMockMethodCallHandler(MethodChannel(name), (_) async => null);
    }

    // Built here, in real async, because ThemeViewModel writes defaults to
    // Hive on creation and those writes can't finish under a widget test's
    // fake clock. The put is a barrier: it completes after the queued writes.
    theme = ThemeViewModel(SettingsRepository());
    vm = _RecordingViewModel();
    await settings.put('_settled', true);
  });

  tearDown(() {
    vm.dispose();
    theme.dispose();
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  /// Opens [SmsImportPage] on top of a plain root page so popping is visible.
  Future<void> openPage(WidgetTester tester) async {
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeViewModel>.value(value: theme),
        ChangeNotifierProvider<TransactionViewModel>.value(value: vm),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Text('root')),
      ),
    ));
    tester.state<NavigatorState>(find.byType(Navigator)).push(
        MaterialPageRoute(builder: (_) => const SmsImportPage()));
    await tester.pumpAndSettle();
  }

  testWidgets('lists what was found, with everything selected', (tester) async {
    await openPage(tester);

    expect(find.text('2 found'), findsOneWidget);
    expect(find.text('Import 2 selected'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsNWidgets(2));
    // Currency symbol comes from settings, so match the sign and figure only.
    expect(find.textContaining(RegExp(r'^\+.*1,200\.00$')), findsOneWidget);
    expect(find.textContaining(RegExp(r'^-.*500\.00$')), findsOneWidget);
  });

  testWidgets('unticking a row updates the count and totals', (tester) async {
    await openPage(tester);

    await tester.tap(find.byType(CheckboxListTile).first); // newest: the credit
    await tester.pump();

    expect(find.text('Import 1 selected'), findsOneWidget);
    expect(find.text('Select all'), findsOneWidget);
  });

  testWidgets('deselect all disables the import button', (tester) async {
    await openPage(tester);

    await tester.tap(find.text('Deselect all'));
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('confirming imports only the ticked rows, then closes',
      (tester) async {
    await openPage(tester);
    await tester.tap(find.byType(CheckboxListTile).first); // untick the credit
    await tester.pump();

    await tester.tap(find.text('Import 1 selected'));
    await tester.pumpAndSettle();

    expect(vm.added!.map((t) => t.amount), [500.0]);
    expect(vm.added!.single.source, AppConstants.smsImportSource);
    expect(find.byType(SmsImportPage), findsNothing);
    expect(find.text('Import complete: 1 added'), findsOneWidget);
  });

  testWidgets('asks for SMS access when it has not been granted',
      (tester) async {
    smsPermission = false;
    await openPage(tester);

    expect(find.text('SMS access needed'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsNothing);

    await tester.tap(find.text('Grant'));
    await tester.pump();

    expect(permissionRequests, 1);
  });

  testWidgets('says so when nothing new is found', (tester) async {
    inbox = [];
    await openPage(tester);

    expect(find.text('No new transactions found'), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });
}
