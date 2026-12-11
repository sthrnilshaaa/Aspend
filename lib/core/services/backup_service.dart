import 'dart:io';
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
import 'package:aspends_tracker/core/services/backup/backup_restorer.dart';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart' as fp;
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

export 'package:aspends_tracker/core/services/backup/backup_archive.dart'
    show BackupPasswordException;
export 'package:aspends_tracker/core/services/backup/backup_restorer.dart'
    show RestoreStrategy;

class BackupService {
  static Future<void> exportToCsvAndShare() async {
    final box = Hive.box<Transaction>(AppConstants.transactionsBox);
    final txs = box.values.toList();

    List<List<dynamic>> rows = [];
    rows.add(['Date', 'Note', 'Amount', 'Category', 'Account', 'Type']);

    for (var tx in txs) {
      List<dynamic> row = [];
      row.add(tx.date.toString());
      row.add(tx.note);
      row.add(tx.amount);
      row.add(tx.category);
      row.add(tx.account);
      row.add(tx.isIncome ? 'Income' : 'Expense');
      rows.add(row);
    }
    String csvData = Csv().encode(rows);
    final dir = await _freshExportDirectory();
    final file = File(p.join(dir.path,
        'aspends_transactions_${DateTime.now().millisecondsSinceEpoch}.csv'));
    await file.writeAsString(csvData);

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: 'Aspends Transactions Export (CSV)',
      ),
    );
  }

  /// Builds a full backup — every record, the portable settings and all
  /// attached photos — as one ZIP and hands it to the share sheet. A
  /// non-empty [password] encrypts the file.
  static Future<void> exportFullBackupAndShare({String? password}) async {
    final dir = await _freshExportDirectory();
    final stamp = DateTime.now()
        .toIso8601String()
        .substring(0, 19)
        .replaceAll(RegExp(r'[-:]'), '')
        .replaceAll('T', '_');
    final file = await writeFullBackup(
      p.join(dir.path, 'aspends_backup_$stamp.zip'),
      password: password,
    );

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: 'Aspends Full Backup',
      ),
    );
  }

  /// Writes a full backup to [outputPath]. Separate from sharing so it can
  /// be exercised without the platform share sheet.
  static Future<File> writeFullBackup(String outputPath,
      {String? password}) async {
    final txBox = Hive.box<Transaction>(AppConstants.transactionsBox);
    final peopleBox = Hive.box<Person>(AppConstants.peopleBox);
    final personTxBox =
        Hive.box<PersonTransaction>(AppConstants.personTransactionsBox);
    final budgetBox = Hive.box<Budget>(AppConstants.budgetsBox);
    final settingsBox = Hive.box(AppConstants.settingsBox);

    // Archive entry name -> file on disk. The JSON refers to photos by
    // entry name, never by this device's file path.
    final images = <String, String>{};
    final entryBySource = <String, String>{};
    String? entryFor(String? path) {
      if (path == null || !AttachmentStore.isAllowedImage(path)) return null;
      if (!File(path).existsSync()) return null;
      return entryBySource.putIfAbsent(path, () {
        final name = '${BackupFormat.imagesPrefix}${images.length + 1}'
            '${p.extension(path).toLowerCase()}';
        images[name] = path;
        return name;
      });
    }

    final json = <String, dynamic>{
      'formatVersion': BackupFormat.currentVersion,
      'exportDate': DateTime.now().toIso8601String(),
      'transactions': [
        for (final t in txBox.values)
          {
            ...t.toJson(),
            'key': t.key,
            'imagePaths': [
              for (final path in t.imagePaths ?? const <String>[])
                if (entryFor(path) case final String entry) entry,
            ],
          },
      ],
      'people': [
        for (final person in peopleBox.values)
          {...person.toJson(), 'photoPath': entryFor(person.photoPath)},
      ],
      'personTransactions': [
        for (final t in personTxBox.values) {...t.toJson(), 'key': t.key},
      ],
      'budgets': [for (final b in budgetBox.values) b.toJson()],
      'goals': [
        for (final g in Hive.box<Goal>(AppConstants.goalsBox).values)
          g.toJson(),
      ],
      'goalItems': [
        for (final i in Hive.box<GoalItem>(AppConstants.goalItemsBox).values)
          i.toJson(),
      ],
      'recurringRules': [
        for (final r
            in Hive.box<RecurringRule>(AppConstants.recurringBox).values)
          r.toJson(),
      ],
      'settings': BackupData.exportableSettings(settingsBox.toMap()),
      'balance': Hive.box<double>(AppConstants.balanceBox)
          .get('currentBalance', defaultValue: 0.0),
    };

    return BackupArchive.write(
      outputPath: outputPath,
      json: json,
      images: images,
      password: password,
    );
  }

  /// Lets the user pick a backup (ZIP, or the older JSON format) and
  /// restores it. Returns false when they cancel.
  ///
  /// [askPassword] is called when the file turns out to be encrypted — and
  /// again, with `wasWrong` true, each time the answer doesn't open it.
  /// Returning null from it cancels the restore.
  static Future<bool> restoreFromPickedFile({
    required RestoreStrategy strategy,
    required Future<String?> Function({required bool wasWrong}) askPassword,
  }) async {
    final fp.PlatformFile? result = await fp.FilePicker.pickFile(
      type: fp.FileType.custom,
      allowedExtensions: ['zip', 'json'],
    );
    if (result == null || result.path == null) return false;

    final file = File(result.path!);
    String? password;
    while (true) {
      try {
        await restoreFromFile(file, strategy: strategy, password: password);
        return true;
      } on BackupPasswordException catch (e) {
        password = await askPassword(wasWrong: e.wasWrong);
        if (password == null) return false;
      }
    }
  }

  /// Restores [file]. Nothing is written until the whole backup has been
  /// read and validated; a failure while writing rolls every change back.
  static Future<void> restoreFromFile(
    File file, {
    required RestoreStrategy strategy,
    String? password,
  }) async {
    final opened = await BackupArchive.open(file, password: password);
    try {
      final data = BackupData.fromJson(opened.json);
      final images = await opened.extractImages(data.referencedImages);
      await BackupRestorer().apply(data, strategy: strategy, images: images);
    } finally {
      await opened.close();
    }
  }

  /// A clean folder for the file about to be shared. Earlier exports are
  /// removed first so plain-text copies of the user's finances don't pile
  /// up in the cache after they have been shared.
  static Future<Directory> _freshExportDirectory() async {
    final temp = await getTemporaryDirectory();
    final dir = Directory(p.join(temp.path, 'exports'));
    try {
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (e) {
      debugPrint('Could not clear old exports: $e');
    }
    await dir.create(recursive: true);
    return dir;
  }
}
