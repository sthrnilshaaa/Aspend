import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/goal.dart';
import '../repositories/goal_repository.dart';
import '../utils/goal_calculator.dart';

/// Holds goals and their checklists and exposes each goal's progress.
class GoalViewModel with ChangeNotifier {
  final GoalRepository _repository;
  List<Goal> _goals = [];
  Map<String, List<GoalItem>> _itemsByGoal = {};
  StreamSubscription? _goalSub, _itemSub;
  bool _reloadQueued = false;

  GoalViewModel(this._repository) {
    _read();
    // Also fire for writes made outside this class (backup restore).
    _goalSub = _repository.watchGoals().listen((_) => _scheduleReload());
    _itemSub = _repository.watchItems().listen((_) => _scheduleReload());
  }

  /// Pinned goals first, then the nearest deadline, then newest.
  List<Goal> get goals => List.unmodifiable(_goals);
  List<Goal> get pinnedGoals => _goals.where((g) => g.pinned).toList();
  bool get hasGoals => _goals.isNotEmpty;

  Goal? goalById(String id) {
    for (final g in _goals) {
      if (g.id == id) return g;
    }
    return null;
  }

  List<GoalItem> itemsFor(Goal goal) =>
      List.unmodifiable(_itemsByGoal[goal.id] ?? const []);

  GoalProgress progressFor(Goal goal) => GoalProgress(goal, itemsFor(goal));

  Future<void> addGoal(Goal goal) async {
    await _repository.addGoal(goal);
    _reload();
  }

  Future<void> updateGoal(
    Goal goal, {
    required String title,
    required String note,
    required double targetAmount,
    required DateTime? deadline,
  }) async {
    goal
      ..title = title
      ..note = note
      ..targetAmount = targetAmount
      ..deadline = deadline;
    await _repository.saveGoal(goal);
    _reload();
  }

  Future<void> togglePinned(Goal goal) async {
    goal.pinned = !goal.pinned;
    await _repository.saveGoal(goal);
    _reload();
  }

  /// Sets the money put aside for [goal]. Never goes below zero.
  Future<void> setSavedAmount(Goal goal, double amount) async {
    goal.savedAmount = amount < 0 ? 0 : amount;
    await _repository.saveGoal(goal);
    _reload();
  }

  Future<void> deleteGoal(Goal goal) async {
    await _repository.deleteGoal(goal);
    _reload();
  }

  Future<void> addItem(GoalItem item) async {
    await _repository.addItem(item);
    _reload();
  }

  Future<void> updateItem(
    GoalItem item, {
    required String title,
    required double price,
    required String? link,
  }) async {
    item
      ..title = title
      ..price = price
      ..link = link;
    await _repository.saveItem(item);
    _reload();
  }

  Future<void> toggleItem(GoalItem item) async {
    item.done = !item.done;
    await _repository.saveItem(item);
    _reload();
  }

  Future<void> deleteItem(GoalItem item) async {
    await _repository.deleteItem(item);
    _reload();
  }

  Future<void> deleteAllData() async {
    await _repository.clearAll();
    _reload();
  }

  void _read() {
    final goals = _repository.getAllGoals();
    goals.sort((a, b) {
      if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
      final ad = a.deadline, bd = b.deadline;
      if (ad != null && bd != null && ad != bd) return ad.compareTo(bd);
      if ((ad == null) != (bd == null)) return ad == null ? 1 : -1;
      return b.createdAt.compareTo(a.createdAt);
    });
    final byGoal = <String, List<GoalItem>>{};
    for (final item in _repository.getAllItems()) {
      byGoal.putIfAbsent(item.goalId, () => []).add(item);
    }
    _goals = goals;
    _itemsByGoal = byGoal;
  }

  void _reload() {
    _read();
    notifyListeners();
  }

  /// A restore writes many records in a burst; collapse the resulting box
  /// events into a single reload.
  void _scheduleReload() {
    if (_reloadQueued) return;
    _reloadQueued = true;
    scheduleMicrotask(() {
      _reloadQueued = false;
      _reload();
    });
  }

  @override
  void dispose() {
    _goalSub?.cancel();
    _itemSub?.cancel();
    super.dispose();
  }
}
