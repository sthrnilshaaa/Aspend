import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/budget.dart';
import '../repositories/budget_repository.dart';

/// Holds the user's category budgets. Progress against each budget is not
/// kept here — it is derived from the transaction list by
/// `BudgetCalculator`, so this view model only owns what the user typed.
class BudgetViewModel with ChangeNotifier {
  final BudgetRepository _repository;
  List<Budget> _budgets = [];
  StreamSubscription? _sub;

  BudgetViewModel(this._repository) {
    _budgets = _sorted(_repository.getAllBudgets());
    // Also fires for writes made outside this class (backup restore).
    _sub = _repository.watchBudgets().listen((_) => _reload());
  }

  List<Budget> get budgets => List.unmodifiable(_budgets);
  bool get hasBudgets => _budgets.isNotEmpty;

  /// True when another budget already covers the same category, account and
  /// period — two of those would just show the same number twice.
  bool isDuplicate({
    required String category,
    required String? account,
    required BudgetPeriod period,
    Budget? ignoring,
  }) {
    final wanted = category.trim().toLowerCase();
    return _budgets.any((b) =>
        !identical(b, ignoring) &&
        b.id != ignoring?.id &&
        b.category.trim().toLowerCase() == wanted &&
        b.account == account &&
        b.period == period);
  }

  Future<void> addBudget(Budget budget) async {
    await _repository.addBudget(budget);
    _reload();
  }

  Future<void> updateBudget(
    Budget budget, {
    required String category,
    required double amount,
    required BudgetPeriod period,
    required String? account,
  }) async {
    budget
      ..category = category
      ..amount = amount
      ..periodName = period.name
      ..account = account;
    await _repository.saveBudget(budget);
    _reload();
  }

  Future<void> deleteBudget(Budget budget) async {
    await _repository.deleteBudget(budget);
    _reload();
  }

  Future<void> deleteAllData() async {
    await _repository.clearAll();
    _reload();
  }

  void _reload() {
    _budgets = _sorted(_repository.getAllBudgets());
    notifyListeners();
  }

  static List<Budget> _sorted(List<Budget> budgets) => budgets
    ..sort((a, b) =>
        a.category.toLowerCase().compareTo(b.category.toLowerCase()));

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
