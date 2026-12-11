import 'package:hive/hive.dart';

import '../const/app_constants.dart';
import '../models/budget.dart';
import '../models/person_transaction.dart';
import '../models/recurring_rule.dart';
import '../models/transaction.dart';

/// Keeps stored records pointing at the right category or account when one
/// is renamed.
///
/// Categories and accounts are referenced by name throughout the data —
/// on transactions, person entries, budgets and recurring rules. Renaming
/// one in Settings therefore has to rename it everywhere, or the records
/// made under the old name silently fall out of that wallet's balance, the
/// category's budget and every filter.
class LedgerReferences {
  LedgerReferences._();

  static Box<T>? _box<T>(String name) =>
      Hive.isBoxOpen(name) ? Hive.box<T>(name) : null;

  static bool _same(String? a, String b) =>
      a != null && a.trim().toLowerCase() == b.trim().toLowerCase();

  /// Renames an expense ([isIncome] false) or income category on every
  /// record of that kind. Returns how many records changed.
  static Future<int> renameCategory(
      String oldName, String newName, {required bool isIncome}) async {
    if (oldName == newName) return 0;
    var changed = 0;

    final transactions = _box<Transaction>(AppConstants.transactionsBox);
    for (final t in transactions?.values.toList() ?? const <Transaction>[]) {
      // Income and expense lists are separate, so a same-named category in
      // the other list is a different category and is left alone.
      if (t.isIncome == isIncome && !t.isTransfer && _same(t.category, oldName)) {
        t.category = newName;
        await t.save();
        changed++;
      }
    }

    final personTx =
        _box<PersonTransaction>(AppConstants.personTransactionsBox);
    for (final t
        in personTx?.values.toList() ?? const <PersonTransaction>[]) {
      if (t.isIncome == isIncome && _same(t.category, oldName)) {
        t.category = newName;
        await t.save();
        changed++;
      }
    }

    final rules = _box<RecurringRule>(AppConstants.recurringBox);
    for (final r in rules?.values.toList() ?? const <RecurringRule>[]) {
      if (r.isIncome == isIncome && _same(r.category, oldName)) {
        r.category = newName;
        await r.save();
        changed++;
      }
    }

    if (!isIncome) {
      final budgets = _box<Budget>(AppConstants.budgetsBox);
      for (final b in budgets?.values.toList() ?? const <Budget>[]) {
        if (_same(b.category, oldName)) {
          b.category = newName;
          await b.save();
          changed++;
        }
      }
    }
    return changed;
  }

  /// Renames an account/wallet on every record, including the receiving
  /// side of transfers. Returns how many records changed.
  static Future<int> renameAccount(String oldName, String newName) async {
    if (oldName == newName) return 0;
    var changed = 0;

    final transactions = _box<Transaction>(AppConstants.transactionsBox);
    for (final t in transactions?.values.toList() ?? const <Transaction>[]) {
      var touched = false;
      if (_same(t.account, oldName)) {
        t.account = newName;
        touched = true;
      }
      if (_same(t.toAccount, oldName)) {
        t.toAccount = newName;
        touched = true;
      }
      if (touched) {
        await t.save();
        changed++;
      }
    }

    final personTx =
        _box<PersonTransaction>(AppConstants.personTransactionsBox);
    for (final t
        in personTx?.values.toList() ?? const <PersonTransaction>[]) {
      if (_same(t.account, oldName)) {
        t.account = newName;
        await t.save();
        changed++;
      }
    }

    final rules = _box<RecurringRule>(AppConstants.recurringBox);
    for (final r in rules?.values.toList() ?? const <RecurringRule>[]) {
      if (_same(r.account, oldName)) {
        r.account = newName;
        await r.save();
        changed++;
      }
    }

    final budgets = _box<Budget>(AppConstants.budgetsBox);
    for (final b in budgets?.values.toList() ?? const <Budget>[]) {
      if (_same(b.account, oldName)) {
        b.account = newName;
        await b.save();
        changed++;
      }
    }
    return changed;
  }
}
