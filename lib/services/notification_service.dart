import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(initSettings);
  }

  // Schedule the Elite daily reminders from the PDF protocol
  Future<void> scheduleEliteReminders() async {
    await _scheduleDaily(
      id: 1,
      title: '☀️ Morning Power Protocol',
      body: 'Sunlight exposure, electrolytes, identity review. Start elite.',
      hour: 6,
      minute: 0,
    );
    await _scheduleDaily(
      id: 2,
      title: '☕ Caffeine Cutoff in 30 min',
      body: 'Last chance for coffee. Switch to water or herbal tea after 2 PM.',
      hour: 13,
      minute: 30,
    );
    await _scheduleDaily(
      id: 3,
      title: '💊 Evening Supplements',
      body: 'Ashwagandha KSM-66 with dinner. Gut health protocol.',
      hour: 18,
      minute: 30,
    );
    await _scheduleDaily(
      id: 4,
      title: '🌙 Wind-Down Protocol Starts',
      body: 'Screens off or grayscale. Begin the EESP shutdown sequence.',
      hour: 20,
      minute: 30,
    );
    await _scheduleDaily(
      id: 5,
      title: '💤 Sleep Stack',
      body: 'Magnesium Glycinate 400mg, Apigenin 50mg, L-Theanine 200mg',
      hour: 21,
      minute: 0,
    );
  }

  Future<void> scheduleSundayReview() async {
    // Sunday at 6 PM — Weekly Executive Review
    final now = DateTime.now();
    var nextSunday = now.add(Duration(days: (7 - now.weekday) % 7));
    if (nextSunday.isBefore(now) || nextSunday == now) {
      nextSunday = nextSunday.add(const Duration(days: 7));
    }
    final scheduledDate = DateTime(
      nextSunday.year,
      nextSunday.month,
      nextSunday.day,
      18,
      0,
    );

    await _plugin.zonedSchedule(
      100,
      '📊 Weekly Executive Review',
      'Time for your 15-minute WER. Score each module and plan next week.',
      _convertToTZDateTime(scheduledDate),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'weekly_review',
          'Weekly Review',
          channelDescription: 'Sunday WER reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> _scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      _nextInstanceOfTime(hour, minute),
      NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_reminders',
          'Daily Reminders',
          channelDescription: 'Elite Pro daily protocol reminders',
          importance: Importance.high,
          priority: Priority.high,
          color: const Color(0xFF6C63FF),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  tz.TZDateTime _convertToTZDateTime(DateTime dateTime) {
    return tz.TZDateTime.from(dateTime, tz.local);
  }

  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }
}
