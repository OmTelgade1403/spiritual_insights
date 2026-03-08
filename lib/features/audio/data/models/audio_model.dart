import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_model.freezed.dart';
part 'audio_model.g.dart';

enum AudioCategory {
  stotra,
  bhajan,
  abhang,
  mantra,
  aarti;

  String get displayName {
    switch (this) {
      case AudioCategory.stotra:
        return 'Stotras & Chants';
      case AudioCategory.bhajan:
        return 'Bhajans';
      case AudioCategory.abhang:
        return 'Marathi Abhang';
      case AudioCategory.mantra:
        return 'Mantras';
      case AudioCategory.aarti:
        return 'Aarti';
    }
  }
}

@freezed
class AudioTrack with _$AudioTrack {
  const factory AudioTrack({
    required String trackId,
    required String title,
    required String category,
    required String language,
    required int duration, // in seconds
    required String audioUrl,
    String? thumbnail,
    String? description,
    String? artist,
  }) = _AudioTrack;

  factory AudioTrack.fromJson(Map<String, dynamic> json) =>
      _$AudioTrackFromJson(json);

  factory AudioTrack.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AudioTrack.fromJson({...data, 'trackId': doc.id});
  }
}

@freezed
class UserAudioStats with _$UserAudioStats {
  const factory UserAudioStats({
    required String userId,
    @Default([]) List<String> recentPlayed,
    @Default([]) List<String> mostPlayed,
    @Default([]) List<String> favorites,
    @Default({}) Map<String, int> playCount, // trackId -> count
  }) = _UserAudioStats;

  factory UserAudioStats.fromJson(Map<String, dynamic> json) =>
      _$UserAudioStatsFromJson(json);

  factory UserAudioStats.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserAudioStats.fromJson({...data, 'userId': doc.id});
  }
}

@freezed
class AudioAlarm with _$AudioAlarm {
  const factory AudioAlarm({
    required String alarmId,
    required String userId,
    required String trackId,
    required String time, // HH:mm format
    @Default(true) bool enabled,
    @Default(false) bool repeatDaily,
    @Default([]) List<String> repeatDays, // ['MON', 'TUE', etc.]
    String? label,
  }) = _AudioAlarm;

  factory AudioAlarm.fromJson(Map<String, dynamic> json) =>
      _$AudioAlarmFromJson(json);

  factory AudioAlarm.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AudioAlarm.fromJson({...data, 'alarmId': doc.id});
  }
}
