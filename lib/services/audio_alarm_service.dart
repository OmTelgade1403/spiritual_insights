import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioAlarm {
  final String id;
  final String audioTitle;
  final int hour;
  final int minute;
  final bool isEnabled;
  final List<int> repeatDays; // 0=Monday, 1=Tuesday, etc., Empty=daily

  AudioAlarm({
    required this.id,
    required this.audioTitle,
    required this.hour,
    required this.minute,
    this.isEnabled = true,
    this.repeatDays = const [],
  });

  String getTimeString() {
    final time =
        '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
    return time;
  }

  String getRepeatString() {
    if (repeatDays.isEmpty) return 'Daily';
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return repeatDays.map((i) => days[i]).join(', ');
  }
}

class AudioAlarmState extends StateNotifier<List<AudioAlarm>> {
  AudioAlarmState() : super([]);

  Future<void> addAlarm(AudioAlarm alarm) async {
    state = [...state, alarm];
    // TODO: Save to local storage or Firebase
  }

  Future<void> removeAlarm(String id) async {
    state = state.where((alarm) => alarm.id != id).toList();
    // TODO: Delete from storage
  }

  Future<void> updateAlarm(String id, AudioAlarm updatedAlarm) async {
    state = state.map((alarm) {
      if (alarm.id == id) {
        return updatedAlarm;
      }
      return alarm;
    }).toList();
    // TODO: Update in storage
  }

  Future<void> toggleAlarm(String id) async {
    state = state.map((alarm) {
      if (alarm.id == id) {
        return AudioAlarm(
          id: alarm.id,
          audioTitle: alarm.audioTitle,
          hour: alarm.hour,
          minute: alarm.minute,
          isEnabled: !alarm.isEnabled,
          repeatDays: alarm.repeatDays,
        );
      }
      return alarm;
    }).toList();
  }

  AudioAlarm? getAlarm(String id) {
    try {
      return state.firstWhere((alarm) => alarm.id == id);
    } catch (e) {
      return null;
    }
  }

  List<AudioAlarm> getAlarmsForAudio(String audioTitle) {
    return state.where((alarm) => alarm.audioTitle == audioTitle).toList();
  }
}

// Audio Alarms Provider
final audioAlarmsProvider =
    StateNotifierProvider<AudioAlarmState, List<AudioAlarm>>((ref) {
  return AudioAlarmState();
});
