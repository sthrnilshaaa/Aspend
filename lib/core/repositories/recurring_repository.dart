import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/recurring_rule.dart';
import 'package:hive/hive.dart';

class RecurringRepository {
  Box<RecurringRule> get _box =>
      Hive.box<RecurringRule>(AppConstants.recurringBox);

  List<RecurringRule> getAllRules() => _box.values.toList();

  Future<void> addRule(RecurringRule rule) async {
    await _box.add(rule);
  }

  Future<void> saveRule(RecurringRule rule) async {
    await rule.save();
  }

  Future<void> deleteRule(RecurringRule rule) async {
    await rule.delete();
  }

  Future<void> clearAll() async {
    await _box.clear();
  }

  Stream<BoxEvent> watchRules() => _box.watch();
}
