import 'dart:math';

/// Generates stable, collision-resistant ids for records that need to be
/// referenced from elsewhere (a checklist item pointing at its goal) or
/// recognised again after a backup/restore round trip. Hive's own integer
/// keys are reassigned on restore, so they can't be used for either.
class IdGenerator {
  IdGenerator._();

  static final Random _random = Random.secure();

  /// Time-ordered prefix plus 64 bits of secure randomness, base-36 encoded.
  static String newId() {
    final time = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final high = _random.nextInt(1 << 32).toRadixString(36);
    final low = _random.nextInt(1 << 32).toRadixString(36);
    return '$time-$high$low';
  }
}
