// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AudioTrackImpl _$$AudioTrackImplFromJson(Map<String, dynamic> json) =>
    _$AudioTrackImpl(
      trackId: json['trackId'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      language: json['language'] as String,
      duration: (json['duration'] as num).toInt(),
      audioUrl: json['audioUrl'] as String,
      thumbnail: json['thumbnail'] as String?,
      description: json['description'] as String?,
      artist: json['artist'] as String?,
    );

Map<String, dynamic> _$$AudioTrackImplToJson(_$AudioTrackImpl instance) =>
    <String, dynamic>{
      'trackId': instance.trackId,
      'title': instance.title,
      'category': instance.category,
      'language': instance.language,
      'duration': instance.duration,
      'audioUrl': instance.audioUrl,
      'thumbnail': instance.thumbnail,
      'description': instance.description,
      'artist': instance.artist,
    };

_$UserAudioStatsImpl _$$UserAudioStatsImplFromJson(Map<String, dynamic> json) =>
    _$UserAudioStatsImpl(
      userId: json['userId'] as String,
      recentPlayed: (json['recentPlayed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      mostPlayed: (json['mostPlayed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      favorites: (json['favorites'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      playCount: (json['playCount'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$$UserAudioStatsImplToJson(
        _$UserAudioStatsImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'recentPlayed': instance.recentPlayed,
      'mostPlayed': instance.mostPlayed,
      'favorites': instance.favorites,
      'playCount': instance.playCount,
    };

_$AudioAlarmImpl _$$AudioAlarmImplFromJson(Map<String, dynamic> json) =>
    _$AudioAlarmImpl(
      alarmId: json['alarmId'] as String,
      userId: json['userId'] as String,
      trackId: json['trackId'] as String,
      time: json['time'] as String,
      enabled: json['enabled'] as bool? ?? true,
      repeatDaily: json['repeatDaily'] as bool? ?? false,
      repeatDays: (json['repeatDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      label: json['label'] as String?,
    );

Map<String, dynamic> _$$AudioAlarmImplToJson(_$AudioAlarmImpl instance) =>
    <String, dynamic>{
      'alarmId': instance.alarmId,
      'userId': instance.userId,
      'trackId': instance.trackId,
      'time': instance.time,
      'enabled': instance.enabled,
      'repeatDaily': instance.repeatDaily,
      'repeatDays': instance.repeatDays,
      'label': instance.label,
    };
