import '../models/recurring_rule.dart';

/// Pure date maths for recurring rules.
class RecurrenceCalculator {
  RecurrenceCalculator._();

  /// Most occurrences caught up in one pass. An app left unopened for a
  /// long time (or a rule restored with a very old date) must not flood the
  /// ledger with hundreds of entries in one go; the remainder is picked up
  /// on the next pass.
  static const int maxCatchUp = 60;

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static int _daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  /// The occurrence after [date]. Monthly and yearly steps aim for
  /// [anchorDay] and fall back to the last day of a shorter month, so a
  /// rule on the 31st runs 31 Jan → 28 Feb → 31 Mar rather than drifting.
  static DateTime next(
      DateTime date, RecurrenceFrequency frequency, int anchorDay) {
    final d = dateOnly(date);
    switch (frequency) {
      case RecurrenceFrequency.daily:
        return DateTime(d.year, d.month, d.day + 1);
      case RecurrenceFrequency.weekly:
        return DateTime(d.year, d.month, d.day + 7);
      case RecurrenceFrequency.monthly:
        return _clamped(d.year, d.month + 1, anchorDay);
      case RecurrenceFrequency.yearly:
        return _clamped(d.year + 1, d.month, anchorDay);
    }
  }

  static DateTime _clamped(int year, int month, int anchorDay) {
    // Normalise a month of 13 into January of the following year.
    final first = DateTime(year, month, 1);
    final last = _daysInMonth(first.year, first.month);
    final day = anchorDay.clamp(1, last);
    return DateTime(first.year, first.month, day);
  }

  /// Occurrences of [rule] that have arrived by [now], oldest first, up to
  /// [maxCatchUp]. Empty for a paused rule or one past its end date.
  static List<DateTime> dueDates(RecurringRule rule, DateTime now) {
    if (!rule.active) return const [];
    final today = dateOnly(now);
    final end = rule.endDate == null ? null : dateOnly(rule.endDate!);
    final due = <DateTime>[];
    var cursor = dateOnly(rule.nextDue);
    while (!cursor.isAfter(today) &&
        (end == null || !cursor.isAfter(end)) &&
        due.length < maxCatchUp) {
      due.add(cursor);
      cursor = next(cursor, rule.frequency, rule.anchorDay);
    }
    return due;
  }

  /// True once [rule] has no occurrence left on or before its end date.
  static bool isFinished(RecurringRule rule) {
    final end = rule.endDate;
    return end != null && dateOnly(rule.nextDue).isAfter(dateOnly(end));
  }

  /// The ledger reference marking the transaction created for one
  /// occurrence. Looking for it before posting makes posting idempotent:
  /// an occurrence interrupted half-way can be retried without doubling up.
  static String referenceFor(RecurringRule rule, DateTime occurrence) {
    final d = dateOnly(occurrence);
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return 'recurring:${rule.id}:${d.year}-$mm-$dd';
  }
}
