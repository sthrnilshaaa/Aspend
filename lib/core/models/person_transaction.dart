import 'package:hive/hive.dart';

import '../utils/json_reader.dart';
part 'person_transaction.g.dart';

@HiveType(typeId: 4)
class PersonTransaction extends HiveObject {
  @HiveField(0)
  String personName;
  @HiveField(1)
  double amount;
  @HiveField(2)
  String note;
  @HiveField(3)
  DateTime date;
  @HiveField(4)
  bool isIncome;

  @HiveField(5)
  String? category;

  @HiveField(6)
  String? account;

  // Key of the paired main-ledger Transaction, when this person transaction
  // was also recorded there ("Also add to main transactions"). Null means
  // it exists only in this person's ledger. Kept in sync from both sides —
  // see AddTransactionDialog._submit and the delete flows in
  // person_details_page.dart / people_page.dart.
  @HiveField(7)
  int? linkedTransactionKey;

  PersonTransaction({
    required this.personName,
    required this.amount,
    required this.note,
    required this.date,
    required this.isIncome,
    this.category,
    this.account,
    this.linkedTransactionKey,
  });

  Map<String, dynamic> toJson() => {
        'personName': personName,
        'amount': amount,
        'note': note,
        'date': date.toIso8601String(),
        'isIncome': isIncome,
        'category': category,
        'account': account,
        'linkedTransactionKey': linkedTransactionKey,
      };

  /// A detached copy with every field, safe to store as a new record.
  PersonTransaction copy() => PersonTransaction(
        personName: personName,
        amount: amount,
        note: note,
        date: date,
        isIncome: isIncome,
        category: category,
        account: account,
        linkedTransactionKey: linkedTransactionKey,
      );

  /// Rebuilds an entry from a backup. [linkedTransactionKey] is a Hive key
  /// that only means something inside the box it came from, so it is left
  /// out here — the restore re-links records itself.
  factory PersonTransaction.fromJson(Map<String, dynamic> json) {
    final amount = JsonReader.signedAmount(json, 'amount');
    return PersonTransaction(
      personName: JsonReader.string(json, 'personName'),
      amount: amount,
      note: JsonReader.string(json, 'note', fallback: ''),
      date: JsonReader.date(json, 'date'),
      // Backups older than the isIncome field carried the direction in the
      // sign of the amount.
      isIncome: JsonReader.boolean(json, 'isIncome', fallback: amount >= 0),
      category: JsonReader.optionalString(json, 'category'),
      account: JsonReader.optionalString(json, 'account'),
    );
  }
}
