import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/recurring_rule.dart';
import '../models/transaction.dart';
import '../repositories/recurring_repository.dart';
import '../utils/recurrence_calculator.dart';
import 'transaction_view_model.dart';

/// One occurrence of a remind-only rule that is waiting for the user.
class DueOccurrence {
  final RecurringRule rule;
  final DateTime date;

  const DueOccurrence(this.rule, this.date);
}

/// Holds recurring rules and turns their due occurrences into ledger
/// transactions.
class RecurringViewModel with ChangeNotifier {
  final RecurringRepository _repository;
  List<RecurringRule> _rules = [];
  StreamSubscription? _sub;
  bool _processing = false;
  bool _reloadQueued = false;

  /// Hour of day given to a transaction created for an occurrence.
  static const int _postingHour = 9;

  RecurringViewModel(this._repository) {
    _rules = _sorted(_repository.getAllRules());
    // Also fires for writes made outside this class (backup restore).
    _sub = _repository.watchRules().listen((_) => _scheduleReload());
  }

  /// Soonest first; paused rules last.
  List<RecurringRule> get rules => List.unmodifiable(_rules);

  /// Occurrences of remind-only rules that have arrived, oldest first.
  List<DueOccurrence> pendingDue(DateTime now) => [
        for (final rule in _rules)
          if (!rule.autoPost)
            for (final date in RecurrenceCalculator.dueDates(rule, now))
              DueOccurrence(rule, date),
      ]..sort((a, b) => a.date.compareTo(b.date));

  /// Records every occurrence of the auto-post rules that has arrived by
  /// [now] and returns how many transactions were added. Safe to call
  /// often (app start, every resume): a second call while one is running
  /// does nothing, and an occurrence already in the ledger is not repeated.
  Future<int> processDue(TransactionViewModel ledger, {DateTime? now}) async {
    if (_processing) return 0;
    _processing = true;
    var posted = 0;
    try {
      final at = now ?? DateTime.now();
      for (final rule in List.of(_rules)) {
        if (!rule.autoPost) continue;
        for (final date in RecurrenceCalculator.dueDates(rule, at)) {
          if (await _post(rule, date, ledger)) posted++;
          await _advancePast(rule, date);
        }
      }
    } finally {
      _processing = false;
    }
    if (posted > 0) _reload();
    return posted;
  }

  /// Records the oldest waiting occurrence of a remind-only [rule].
  Future<void> recordNext(
      RecurringRule rule, TransactionViewModel ledger) async {
    final date = RecurrenceCalculator.dateOnly(rule.nextDue);
    await _post(rule, date, ledger);
    await _advancePast(rule, date);
    _reload();
  }

  /// Moves a remind-only [rule] on without recording anything.
  Future<void> skipNext(RecurringRule rule) async {
    await _advancePast(rule, RecurrenceCalculator.dateOnly(rule.nextDue));
    _reload();
  }

  /// Adds the transaction for one occurrence unless the ledger already has
  /// it. Returns whether a transaction was added.
  Future<bool> _post(RecurringRule rule, DateTime date,
      TransactionViewModel ledger) async {
    final reference = RecurrenceCalculator.referenceFor(rule, date);
    if (ledger.transactions.any((t) => t.reference == reference)) return false;
    await ledger.addTransaction(Transaction(
      amount: rule.amount,
      note: rule.note,
      category: rule.category,
      account: rule.account,
      date: DateTime(date.year, date.month, date.day, _postingHour),
      isIncome: rule.isIncome,
      reference: reference,
    ));
    return true;
  }

  /// Saved after each occurrence, so progress survives being interrupted.
  Future<void> _advancePast(RecurringRule rule, DateTime date) async {
    rule.nextDue =
        RecurrenceCalculator.next(date, rule.frequency, rule.anchorDay);
    if (RecurrenceCalculator.isFinished(rule)) rule.active = false;
    await _repository.saveRule(rule);
  }

  Future<void> addRule(RecurringRule rule) async {
    await _repository.addRule(rule);
    _reload();
  }

  /// Persists edits already applied to [rule] by the form.
  Future<void> saveRule(RecurringRule rule) async {
    await _repository.saveRule(rule);
    _reload();
  }

  Future<void> setActive(RecurringRule rule, bool active) async {
    rule.active = active;
    await _repository.saveRule(rule);
    _reload();
  }

  Future<void> deleteRule(RecurringRule rule) async {
    await _repository.deleteRule(rule);
    _reload();
  }

  Future<void> deleteAllData() async {
    await _repository.clearAll();
    _reload();
  }

  void _reload() {
    _rules = _sorted(_repository.getAllRules());
    notifyListeners();
  }

  void _scheduleReload() {
    if (_reloadQueued) return;
    _reloadQueued = true;
    scheduleMicrotask(() {
      _reloadQueued = false;
      _reload();
    });
  }

  static List<RecurringRule> _sorted(List<RecurringRule> rules) => rules
    ..sort((a, b) {
      if (a.active != b.active) return a.active ? -1 : 1;
      return a.nextDue.compareTo(b.nextDue);
    });

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
