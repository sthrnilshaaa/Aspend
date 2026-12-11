import 'package:hive/hive.dart';

import '../utils/id_generator.dart';
import '../utils/json_reader.dart';

part 'goal.g.dart';

/// Something the user is saving or shopping for: a target, an optional
/// deadline, money set aside so far, and a checklist of things to buy
/// (see [GoalItem]).
@HiveType(typeId: 7)
class Goal extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String note;

  /// 0 means "no fixed target": the goal is then worth whatever its
  /// checklist adds up to.
  @HiveField(3)
  double targetAmount;

  /// Money the user has set aside for this goal. Purely a figure they
  /// maintain — it is not moved out of any account.
  @HiveField(4)
  double savedAmount;

  @HiveField(5)
  DateTime? deadline;

  /// Pinned goals are shown on the home screen.
  @HiveField(6)
  bool pinned;

  @HiveField(7)
  DateTime createdAt;

  Goal({
    String? id,
    required this.title,
    this.note = '',
    this.targetAmount = 0,
    this.savedAmount = 0,
    this.deadline,
    this.pinned = false,
    DateTime? createdAt,
  })  : id = id ?? IdGenerator.newId(),
        createdAt = createdAt ?? DateTime.now();

  /// A detached copy keeping the same [id], safe to store as a new record.
  Goal copy() => Goal(
        id: id,
        title: title,
        note: note,
        targetAmount: targetAmount,
        savedAmount: savedAmount,
        deadline: deadline,
        pinned: pinned,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'note': note,
        'targetAmount': targetAmount,
        'savedAmount': savedAmount,
        'deadline': deadline?.toIso8601String(),
        'pinned': pinned,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Goal.fromJson(Map<String, dynamic> json) => Goal(
        id: JsonReader.optionalString(json, 'id'),
        title: JsonReader.string(json, 'title'),
        note: JsonReader.string(json, 'note', fallback: ''),
        targetAmount: JsonReader.amount(json, 'targetAmount', fallback: 0),
        savedAmount: JsonReader.amount(json, 'savedAmount', fallback: 0),
        deadline: JsonReader.optionalDate(json, 'deadline'),
        pinned: JsonReader.boolean(json, 'pinned'),
        createdAt: JsonReader.optionalDate(json, 'createdAt'),
      );
}

/// One line of a goal's checklist: a thing to buy, what it costs, where to
/// get it, and whether it has been bought.
@HiveType(typeId: 8)
class GoalItem extends HiveObject {
  @HiveField(0)
  String id;

  /// The [Goal.id] this item belongs to.
  @HiveField(1)
  String goalId;

  @HiveField(2)
  String title;

  @HiveField(3)
  double price;

  /// A shop name or a web link — free text. Only an http(s) link is ever
  /// opened; see `GoalLinks`.
  @HiveField(4)
  String? link;

  @HiveField(5)
  bool done;

  @HiveField(6)
  DateTime createdAt;

  GoalItem({
    String? id,
    required this.goalId,
    required this.title,
    this.price = 0,
    this.link,
    this.done = false,
    DateTime? createdAt,
  })  : id = id ?? IdGenerator.newId(),
        createdAt = createdAt ?? DateTime.now();

  /// A detached copy keeping the same [id], safe to store as a new record.
  GoalItem copy() => GoalItem(
        id: id,
        goalId: goalId,
        title: title,
        price: price,
        link: link,
        done: done,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'goalId': goalId,
        'title': title,
        'price': price,
        'link': link,
        'done': done,
        'createdAt': createdAt.toIso8601String(),
      };

  factory GoalItem.fromJson(Map<String, dynamic> json) => GoalItem(
        id: JsonReader.optionalString(json, 'id'),
        goalId: JsonReader.string(json, 'goalId'),
        title: JsonReader.string(json, 'title'),
        price: JsonReader.amount(json, 'price', fallback: 0),
        link: JsonReader.optionalString(json, 'link'),
        done: JsonReader.boolean(json, 'done'),
        createdAt: JsonReader.optionalDate(json, 'createdAt'),
      );
}
