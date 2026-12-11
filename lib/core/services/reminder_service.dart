import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// A reminder to show on the day a recurring transaction falls due.
class BillReminder {
  final DateTime dueDate;
  final String title;
  final String body;

  const BillReminder(
      {required this.dueDate, required this.title, required this.body});
}

/// Schedules the app's local notifications: the daily "log your spending"
/// nudge and a reminder on the day each recurring transaction is due.
///
/// Everything is scheduled on the device by the OS alarm service. Nothing
/// is sent anywhere and no network access is involved.
///
/// Every public method is safe to call when notifications are unavailable
/// or not permitted — a reminder that can't be scheduled must never get in
/// the way of using the app.
class ReminderService {
  ReminderService._();
  static final ReminderService instance = ReminderService._();

  static const String _channelId = 'reminders';
  static const String _androidIcon = 'ic_notification';

  /// Notification id of the daily reminder.
  static const int _dailyId = 1000;

  /// Bill reminders use ids from here up to [_billIdBase] + [maxBillReminders].
  static const int _billIdBase = 2000;
  static const int maxBillReminders = 50;

  /// Hour of day a bill reminder is shown on its due date.
  static const int billReminderHour = 9;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _ready = false;
  String _channelName = 'Reminders';

  /// Must run once before anything is scheduled. [channelName] is the
  /// label shown for these notifications in Android's settings.
  Future<void> init({required String channelName}) async {
    _channelName = channelName;
    if (_ready) return;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings(_androidIcon),
        ),
      );
      _ready = true;
    } catch (e) {
      debugPrint('ReminderService.init failed: $e');
    }
  }

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Asks for permission to post notifications (Android 13+). Returns
  /// whether notifications can be shown.
  Future<bool> requestPermission() async {
    if (!_ready) return false;
    try {
      final android = _android;
      if (android == null) return false;
      final granted = await android.requestNotificationsPermission();
      return granted ?? await android.areNotificationsEnabled() ?? false;
    } catch (e) {
      debugPrint('ReminderService.requestPermission failed: $e');
      return false;
    }
  }

  NotificationDetails get _details => NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      );

  /// The device clock's instant for [local], expressed for the scheduler.
  /// Passing the instant in UTC avoids needing the device's time-zone name
  /// (and the plugin that looks it up) for one-off and time-of-day alarms.
  static tz.TZDateTime _instant(DateTime local) =>
      tz.TZDateTime.from(local, tz.UTC);

  /// Turns the daily reminder on at [minutesAfterMidnight] local time, or
  /// off. Called again on every app start, which also re-anchors it after a
  /// daylight-saving change.
  Future<void> syncDailyReminder({
    required bool enabled,
    required int minutesAfterMidnight,
    required String title,
    required String body,
  }) async {
    if (!_ready) return;
    try {
      await _plugin.cancel(id: _dailyId);
      if (!enabled) return;
      final now = DateTime.now();
      var first = DateTime(now.year, now.month, now.day,
          minutesAfterMidnight ~/ 60, minutesAfterMidnight % 60);
      if (!first.isAfter(now)) first = first.add(const Duration(days: 1));
      await _plugin.zonedSchedule(
        id: _dailyId,
        title: title,
        body: body,
        scheduledDate: _instant(first),
        notificationDetails: _details,
        // Inexact: no special alarm permission, and a nudge arriving a few
        // minutes late is fine.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (e) {
      debugPrint('ReminderService.syncDailyReminder failed: $e');
    }
  }

  /// Replaces every scheduled bill reminder with [reminders]. Ones whose
  /// time has already passed are left out — the app's own "due" list covers
  /// those as soon as it is opened.
  Future<void> syncBillReminders(List<BillReminder> reminders) async {
    if (!_ready) return;
    try {
      for (var i = 0; i < maxBillReminders; i++) {
        await _plugin.cancel(id: _billIdBase + i);
      }
      final now = DateTime.now();
      var slot = 0;
      for (final reminder in reminders) {
        if (slot >= maxBillReminders) break;
        final d = reminder.dueDate;
        final at = DateTime(d.year, d.month, d.day, billReminderHour);
        if (!at.isAfter(now)) continue;
        await _plugin.zonedSchedule(
          id: _billIdBase + slot,
          title: reminder.title,
          body: reminder.body,
          scheduledDate: _instant(at),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
        slot++;
      }
    } catch (e) {
      debugPrint('ReminderService.syncBillReminders failed: $e');
    }
  }
}
