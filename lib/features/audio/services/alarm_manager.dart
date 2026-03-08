import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:flutter/foundation.dart';

class SpiritualAlarmService {
  static final SpiritualAlarmService _instance =
      SpiritualAlarmService._internal();
  factory SpiritualAlarmService() => _instance;
  SpiritualAlarmService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
    const InitializationSettings initSettings =
        InitializationSettings(android: androidInit, iOS: iosInit);

    await _notificationsPlugin.initialize(initSettings);

    // Request permissions for Android 13+
    _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestExactAlarmsPermission();
  }

  Future<void> scheduleSpiritualAlarm({
    required int id,
    required String title,
    required String trackName,
    required DateTime scheduledTime,
    required String audioPath,
    bool repeatDaily = false,
  }) async {
    try {
      final now = DateTime.now();
      var scheduleDate = DateTime(now.year, now.month, now.day,
          scheduledTime.hour, scheduledTime.minute);

      // If time has passed for today, schedule for tomorrow
      if (scheduleDate.isBefore(now)) {
        scheduleDate = scheduleDate.add(const Duration(days: 1));
      }

      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        'Time for your spiritual practice: $trackName',
        tz.TZDateTime.from(scheduleDate, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'spiritual_alarms',
            'Spiritual Alarms',
            channelDescription: 'Alarms for daily spiritual practice',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
            sound: const RawResourceAndroidNotificationSound('temple_bell'),
            fullScreenIntent: true,
          ),
          iOS: const DarwinNotificationDetails(
            presentSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: repeatDaily ? DateTimeComponents.time : null,
      );
    } catch (e) {
      debugPrint('Error scheduling alarm: $e');
    }
  }

  Future<void> cancelAlarm(int id) async {
    await _notificationsPlugin.cancel(id);
  }
}
