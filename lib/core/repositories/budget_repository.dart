import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/budget.dart';
import 'package:hive/hive.dart';

class BudgetRepository {
  Box<Budget> get _box => Hive.box<Budget>(AppConstants.budgetsBox);

  List<Budget> getAllBudgets() => _box.values.toList();

  Future<void> addBudget(Budget budget) async {
    await _box.add(budget);
  }

  /// Persists changes made to a budget already in the box.
  Future<void> saveBudget(Budget budget) async {
    await budget.save();
  }

  Future<void> deleteBudget(Budget budget) async {
    await budget.delete();
  }

  Future<void> clearAll() async {
    await _box.clear();
  }

  Stream<BoxEvent> watchBudgets() => _box.watch();
}
