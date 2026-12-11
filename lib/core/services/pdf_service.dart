import 'dart:io';
//import 'package:flutter/services.dart';
import 'package:aspends_tracker/core/models/person.dart';
import 'package:aspends_tracker/core/models/person_transaction.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/services/currency_service.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
//import 'package:pdf/pdf.dart';
import 'package:flutter/material.dart' show DateTimeRange;
import 'package:pdf/widgets.dart' as pw;
class PDFService {
  static Future<File> generateHomeTransactionPDF({DateTimeRange? range}) async {
    final box = Hive.box<Transaction>('transactions');
    final pdf = pw.Document();
    final txList = range == null
        ? box.values.toList()
        : box.values
            .where((t) =>
                !t.date.isBefore(range.start) &&
                t.date.isBefore(range.end.add(const Duration(days: 1))))
            .toList();
    final currencySymbol =
        CurrencyService.resolveCurrency(SettingsRepository()).symbol;
    final title = range == null
        ? 'Aspends Tracker - All Transactions'
        : 'Aspends Tracker - ${range.start.toString().split(' ').first} to ${range.end.toString().split(' ').first}';

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Header(level: 0, text: title),
          // ignore: deprecated_member_use
          pw.Table.fromTextArray(
            headers: ['Date', 'Note', 'Amount', 'Account', 'Category'],
            data: txList.map((tx) {
              return [
                tx.date.toString().split('.').first,
                tx.note,
                '${tx.isIncome ? '+' : '-'}$currencySymbol${tx.amount.toStringAsFixed(2)}',
                tx.account,
                tx.category,
              ];
            }).toList(),
          ),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/home_transactions.pdf');
    return file.writeAsBytes(await pdf.save());
  }

  static Future<File> generatePeopleTransactionPDF({DateTimeRange? range}) async {
    final personBox = Hive.box<Person>('people');
    final txBox = Hive.box<PersonTransaction>('personTransactions');
    final pdf = pw.Document();
    final currencySymbol =
        CurrencyService.resolveCurrency(SettingsRepository()).symbol;

    for (var person in personBox.values) {
      final txs = txBox.values
          .where((tx) =>
              tx.personName == person.name &&
              (range == null ||
                  (!tx.date.isBefore(range.start) &&
                      tx.date.isBefore(range.end.add(const Duration(days: 1))))))
          .toList();

      pdf.addPage(
        pw.MultiPage(
          build: (context) => [
            pw.Header(level: 0, text: 'Transactions for ${person.name}'),
            txs.isEmpty
                ? pw.Paragraph(text: 'No transactions yet.')
                // ignore: deprecated_member_use
                : pw.Table.fromTextArray(
                    headers: ['Date', 'Note', 'Amount'],
                    data: txs.map((tx) {
                      return [
                        tx.date.toString().split('.').first,
                        tx.note,
                        '${tx.amount >= 0 ? '+' : '-'}$currencySymbol${tx.amount.toStringAsFixed(2)}',
                      ];
                    }).toList(),
                  ),
            pw.SizedBox(height: 20),
          ],
        ),
      );
    }

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/person_transactions.pdf');
    return file.writeAsBytes(await pdf.save());
  }
}
