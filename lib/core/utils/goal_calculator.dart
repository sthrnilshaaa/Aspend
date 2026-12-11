import '../models/goal.dart';

/// How a goal's checklist can be ordered.
enum GoalItemSort { added, titleAZ, cheapest, mostExpensive, pendingFirst }

/// Where a goal stands, derived from the goal and its checklist.
class GoalProgress {
  final Goal goal;
  final List<GoalItem> items;

  const GoalProgress(this.goal, this.items);

  double get itemsTotal => items.fold(0.0, (s, i) => s + i.price);

  /// Value of the checklist items already bought.
  double get boughtTotal =>
      items.where((i) => i.done).fold(0.0, (s, i) => s + i.price);

  int get doneCount => items.where((i) => i.done).length;

  /// The explicit target when one is set, otherwise what the checklist
  /// adds up to.
  double get target => goal.targetAmount > 0 ? goal.targetAmount : itemsTotal;

  /// Money that already counts toward the goal: what has been set aside
  /// plus what has already been spent on checklist items.
  double get funded => goal.savedAmount + boughtTotal;

  double get remaining => (target - funded).clamp(0.0, double.infinity);

  /// 0..1. A goal with no amounts at all (a plain to-do list) falls back
  /// to the share of items ticked off.
  double get ratio {
    if (target > 0) return (funded / target).clamp(0.0, 1.0);
    if (items.isEmpty) return 0;
    return doneCount / items.length;
  }

  bool get isReached =>
      target > 0 ? funded >= target : items.isNotEmpty && doneCount == items.length;

  /// Whole days until the deadline; negative once it has passed. Null when
  /// the goal has no deadline.
  int? daysLeft(DateTime now) {
    final deadline = goal.deadline;
    if (deadline == null) return null;
    final today = DateTime(now.year, now.month, now.day);
    final end = DateTime(deadline.year, deadline.month, deadline.day);
    return end.difference(today).inDays;
  }

  bool isOverdue(DateTime now) =>
      !isReached && (daysLeft(now) ?? 0) < 0;

  /// What needs to be set aside each month to arrive on time, or null when
  /// there is no deadline, nothing left, or the deadline has passed.
  double? neededPerMonth(DateTime now) {
    final days = daysLeft(now);
    if (days == null || days < 0 || remaining <= 0) return null;
    final months = (days / 30.44).ceil().clamp(1, 1200);
    return remaining / months;
  }
}

class GoalCalculator {
  GoalCalculator._();

  static List<GoalItem> sorted(List<GoalItem> items, GoalItemSort sort) {
    final list = List<GoalItem>.of(items);
    int byAdded(GoalItem a, GoalItem b) => a.createdAt.compareTo(b.createdAt);
    switch (sort) {
      case GoalItemSort.added:
        list.sort(byAdded);
      case GoalItemSort.titleAZ:
        list.sort(
            (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      case GoalItemSort.cheapest:
        list.sort((a, b) => a.price.compareTo(b.price));
      case GoalItemSort.mostExpensive:
        list.sort((a, b) => b.price.compareTo(a.price));
      case GoalItemSort.pendingFirst:
        list.sort((a, b) {
          if (a.done != b.done) return a.done ? 1 : -1;
          return byAdded(a, b);
        });
    }
    return list;
  }

  /// Returns [text] as a web address only when it is a well-formed http or
  /// https link. Anything else — a shop name, or a link using another
  /// scheme such as `intent:`, `file:` or `javascript:` — yields null, so
  /// a checklist entry (possibly from a restored backup) can never make
  /// the app launch something other than a web page.
  static Uri? webLink(String? text) {
    if (text == null) return null;
    final trimmed = text.trim();
    if (trimmed.isEmpty || trimmed.contains(RegExp(r'\s'))) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasAuthority || uri.host.isEmpty) return null;
    if (uri.scheme != 'http' && uri.scheme != 'https') return null;
    return uri;
  }
}
