import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/budget.dart';
import 'package:aspends_tracker/core/models/goal.dart';
import 'package:aspends_tracker/core/models/recurring_rule.dart';
import 'package:aspends_tracker/core/models/person.dart';
import 'package:aspends_tracker/core/models/person_transaction.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/services/attachment_store.dart';
import 'package:aspends_tracker/core/services/backup/backup_archive.dart';
import 'package:aspends_tracker/core/services/backup/backup_data.dart';
import 'package:aspends_tracker/core/services/backup_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  late Box<Transaction> txBox;
  late Box<Person> peopleBox;
  late Box<PersonTransaction> personTxBox;
  late Box<Budget> budgetBox;
  late Box<Goal> goalBox;
  late Box<GoalItem> goalItemBox;
  late Box<RecurringRule> recurringBox;
  late Box settingsBox;
  late Box<double> balanceBox;

  setUpAll(() {
    Hive.registerAdapter(TransactionAdapter());
    Hive.registerAdapter(PersonAdapter());
    Hive.registerAdapter(PersonTransactionAdapter());
    Hive.registerAdapter(BudgetAdapter());
    Hive.registerAdapter(GoalAdapter());
    Hive.registerAdapter(GoalItemAdapter());
    Hive.registerAdapter(RecurringRuleAdapter());
  });

  setUp(() async {
    root = await Directory.systemTemp.createTemp('aspends_backup_test');
    Hive.init(p.join(root.path, 'hive'));
    AttachmentStore.documentsDirectoryOverride =
        () async => Directory(p.join(root.path, 'docs'));
    txBox = await Hive.openBox<Transaction>(AppConstants.transactionsBox);
    peopleBox = await Hive.openBox<Person>(AppConstants.peopleBox);
    personTxBox = await Hive.openBox<PersonTransaction>(
        AppConstants.personTransactionsBox);
    budgetBox = await Hive.openBox<Budget>(AppConstants.budgetsBox);
    goalBox = await Hive.openBox<Goal>(AppConstants.goalsBox);
    goalItemBox = await Hive.openBox<GoalItem>(AppConstants.goalItemsBox);
    recurringBox =
        await Hive.openBox<RecurringRule>(AppConstants.recurringBox);
    settingsBox = await Hive.openBox(AppConstants.settingsBox);
    balanceBox = await Hive.openBox<double>(AppConstants.balanceBox);
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await Hive.close();
    AttachmentStore.documentsDirectoryOverride = null;
    await root.delete(recursive: true);
  });

  Future<void> wipe() async {
    await txBox.clear();
    await peopleBox.clear();
    await personTxBox.clear();
    await budgetBox.clear();
    await goalBox.clear();
    await goalItemBox.clear();
    await recurringBox.clear();
    await settingsBox.clear();
    await balanceBox.clear();
  }

  String out(String name) => p.join(root.path, name);

  /// A realistic install: a receipt photo, a person-linked transaction pair
  /// whose keys are not 0 (so key remapping is actually exercised), a
  /// budget, and both portable and device-only settings.
  Future<File> seed() async {
    final photo = File(out('picked.jpg'))..writeAsBytesSync([1, 2, 3, 4, 5]);
    final stored = await AttachmentStore.persist(photo.path);

    // Burn a few keys so the linked pair doesn't sit at key 0.
    for (var i = 0; i < 3; i++) {
      final filler = Transaction(
          amount: 1,
          note: 'filler$i',
          category: 'Misc',
          account: 'Cash',
          date: DateTime(2026, 1, 1 + i),
          isIncome: false);
      await txBox.add(filler);
      await filler.delete();
    }

    final lunch = Transaction(
      amount: 250,
      note: 'Lunch',
      category: 'Food',
      account: 'Cash',
      date: DateTime(2026, 9, 1, 13),
      isIncome: false,
      imagePaths: [stored],
      reference: 'REF123',
      originalText: 'debited Rs 250',
      source: 'SMS',
    );
    await txBox.add(lunch);
    final lent = Transaction(
      amount: 500,
      note: 'Lent to Asha',
      category: 'Loan',
      account: 'Cash',
      date: DateTime(2026, 9, 2, 10),
      isIncome: false,
    );
    final lentKey = await txBox.add(lent);
    await txBox.add(Transaction(
      amount: 1000,
      note: 'Move',
      category: 'Transfer',
      account: 'Cash',
      date: DateTime(2026, 9, 3),
      isIncome: false,
      isTransfer: true,
      toAccount: 'Bank',
    ));

    await peopleBox.add(Person(name: 'Asha', photoPath: stored, upiId: 'a@b'));
    final personTx = PersonTransaction(
      personName: 'Asha',
      amount: 500,
      note: 'Lent to Asha',
      date: DateTime(2026, 9, 2, 10),
      isIncome: false,
      linkedTransactionKey: lentKey,
    );
    final personTxKey = await personTxBox.add(personTx);
    lent.linkedPersonKey = personTxKey;
    await lent.save();

    await budgetBox.add(Budget(category: 'Food', amount: 3000));
    final trip = Goal(
        title: 'Goa trip',
        targetAmount: 30000,
        savedAmount: 5000,
        deadline: DateTime(2027, 1, 15),
        pinned: true);
    await goalBox.add(trip);
    await goalItemBox.add(GoalItem(
        goalId: trip.id,
        title: 'Flights',
        price: 9000,
        link: 'https://example.com/flights',
        done: true));
    await goalItemBox.add(GoalItem(goalId: trip.id, title: 'Hotel', price: 12000));
    await recurringBox.add(RecurringRule(
        amount: 15000,
        note: 'Rent',
        category: 'Housing',
        account: 'Bank',
        isIncome: false,
        nextDue: DateTime(2026, 10, 31),
        autoPost: false));
    await settingsBox.putAll({
      'monthlyBudget': 20000.0,
      'expenseCategories': ['Food', 'Loan'],
      'appLockEnabled': true,
      'introCompleted': true,
    });
    await balanceBox.put('currentBalance', 4321.0);
    return File(stored);
  }

  test('a full backup restores onto a clean install', () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    await wipe();

    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.merge);

    expect(txBox.length, 3);
    final lunch = txBox.values.firstWhere((t) => t.note == 'Lunch');
    expect(lunch.reference, 'REF123');
    expect(lunch.originalText, 'debited Rs 250');
    expect(lunch.source, 'SMS');
    expect(lunch.imagePaths, hasLength(1));
    expect(File(lunch.imagePaths!.single).readAsBytesSync(), [1, 2, 3, 4, 5]);

    final transfer = txBox.values.firstWhere((t) => t.isTransfer);
    expect(transfer.toAccount, 'Bank');

    final asha = peopleBox.values.single;
    expect(asha.upiId, 'a@b');
    expect(File(asha.photoPath!).existsSync(), isTrue);

    expect(budgetBox.values.single.amount, 3000);
    final trip = goalBox.values.single;
    expect(trip.title, 'Goa trip');
    expect(trip.savedAmount, 5000);
    expect(trip.deadline, DateTime(2027, 1, 15));
    expect(trip.pinned, isTrue);
    expect(goalItemBox.length, 2);
    expect(goalItemBox.values.every((i) => i.goalId == trip.id), isTrue);
    final flights = goalItemBox.values.firstWhere((i) => i.title == 'Flights');
    expect(flights.done, isTrue);
    expect(flights.link, 'https://example.com/flights');
    final rent = recurringBox.values.single;
    expect(rent.note, 'Rent');
    expect(rent.nextDue, DateTime(2026, 10, 31));
    expect(rent.anchorDay, 31);
    expect(rent.autoPost, isFalse);
    expect(settingsBox.get('monthlyBudget'), 20000.0);
    expect(settingsBox.get('expenseCategories'), ['Food', 'Loan']);
    expect(balanceBox.get('currentBalance'), 4321.0);
  });

  test('links between the two ledgers follow the new keys', () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    await wipe();
    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.merge);

    final lent = txBox.values.firstWhere((t) => t.note == 'Lent to Asha');
    final personTx = personTxBox.values.single;
    expect(lent.linkedPersonKey, personTx.key);
    expect(personTx.linkedTransactionKey, lent.key);
    // Every other record stays unlinked rather than pointing somewhere.
    expect(
        txBox.values
            .where((t) => t.note != 'Lent to Asha')
            .every((t) => t.linkedPersonKey == null),
        isTrue);
  });

  test('device-only settings are neither exported nor restored', () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    final opened = await BackupArchive.open(backup);
    final exported = opened.json['settings'] as Map;
    await opened.close();
    expect(exported.containsKey('appLockEnabled'), isFalse);
    expect(exported.containsKey('introCompleted'), isFalse);

    // A hand-edited backup trying to switch the lock off is ignored.
    await settingsBox.put('appLockEnabled', true);
    final crafted = File(out('crafted.json'))
      ..writeAsStringSync(jsonEncode({
        'transactions': [],
        'settings': {'appLockEnabled': false, 'monthlyBudget': 5},
      }));
    await BackupService.restoreFromFile(crafted,
        strategy: RestoreStrategy.overwrite);
    expect(settingsBox.get('appLockEnabled'), isTrue);
    expect(settingsBox.get('monthlyBudget'), 5.0);
    expect(settingsBox.get('monthlyBudget'), isA<double>());
  });

  test('restoring the same backup twice adds nothing and keeps the balance',
      () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.merge);
    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.overwrite);

    expect(txBox.length, 3);
    expect(peopleBox.length, 1);
    expect(personTxBox.length, 1);
    expect(budgetBox.length, 1);
    expect(goalBox.length, 1);
    expect(goalItemBox.length, 2);
    expect(recurringBox.length, 1);
    expect(balanceBox.get('currentBalance'), 4321.0);
  });

  test('overwriting never moves a recurring schedule backwards', () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    // Since the backup, this device has dealt with October's rent.
    final rent = recurringBox.values.single
      ..nextDue = DateTime(2026, 11, 30)
      ..amount = 16000;
    await rent.save();

    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.overwrite);

    final after = recurringBox.values.single;
    expect(after.amount, 15000, reason: 'other fields come from the backup');
    expect(after.nextDue, DateTime(2026, 11, 30));
  });

  test('a checklist item without its goal is not restored', () async {
    final file = File(out('orphan.json'))
      ..writeAsStringSync(jsonEncode({
        'formatVersion': 2,
        'goals': [
          {'id': 'g1', 'title': 'Laptop'}
        ],
        'goalItems': [
          {'id': 'i1', 'goalId': 'g1', 'title': 'Charger', 'price': 50},
          {'id': 'i2', 'goalId': 'missing', 'title': 'Orphan'},
        ],
      }));
    await BackupService.restoreFromFile(file, strategy: RestoreStrategy.merge);
    expect(goalBox.values.single.title, 'Laptop');
    expect(goalItemBox.values.single.title, 'Charger');
  });

  test('merging into existing data moves the balance by what was added',
      () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('b.zip'));
    await wipe();
    await txBox.add(Transaction(
        amount: 100,
        note: 'Already here',
        category: 'Food',
        account: 'Cash',
        date: DateTime(2026, 8, 1),
        isIncome: false));
    await balanceBox.put('currentBalance', 900.0);

    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.merge);

    expect(txBox.length, 4);
    // -250 lunch, -500 lent; the transfer doesn't move the total.
    expect(balanceBox.get('currentBalance'), 150.0);
  });

  test('a password-protected backup needs the right password', () async {
    await seed();
    final backup = await BackupService.writeFullBackup(out('locked.zip'),
        password: 'correct horse');
    expect(backup.readAsStringSync(encoding: latin1).contains('Lunch'),
        isFalse);
    await wipe();

    await expectLater(
      BackupService.restoreFromFile(backup, strategy: RestoreStrategy.merge),
      throwsA(isA<BackupPasswordException>()
          .having((e) => e.wasWrong, 'wasWrong', isFalse)),
    );
    await expectLater(
      BackupService.restoreFromFile(backup,
          strategy: RestoreStrategy.merge, password: 'nope'),
      throwsA(isA<BackupPasswordException>()
          .having((e) => e.wasWrong, 'wasWrong', isTrue)),
    );
    expect(txBox.isEmpty, isTrue);

    await BackupService.restoreFromFile(backup,
        strategy: RestoreStrategy.merge, password: 'correct horse');
    expect(txBox.length, 3);
    final lunch = txBox.values.firstWhere((t) => t.note == 'Lunch');
    expect(File(lunch.imagePaths!.single).readAsBytesSync(), [1, 2, 3, 4, 5]);
  });

  test('a version-1 JSON backup still restores, without stale links',
      () async {
    final legacy = File(out('old.json'))
      ..writeAsStringSync(jsonEncode({
        'transactions': [
          {
            'amount': 80,
            'note': 'Tea',
            'category': 'Food',
            'account': 'Cash',
            'date': '2026-05-01T09:00:00.000',
            'isIncome': false,
            'imagePaths': ['/data/user/0/gone/cache/x.jpg'],
            'linkedPersonKey': 7,
          }
        ],
        'people': [
          {'name': 'Ravi', 'photoPath': null, 'upiId': null}
        ],
        'personTransactions': [
          {
            'personName': 'Ravi',
            'amount': -40,
            'note': 'Chai',
            'date': '2026-05-01T09:00:00.000',
            'linkedTransactionKey': 3,
          }
        ],
        'settings': {'monthlyBudget': 1000.0},
        'balance': 55,
      }));

    await BackupService.restoreFromFile(legacy,
        strategy: RestoreStrategy.merge);

    final tea = txBox.values.single;
    expect(tea.amount, 80);
    expect(tea.imagePaths, isNull); // the photo isn't on this device
    expect(tea.linkedPersonKey, isNull);
    final chai = personTxBox.values.single;
    expect(chai.isIncome, isFalse); // direction taken from the sign
    expect(chai.linkedTransactionKey, isNull);
    expect(balanceBox.get('currentBalance'), 55.0);
  });

  test('a malformed backup is rejected and changes nothing', () async {
    await seed();
    final before = txBox.values.map((t) => t.note).toList();

    final cases = <String, Object?>{
      'not json': 'hello',
      'wrong shape': [1, 2, 3],
      'text amount': {
        'transactions': [
          {'amount': 'lots', 'date': '2026-05-01T09:00:00.000'}
        ]
      },
      'missing date': {
        'transactions': [
          {'amount': 5}
        ]
      },
      'newer format': {'formatVersion': 99, 'transactions': []},
      'records not a list': {'transactions': 'many'},
    };
    for (final entry in cases.entries) {
      final file = File(out('bad.json'))
        ..writeAsStringSync(entry.value is String
            ? entry.value as String
            : jsonEncode(entry.value));
      await expectLater(
        BackupService.restoreFromFile(file, strategy: RestoreStrategy.merge),
        throwsFormatException,
        reason: entry.key,
      );
    }
    expect(txBox.values.map((t) => t.note).toList(), before);
    expect(balanceBox.get('currentBalance'), 4321.0);
  });

  test('archive entry names cannot write outside the attachment store',
      () async {
    final json = utf8.encode(jsonEncode({
      'formatVersion': 2,
      'transactions': [
        {
          'amount': 10,
          'note': 'Sneaky',
          'category': 'Food',
          'account': 'Cash',
          'date': '2026-05-01T09:00:00.000',
          'isIncome': false,
          'imagePaths': [
            'images/../../escape.jpg',
            'images/notes.txt',
            'images/ok.png',
          ],
        }
      ],
    }));
    final archive = Archive()
      ..addFile(ArchiveFile(BackupFormat.jsonEntry, json.length, json))
      ..addFile(ArchiveFile('images/../../escape.jpg', 3, [9, 9, 9]))
      ..addFile(ArchiveFile('images/notes.txt', 3, [9, 9, 9]))
      ..addFile(ArchiveFile('images/ok.png', 3, [7, 7, 7]));
    final file = File(out('crafted.zip'))
      ..writeAsBytesSync(ZipEncoder().encode(archive)!);

    await BackupService.restoreFromFile(file, strategy: RestoreStrategy.merge);

    final store = await AttachmentStore.directory();
    final paths = txBox.values.single.imagePaths!;
    // The .txt entry is refused; the two images land inside the store
    // under generated names regardless of what the archive called them.
    expect(paths, hasLength(2));
    for (final path in paths) {
      expect(p.isWithin(store.path, path), isTrue);
      expect(p.basename(path).contains('escape'), isFalse);
    }
    expect(File(out('escape.jpg')).existsSync(), isFalse);
    expect(File(p.join(root.path, '..', 'escape.jpg')).existsSync(), isFalse);
  });
}
