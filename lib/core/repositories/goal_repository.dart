import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/goal.dart';
import 'package:hive/hive.dart';

class GoalRepository {
  Box<Goal> get _goals => Hive.box<Goal>(AppConstants.goalsBox);
  Box<GoalItem> get _items => Hive.box<GoalItem>(AppConstants.goalItemsBox);

  List<Goal> getAllGoals() => _goals.values.toList();
  List<GoalItem> getAllItems() => _items.values.toList();

  Future<void> addGoal(Goal goal) async {
    await _goals.add(goal);
  }

  Future<void> saveGoal(Goal goal) async {
    await goal.save();
  }

  /// Removes the goal together with its checklist, so no item is left
  /// pointing at a goal that no longer exists.
  Future<void> deleteGoal(Goal goal) async {
    final orphaned = _items.values
        .where((i) => i.goalId == goal.id)
        .map((i) => i.key)
        .toList();
    await _items.deleteAll(orphaned);
    await goal.delete();
  }

  Future<void> addItem(GoalItem item) async {
    await _items.add(item);
  }

  Future<void> saveItem(GoalItem item) async {
    await item.save();
  }

  Future<void> deleteItem(GoalItem item) async {
    await item.delete();
  }

  Future<void> clearAll() async {
    await _items.clear();
    await _goals.clear();
  }

  Stream<BoxEvent> watchGoals() => _goals.watch();
  Stream<BoxEvent> watchItems() => _items.watch();
}
