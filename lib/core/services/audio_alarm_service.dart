import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

final audioAlarmServiceProvider = Provider((ref) => AudioAlarmService());

class AudioAlarmService {
  late final FlutterLocalNotificationsPlugin _notificationsPlugin;

  AudioAlarmService() {
    _initializeNotifications();
  }

  void _initializeNotifications() {
    _notificationsPlugin = FlutterLocalNotificationsPlugin();

    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    _notificationsPlugin.initialize(initializationSettings);
  }

  /// Set a one-time audio alarm
  Future<void> setAudioAlarm({
    required int alarmId,
    required String trackTitle,
    required DateTime dateTime,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'audio_alarm_channel',
      'Audio Alarms',
      importance: Importance.max,
      priority: Priority.high,
      sound: RawResourceAndroidNotificationSound('notification_sound'),
      actions: [
        AndroidNotificationAction('dismiss', 'Dismiss'),
        AndroidNotificationAction('play', 'Play'),
      ],
    );

    const iosDetails = DarwinNotificationDetails(
      sound: 'notification_sound.aiff',
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    try {
      await _notificationsPlugin.zonedSchedule(
        alarmId,
        '🎵 $trackTitle',
        'Your daily spiritual audio is ready',
        tz.TZDateTime.from(dateTime, tz.local),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error setting audio alarm: $e');
    }
  }

  /// Set a recurring daily alarm
  Future<void> setDailyAudioAlarm({
    required int alarmId,
    required String trackTitle,
    required String time, // HH:mm format
    required List<String> repeatDays, // ['MON', 'TUE', ...]
  }) async {
    final parts = time.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    // Create a notification for each day
    for (int dayIndex = 0; dayIndex < repeatDays.length; dayIndex++) {
      final dayOfWeek = _getDayOfWeek(repeatDays[dayIndex]);

      const androidDetails = AndroidNotificationDetails(
        'audio_alarm_channel_daily',
        'Daily Audio Alarms',
        importance: Importance.max,
        priority: Priority.high,
        sound: RawResourceAndroidNotificationSound('notification_sound'),
      );

      const iosDetails = DarwinNotificationDetails(
        sound: 'notification_sound.aiff',
      );

      const details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      try {
        await _notificationsPlugin.zonedSchedule(
          alarmId + dayIndex,
          '🎵 $trackTitle',
          'Your daily spiritual audio is ready',
          _getNextOccurrenceOfDay(hour, minute, dayOfWeek),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
      } catch (e) {
        // Log error when logging framework is implemented
        // print('Error setting daily alarm for $dayOfWeek: $e');
      }
    }
  }

  /// Cancel an alarm
  Future<void> cancelAudioAlarm(int alarmId) async {
    try {
      await _notificationsPlugin.cancel(alarmId);
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error cancelling alarm: $e');
    }
  }

  /// Set a sleep timer
  Future<void> setSleepTimer({
    required Duration duration,
    required String trackTitle,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'sleep_timer_channel',
      'Sleep Timers',
      importance: Importance.low,
      priority: Priority.low,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    try {
      final scheduledTime = tz.TZDateTime.now(tz.local).add(duration);

      await _notificationsPlugin.zonedSchedule(
        9999, // Special ID for sleep timer
        'Sleep Timer Complete',
        'Your audio "$trackTitle" has finished playing',
        scheduledTime,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error setting sleep timer: $e');
    }
  }

  /// Cancel sleep timer
  Future<void> cancelSleepTimer() async {
    try {
      await _notificationsPlugin.cancel(9999);
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error cancelling sleep timer: $e');
    }
  }

  int _getDayOfWeek(String day) {
    switch (day.toUpperCase()) {
      case 'MON':
        return 1;
      case 'TUE':
        return 2;
      case 'WED':
        return 3;
      case 'THU':
        return 4;
      case 'FRI':
        return 5;
      case 'SAT':
        return 6;
      case 'SUN':
        return 7;
      default:
        return 1;
    }
  }

  tz.TZDateTime _getNextOccurrenceOfDay(int hour, int minute, int dayOfWeek) {
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      hour,
      minute,
    );
    while (scheduledDate.weekday != dayOfWeek) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    // If the time has already passed today, move to next week
    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      scheduledDate = scheduledDate.add(const Duration(days: 7));
    }
    return scheduledDate;
  }
}
