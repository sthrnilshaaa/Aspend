import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/services/native_bridge.dart';
import 'package:aspends_tracker/core/utils/transaction_parser.dart';
import 'package:aspends_tracker/core/utils/transaction_utils.dart';

/// Finds past transactions in the SMS inbox so the user can review them
/// before importing. It runs the same [TransactionParser] as auto-detection
/// but never writes anything, and works whether auto-detection is on or off.
class SmsImportService {
  // Parsing a large inbox is CPU-bound; yielding this often keeps the
  // scanning spinner animating instead of freezing.
  static const int _yieldEvery = 200;

  static final TransactionRepository _repo = TransactionRepository();

  /// Scans SMS received since [since] (the whole inbox when null) and returns
  /// the transactions detection recognises that aren't already saved,
  /// newest first.
  static Future<List<Transaction>> scan({DateTime? since}) async {
    final messages =
        await NativeBridge.querySmsHistory(since?.millisecondsSinceEpoch ?? 0);
    final known = _savedKeys();
    final found = <Transaction>[];

    for (var i = 0; i < messages.length; i++) {
      final tx = _toTransaction(messages[i]);
      if (tx != null && _remember(known, tx)) found.add(tx);
      if (i % _yieldEvery == 0) await Future<void>.delayed(Duration.zero);
    }
    return found..sort((a, b) => b.date.compareTo(a.date));
  }

  static Transaction? _toTransaction(Map<String, dynamic> sms) {
    final parsed = TransactionParser.parse(
      sms['body'] as String? ?? '',
      packageName: sms['sender'] as String? ?? '',
    );
    if (parsed == null || parsed.isBalanceUpdate || parsed.amount <= 0) {
      return null;
    }

    final tx = parsed.toTransaction()..source = AppConstants.smsImportSource;
    final timestamp = sms['timestamp'] as int?;
    if (timestamp != null) {
      tx.date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    }
    return tx;
  }

  static Set<String> _savedKeys() => {
        for (final t in _repo.getAllTransactions()) ..._identityKeys(t),
      };

  /// Adds [tx]'s keys to [known]; false if it was already there (a duplicate).
  static bool _remember(Set<String> known, Transaction tx) {
    final keys = _identityKeys(tx).toList();
    if (keys.any(known.contains)) return false;
    known.addAll(keys);
    return true;
  }

  /// What makes a transaction "the same one": the SMS it came from, or the
  /// bank reference it carries.
  static Iterable<String> _identityKeys(Transaction t) sync* {
    final text = t.originalText;
    if (text != null && text.isNotEmpty) {
      yield 'text:${TransactionUtils.normalizeText(text)}';
    }
    final ref = t.reference;
    if (ref != null && ref.isNotEmpty) yield 'ref:$ref';
  }
}
