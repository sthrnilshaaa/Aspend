import 'package:hive/hive.dart';

import '../utils/json_reader.dart';

part 'transaction.g.dart';

@HiveType(typeId: 0)
class Transaction extends HiveObject {
  @HiveField(0)
  double amount;

  @HiveField(1)
  String note;

  @HiveField(2)
  String category;

  @HiveField(3)
  String account;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  bool isIncome;

  @HiveField(6)
  List<String>? imagePaths;

  @HiveField(7)
  String? bankName;

  @HiveField(8)
  String? reference;

  @HiveField(9)
  double? balanceAfter;

  @HiveField(10)
  String? originalText;

  @HiveField(11)
  String? source;

  // Marks a transfer between two of the user's own accounts. Transfers are
  // excluded from income/expense totals and don't move `totalBalance` (the
  // money never left the user's own pool) but still show up in history for
  // record-keeping. See TransactionViewModel.addTransaction/updateTransaction.
  @HiveField(12, defaultValue: false)
  bool isTransfer;

  // Destination account for a transfer (isTransfer == true). Unused otherwise.
  @HiveField(14)
  String? toAccount;

  // Key of the paired PersonTransaction, when this was recorded via "Also
  // add to main transactions" from a person's page. Null for an ordinary
  // transaction. Kept in sync from both sides — see
  // AddTransactionDialog._submit and the delete flows in
  // transaction_tile.dart / person_details_page.dart.
  @HiveField(15)
  int? linkedPersonKey;

  Transaction({
    required this.amount,
    required this.note,
    required this.category,
    required this.account,
    required this.date,
    required this.isIncome,
    this.imagePaths,
    this.bankName,
    this.reference,
    this.balanceAfter,
    this.originalText,
    this.source,
    this.isTransfer = false,
    this.toAccount,
    this.linkedPersonKey,
  });

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'note': note,
        'category': category,
        'account': account,
        'date': date.toIso8601String(),
        'isIncome': isIncome,
        'imagePaths': imagePaths,
        'bankName': bankName,
        'reference': reference,
        'balanceAfter': balanceAfter,
        'originalText': originalText,
        'source': source,
        'isTransfer': isTransfer,
        'toAccount': toAccount,
        'linkedPersonKey': linkedPersonKey,
      };

  /// A detached copy with every field, safe to store as a new record.
  Transaction copy() => Transaction(
        amount: amount,
        note: note,
        category: category,
        account: account,
        date: date,
        isIncome: isIncome,
        imagePaths: imagePaths == null ? null : List.of(imagePaths!),
        bankName: bankName,
        reference: reference,
        balanceAfter: balanceAfter,
        originalText: originalText,
        source: source,
        isTransfer: isTransfer,
        toAccount: toAccount,
        linkedPersonKey: linkedPersonKey,
      );

  /// Rebuilds a transaction from a backup entry. [linkedPersonKey] is a
  /// Hive key that is only meaningful inside the box it came from, so it is
  /// deliberately left out here — the restore re-links records itself.
  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        amount: JsonReader.amount(json, 'amount', fallback: 0),
        note: JsonReader.string(json, 'note', fallback: ''),
        category: JsonReader.string(json, 'category', fallback: ''),
        account: JsonReader.string(json, 'account', fallback: ''),
        date: JsonReader.date(json, 'date'),
        isIncome: JsonReader.boolean(json, 'isIncome'),
        imagePaths: JsonReader.optionalStringList(json, 'imagePaths'),
        bankName: JsonReader.optionalString(json, 'bankName'),
        reference: JsonReader.optionalString(json, 'reference'),
        // An overdrawn account reports a negative balance.
        balanceAfter: JsonReader.optionalSignedAmount(json, 'balanceAfter'),
        originalText: JsonReader.optionalString(json, 'originalText'),
        source: JsonReader.optionalString(json, 'source'),
        isTransfer: JsonReader.boolean(json, 'isTransfer'),
        toAccount: JsonReader.optionalString(json, 'toAccount'),
      );
}
