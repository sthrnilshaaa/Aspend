import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/services/sms_import_service.dart';
import 'package:aspends_tracker/core/view_models/transaction_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

const _debit =
    'Alert: Your account XX1234 has been debited by Rs. 500.00 for a purchase at AMAZON. Ref: TXN123456.';
const _credit =
    'HDFC Bank: Rs 1200.00 credited to a/c XX5678 from Zomato via UPI. Ref: 1234567890.';
const _otp = 'Your OTP is 482913. Do not share it with anyone.';
const _chat = 'Hey, are we still on for lunch tomorrow?';

int _ms(int day) => DateTime(2026, 9, day, 10, 30).millisecondsSinceEpoch;

Map<String, dynamic> _sms(String body, int day) =>
    {'sender': 'AX-HDFCBK', 'body': body, 'timestamp': _ms(day)};

Transaction _saved({String? originalText, String? reference}) => Transaction(
      amount: 1,
      note: 'saved',
      category: 'c',
      account: 'a',
      date: DateTime(2026, 1, 1),
      isIncome: false,
      originalText: originalText,
      reference: reference,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late Box<Transaction> txBox;
  late Box<double> balanceBox;

  // What the mocked native SMS inbox returns, and the args it was queried with.
  var inbox = <Map<String, dynamic>>[];
  int? queriedSince;
  final toastCalls = <String>[];

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspend_import_test');
    Hive.init(tempDir.path);
    Hive.registerAdapter(TransactionAdapter());
  });

  setUp(() async {
    txBox = await Hive.openBox<Transaction>(AppConstants.transactionsBox);
    balanceBox = await Hive.openBox<double>(AppConstants.balanceBox);
    await Hive.openBox(AppConstants.settingsBox);
    inbox = [];
    queriedSince = null;
    toastCalls.clear();

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('transaction_detection'), (call) async {
      if (call.method == 'querySmsHistory') {
        queriedSince = call.arguments['sinceTimestamp'] as int;
        return inbox;
      }
      return null;
    });
    // Plugins the view model touches on every change.
    messenger.setMockMethodCallHandler(
        const MethodChannel('home_widget'), (_) async => null);
    messenger.setMockMethodCallHandler(
        const MethodChannel('PonnamKarthik/fluttertoast'), (call) async {
      toastCalls.add(call.method);
      return null;
    });
  });

  tearDown(() async {
    await txBox.clear();
    await balanceBox.clear();
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  group('SmsImportService.scan', () {
    test('keeps only detected transactions, newest first, dated from the SMS',
        () async {
      inbox = [
        _sms(_debit, 1),
        _sms(_otp, 2),
        _sms(_credit, 3),
        _sms(_chat, 4),
      ];

      final found = await SmsImportService.scan();

      expect(found.map((t) => t.amount), [1200.0, 500.0]);
      expect(found.map((t) => t.isIncome), [true, false]);
      expect(found.map((t) => t.date.millisecondsSinceEpoch), [_ms(3), _ms(1)]);
      expect(found.every((t) => t.source == AppConstants.smsImportSource),
          isTrue);
    });

    test('does not write anything', () async {
      inbox = [_sms(_debit, 1)];
      await SmsImportService.scan();
      expect(txBox.isEmpty, isTrue);
    });

    test('queries the whole inbox when no date is given', () async {
      await SmsImportService.scan();
      expect(queriedSince, 0);
    });

    test('queries from the chosen date', () async {
      final since = DateTime(2026, 8, 15);
      await SmsImportService.scan(since: since);
      expect(queriedSince, since.millisecondsSinceEpoch);
    });

    test('skips a message whose text is already saved', () async {
      await txBox.add(_saved(originalText: _debit.toUpperCase()));
      inbox = [_sms(_debit, 1), _sms(_credit, 2)];

      final found = await SmsImportService.scan();

      expect(found.map((t) => t.amount), [1200.0]);
    });

    test('skips a message whose reference is already saved', () async {
      await txBox.add(_saved(reference: 'TXN123456'));
      inbox = [_sms(_debit, 1), _sms(_credit, 2)];

      final found = await SmsImportService.scan();

      expect(found.map((t) => t.amount), [1200.0]);
    });

    test('returns a repeated message only once', () async {
      inbox = [_sms(_debit, 1), _sms(_debit, 2)];

      final found = await SmsImportService.scan();

      expect(found, hasLength(1));
    });

    test('returns nothing for an empty inbox', () async {
      expect(await SmsImportService.scan(), isEmpty);
    });
  });

  group('TransactionViewModel.addTransactions', () {
    late TransactionViewModel vm;

    setUp(() {
      vm = TransactionViewModel(TransactionRepository(), SettingsRepository());
    });

    // A live view model keeps listening to the box, which would multiply
    // toasts in later tests.
    tearDown(() => vm.dispose());

    Transaction tx(double amount,
            {required bool income, bool transfer = false, String? source}) =>
        Transaction(
          amount: amount,
          note: 'n',
          category: 'c',
          account: 'a',
          date: DateTime(2026, 9, 1),
          isIncome: income,
          isTransfer: transfer,
          source: source,
        );

    test('stores every transaction and moves the balance once by the net',
        () async {
      await vm.updateBalance(1000);

      await vm.addTransactions(
          [tx(300, income: true), tx(50, income: false), tx(20, income: false)]);

      expect(txBox.length, 3);
      expect(balanceBox.get('currentBalance'), 1230.0);
    });

    test('ignores transfers when adjusting the balance', () async {
      await vm.updateBalance(100);

      await vm.addTransactions([tx(75, income: false, transfer: true)]);

      expect(txBox.length, 1);
      expect(balanceBox.get('currentBalance'), 100.0);
    });

    test('toasts live detections but not imported SMS', () async {
      await vm.addTransactions(
          [tx(10, income: false, source: AppConstants.smsImportSource)]);
      await pumpEventQueue();
      expect(toastCalls, isEmpty);

      await vm.addTransactions([tx(10, income: false, source: 'SMS')]);
      await pumpEventQueue();
      expect(toastCalls, ['showToast']);
    });

    test('is a no-op for an empty batch', () async {
      await vm.updateBalance(100);

      await vm.addTransactions([]);

      expect(txBox.isEmpty, isTrue);
      expect(balanceBox.get('currentBalance'), 100.0);
    });
  });
}
