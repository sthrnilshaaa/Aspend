import 'package:aspends_tracker/core/models/goal.dart';
import 'package:aspends_tracker/core/utils/goal_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

GoalItem _item(String title, double price,
        {bool done = false, int minute = 0}) =>
    GoalItem(
      goalId: 'g',
      title: title,
      price: price,
      done: done,
      createdAt: DateTime(2026, 1, 1, 0, minute),
    );

void main() {
  final now = DateTime(2026, 9, 16, 14);

  group('GoalProgress', () {
    test('an explicit target is funded by savings plus bought items', () {
      final goal = Goal(title: 'Trip', targetAmount: 1000, savedAmount: 300);
      final p = GoalProgress(goal, [
        _item('Flights', 200, done: true),
        _item('Hotel', 400),
      ]);
      expect(p.target, 1000);
      expect(p.boughtTotal, 200);
      expect(p.funded, 500);
      expect(p.remaining, 500);
      expect(p.ratio, 0.5);
      expect(p.isReached, isFalse);
    });

    test('without a target the checklist total is the target', () {
      final goal = Goal(title: 'Gifts');
      final p = GoalProgress(goal, [
        _item('A', 100, done: true),
        _item('B', 300),
      ]);
      expect(p.target, 400);
      expect(p.ratio, 0.25);
    });

    test('a list with no prices tracks ticked items instead', () {
      final goal = Goal(title: 'To do');
      final p = GoalProgress(goal, [
        _item('A', 0, done: true),
        _item('B', 0),
      ]);
      expect(p.target, 0);
      expect(p.ratio, 0.5);
      expect(p.isReached, isFalse);
      expect(
          GoalProgress(goal, [_item('A', 0, done: true)]).isReached, isTrue);
    });

    test('an empty goal is neither reached nor dividing by zero', () {
      final p = GoalProgress(Goal(title: 'Empty'), const []);
      expect(p.ratio, 0);
      expect(p.isReached, isFalse);
      expect(p.remaining, 0);
    });

    test('over-funding clamps and counts as reached', () {
      final p = GoalProgress(
          Goal(title: 'Phone', targetAmount: 100, savedAmount: 250), const []);
      expect(p.ratio, 1.0);
      expect(p.remaining, 0);
      expect(p.isReached, isTrue);
    });

    test('deadline maths', () {
      final goal = Goal(
          title: 'Trip',
          targetAmount: 900,
          deadline: DateTime(2026, 12, 16, 23, 59));
      final p = GoalProgress(goal, const []);
      expect(p.daysLeft(now), 91);
      expect(p.isOverdue(now), isFalse);
      expect(p.neededPerMonth(now), 300); // 91 days -> 3 months
    });

    test('a passed deadline is overdue and asks for no monthly amount', () {
      final goal = Goal(
          title: 'Late', targetAmount: 900, deadline: DateTime(2026, 9, 1));
      final p = GoalProgress(goal, const []);
      expect(p.daysLeft(now), -15);
      expect(p.isOverdue(now), isTrue);
      expect(p.neededPerMonth(now), isNull);
    });

    test('a reached goal is never overdue', () {
      final goal = Goal(
          title: 'Done',
          targetAmount: 100,
          savedAmount: 100,
          deadline: DateTime(2026, 9, 1));
      expect(GoalProgress(goal, const []).isOverdue(now), isFalse);
    });

    test('a goal due today still needs the full amount this month', () {
      final goal = Goal(
          title: 'Today', targetAmount: 500, deadline: DateTime(2026, 9, 16));
      final p = GoalProgress(goal, const []);
      expect(p.daysLeft(now), 0);
      expect(p.neededPerMonth(now), 500);
    });
  });

  test('sorting', () {
    final items = [
      _item('Banana', 30, minute: 0),
      _item('apple', 10, done: true, minute: 1),
      _item('Cherry', 20, minute: 2),
    ];
    List<String> order(GoalItemSort s) =>
        GoalCalculator.sorted(items, s).map((i) => i.title).toList();

    expect(order(GoalItemSort.added), ['Banana', 'apple', 'Cherry']);
    expect(order(GoalItemSort.titleAZ), ['apple', 'Banana', 'Cherry']);
    expect(order(GoalItemSort.cheapest), ['apple', 'Cherry', 'Banana']);
    expect(order(GoalItemSort.mostExpensive), ['Banana', 'Cherry', 'apple']);
    expect(order(GoalItemSort.pendingFirst), ['Banana', 'Cherry', 'apple']);
    expect(items.first.title, 'Banana', reason: 'input is not mutated');
  });

  group('webLink', () {
    test('accepts well-formed http and https links', () {
      expect(GoalCalculator.webLink('https://example.com/a?b=1')?.host,
          'example.com');
      expect(GoalCalculator.webLink('  http://shop.test  ')?.scheme, 'http');
    });

    test('refuses everything that is not a web page', () {
      for (final bad in [
        null,
        '',
        'Croma, MG Road',
        'example.com',
        'javascript:alert(1)',
        'file:///data/data/app/secret',
        'intent://scan/#Intent;scheme=zxing;end',
        'content://sms/inbox',
        'tel:+911234567890',
        'https://',
        'https://example.com/a b',
        'ftp://example.com/file',
      ]) {
        expect(GoalCalculator.webLink(bad), isNull, reason: '$bad');
      }
    });
  });

  test('Goal and GoalItem json round trip and reject bad values', () {
    final goal = Goal(
        title: 'Trip',
        note: 'n',
        targetAmount: 10,
        savedAmount: 2,
        deadline: DateTime(2027, 1, 1),
        pinned: true);
    final g2 = Goal.fromJson(goal.toJson());
    expect([g2.id, g2.title, g2.note, g2.targetAmount, g2.savedAmount],
        [goal.id, 'Trip', 'n', 10, 2]);
    expect(g2.deadline, DateTime(2027, 1, 1));
    expect(g2.pinned, isTrue);

    final item = GoalItem(
        goalId: goal.id, title: 'X', price: 5, link: 'l', done: true);
    final i2 = GoalItem.fromJson(item.toJson());
    expect([i2.id, i2.goalId, i2.title, i2.price, i2.link, i2.done],
        [item.id, goal.id, 'X', 5, 'l', true]);

    expect(() => Goal.fromJson({'title': 5}), throwsFormatException);
    expect(() => Goal.fromJson({'title': 'x', 'targetAmount': -1}),
        throwsFormatException);
    expect(() => Goal.fromJson({'title': 'x', 'deadline': 'soon'}),
        throwsFormatException);
    expect(() => GoalItem.fromJson({'title': 'x'}), throwsFormatException);
    expect(
        () => GoalItem.fromJson({'goalId': 'g', 'title': 'x', 'done': 'yes'}),
        throwsFormatException);
  });
}
