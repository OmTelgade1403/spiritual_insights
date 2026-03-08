// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AudioTrack _$AudioTrackFromJson(Map<String, dynamic> json) {
  return _AudioTrack.fromJson(json);
}

/// @nodoc
mixin _$AudioTrack {
  String get trackId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  int get duration => throw _privateConstructorUsedError; // in seconds
  String get audioUrl => throw _privateConstructorUsedError;
  String? get thumbnail => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get artist => throw _privateConstructorUsedError;

  /// Serializes this AudioTrack to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AudioTrack
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AudioTrackCopyWith<AudioTrack> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioTrackCopyWith<$Res> {
  factory $AudioTrackCopyWith(
          AudioTrack value, $Res Function(AudioTrack) then) =
      _$AudioTrackCopyWithImpl<$Res, AudioTrack>;
  @useResult
  $Res call(
      {String trackId,
      String title,
      String category,
      String language,
      int duration,
      String audioUrl,
      String? thumbnail,
      String? description,
      String? artist});
}

/// @nodoc
class _$AudioTrackCopyWithImpl<$Res, $Val extends AudioTrack>
    implements $AudioTrackCopyWith<$Res> {
  _$AudioTrackCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AudioTrack
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trackId = null,
    Object? title = null,
    Object? category = null,
    Object? language = null,
    Object? duration = null,
    Object? audioUrl = null,
    Object? thumbnail = freezed,
    Object? description = freezed,
    Object? artist = freezed,
  }) {
    return _then(_value.copyWith(
      trackId: null == trackId
          ? _value.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      audioUrl: null == audioUrl
          ? _value.audioUrl
          : audioUrl // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      artist: freezed == artist
          ? _value.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AudioTrackImplCopyWith<$Res>
    implements $AudioTrackCopyWith<$Res> {
  factory _$$AudioTrackImplCopyWith(
          _$AudioTrackImpl value, $Res Function(_$AudioTrackImpl) then) =
      __$$AudioTrackImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String trackId,
      String title,
      String category,
      String language,
      int duration,
      String audioUrl,
      String? thumbnail,
      String? description,
      String? artist});
}

/// @nodoc
class __$$AudioTrackImplCopyWithImpl<$Res>
    extends _$AudioTrackCopyWithImpl<$Res, _$AudioTrackImpl>
    implements _$$AudioTrackImplCopyWith<$Res> {
  __$$AudioTrackImplCopyWithImpl(
      _$AudioTrackImpl _value, $Res Function(_$AudioTrackImpl) _then)
      : super(_value, _then);

  /// Create a copy of AudioTrack
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trackId = null,
    Object? title = null,
    Object? category = null,
    Object? language = null,
    Object? duration = null,
    Object? audioUrl = null,
    Object? thumbnail = freezed,
    Object? description = freezed,
    Object? artist = freezed,
  }) {
    return _then(_$AudioTrackImpl(
      trackId: null == trackId
          ? _value.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      audioUrl: null == audioUrl
          ? _value.audioUrl
          : audioUrl // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      artist: freezed == artist
          ? _value.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AudioTrackImpl implements _AudioTrack {
  const _$AudioTrackImpl(
      {required this.trackId,
      required this.title,
      required this.category,
      required this.language,
      required this.duration,
      required this.audioUrl,
      this.thumbnail,
      this.description,
      this.artist});

  factory _$AudioTrackImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioTrackImplFromJson(json);

  @override
  final String trackId;
  @override
  final String title;
  @override
  final String category;
  @override
  final String language;
  @override
  final int duration;
// in seconds
  @override
  final String audioUrl;
  @override
  final String? thumbnail;
  @override
  final String? description;
  @override
  final String? artist;

  @override
  String toString() {
    return 'AudioTrack(trackId: $trackId, title: $title, category: $category, language: $language, duration: $duration, audioUrl: $audioUrl, thumbnail: $thumbnail, description: $description, artist: $artist)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioTrackImpl &&
            (identical(other.trackId, trackId) || other.trackId == trackId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.audioUrl, audioUrl) ||
                other.audioUrl == audioUrl) &&
            (identical(other.thumbnail, thumbnail) ||
                other.thumbnail == thumbnail) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.artist, artist) || other.artist == artist));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, trackId, title, category,
      language, duration, audioUrl, thumbnail, description, artist);

  /// Create a copy of AudioTrack
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioTrackImplCopyWith<_$AudioTrackImpl> get copyWith =>
      __$$AudioTrackImplCopyWithImpl<_$AudioTrackImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioTrackImplToJson(
      this,
    );
  }
}

abstract class _AudioTrack implements AudioTrack {
  const factory _AudioTrack(
      {required final String trackId,
      required final String title,
      required final String category,
      required final String language,
      required final int duration,
      required final String audioUrl,
      final String? thumbnail,
      final String? description,
      final String? artist}) = _$AudioTrackImpl;

  factory _AudioTrack.fromJson(Map<String, dynamic> json) =
      _$AudioTrackImpl.fromJson;

  @override
  String get trackId;
  @override
  String get title;
  @override
  String get category;
  @override
  String get language;
  @override
  int get duration; // in seconds
  @override
  String get audioUrl;
  @override
  String? get thumbnail;
  @override
  String? get description;
  @override
  String? get artist;

  /// Create a copy of AudioTrack
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AudioTrackImplCopyWith<_$AudioTrackImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserAudioStats _$UserAudioStatsFromJson(Map<String, dynamic> json) {
  return _UserAudioStats.fromJson(json);
}

/// @nodoc
mixin _$UserAudioStats {
  String get userId => throw _privateConstructorUsedError;
  List<String> get recentPlayed => throw _privateConstructorUsedError;
  List<String> get mostPlayed => throw _privateConstructorUsedError;
  List<String> get favorites => throw _privateConstructorUsedError;
  Map<String, int> get playCount => throw _privateConstructorUsedError;

  /// Serializes this UserAudioStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserAudioStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserAudioStatsCopyWith<UserAudioStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAudioStatsCopyWith<$Res> {
  factory $UserAudioStatsCopyWith(
          UserAudioStats value, $Res Function(UserAudioStats) then) =
      _$UserAudioStatsCopyWithImpl<$Res, UserAudioStats>;
  @useResult
  $Res call(
      {String userId,
      List<String> recentPlayed,
      List<String> mostPlayed,
      List<String> favorites,
      Map<String, int> playCount});
}

/// @nodoc
class _$UserAudioStatsCopyWithImpl<$Res, $Val extends UserAudioStats>
    implements $UserAudioStatsCopyWith<$Res> {
  _$UserAudioStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserAudioStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? recentPlayed = null,
    Object? mostPlayed = null,
    Object? favorites = null,
    Object? playCount = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      recentPlayed: null == recentPlayed
          ? _value.recentPlayed
          : recentPlayed // ignore: cast_nullable_to_non_nullable
              as List<String>,
      mostPlayed: null == mostPlayed
          ? _value.mostPlayed
          : mostPlayed // ignore: cast_nullable_to_non_nullable
              as List<String>,
      favorites: null == favorites
          ? _value.favorites
          : favorites // ignore: cast_nullable_to_non_nullable
              as List<String>,
      playCount: null == playCount
          ? _value.playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserAudioStatsImplCopyWith<$Res>
    implements $UserAudioStatsCopyWith<$Res> {
  factory _$$UserAudioStatsImplCopyWith(_$UserAudioStatsImpl value,
          $Res Function(_$UserAudioStatsImpl) then) =
      __$$UserAudioStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      List<String> recentPlayed,
      List<String> mostPlayed,
      List<String> favorites,
      Map<String, int> playCount});
}

/// @nodoc
class __$$UserAudioStatsImplCopyWithImpl<$Res>
    extends _$UserAudioStatsCopyWithImpl<$Res, _$UserAudioStatsImpl>
    implements _$$UserAudioStatsImplCopyWith<$Res> {
  __$$UserAudioStatsImplCopyWithImpl(
      _$UserAudioStatsImpl _value, $Res Function(_$UserAudioStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserAudioStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? recentPlayed = null,
    Object? mostPlayed = null,
    Object? favorites = null,
    Object? playCount = null,
  }) {
    return _then(_$UserAudioStatsImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      recentPlayed: null == recentPlayed
          ? _value._recentPlayed
          : recentPlayed // ignore: cast_nullable_to_non_nullable
              as List<String>,
      mostPlayed: null == mostPlayed
          ? _value._mostPlayed
          : mostPlayed // ignore: cast_nullable_to_non_nullable
              as List<String>,
      favorites: null == favorites
          ? _value._favorites
          : favorites // ignore: cast_nullable_to_non_nullable
              as List<String>,
      playCount: null == playCount
          ? _value._playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAudioStatsImpl implements _UserAudioStats {
  const _$UserAudioStatsImpl(
      {required this.userId,
      final List<String> recentPlayed = const [],
      final List<String> mostPlayed = const [],
      final List<String> favorites = const [],
      final Map<String, int> playCount = const {}})
      : _recentPlayed = recentPlayed,
        _mostPlayed = mostPlayed,
        _favorites = favorites,
        _playCount = playCount;

  factory _$UserAudioStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAudioStatsImplFromJson(json);

  @override
  final String userId;
  final List<String> _recentPlayed;
  @override
  @JsonKey()
  List<String> get recentPlayed {
    if (_recentPlayed is EqualUnmodifiableListView) return _recentPlayed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentPlayed);
  }

  final List<String> _mostPlayed;
  @override
  @JsonKey()
  List<String> get mostPlayed {
    if (_mostPlayed is EqualUnmodifiableListView) return _mostPlayed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mostPlayed);
  }

  final List<String> _favorites;
  @override
  @JsonKey()
  List<String> get favorites {
    if (_favorites is EqualUnmodifiableListView) return _favorites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favorites);
  }

  final Map<String, int> _playCount;
  @override
  @JsonKey()
  Map<String, int> get playCount {
    if (_playCount is EqualUnmodifiableMapView) return _playCount;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_playCount);
  }

  @override
  String toString() {
    return 'UserAudioStats(userId: $userId, recentPlayed: $recentPlayed, mostPlayed: $mostPlayed, favorites: $favorites, playCount: $playCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAudioStatsImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._recentPlayed, _recentPlayed) &&
            const DeepCollectionEquality()
                .equals(other._mostPlayed, _mostPlayed) &&
            const DeepCollectionEquality()
                .equals(other._favorites, _favorites) &&
            const DeepCollectionEquality()
                .equals(other._playCount, _playCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      const DeepCollectionEquality().hash(_recentPlayed),
      const DeepCollectionEquality().hash(_mostPlayed),
      const DeepCollectionEquality().hash(_favorites),
      const DeepCollectionEquality().hash(_playCount));

  /// Create a copy of UserAudioStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAudioStatsImplCopyWith<_$UserAudioStatsImpl> get copyWith =>
      __$$UserAudioStatsImplCopyWithImpl<_$UserAudioStatsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAudioStatsImplToJson(
      this,
    );
  }
}

abstract class _UserAudioStats implements UserAudioStats {
  const factory _UserAudioStats(
      {required final String userId,
      final List<String> recentPlayed,
      final List<String> mostPlayed,
      final List<String> favorites,
      final Map<String, int> playCount}) = _$UserAudioStatsImpl;

  factory _UserAudioStats.fromJson(Map<String, dynamic> json) =
      _$UserAudioStatsImpl.fromJson;

  @override
  String get userId;
  @override
  List<String> get recentPlayed;
  @override
  List<String> get mostPlayed;
  @override
  List<String> get favorites;
  @override
  Map<String, int> get playCount;

  /// Create a copy of UserAudioStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserAudioStatsImplCopyWith<_$UserAudioStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AudioAlarm _$AudioAlarmFromJson(Map<String, dynamic> json) {
  return _AudioAlarm.fromJson(json);
}

/// @nodoc
mixin _$AudioAlarm {
  String get alarmId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get trackId => throw _privateConstructorUsedError;
  String get time => throw _privateConstructorUsedError; // HH:mm format
  bool get enabled => throw _privateConstructorUsedError;
  bool get repeatDaily => throw _privateConstructorUsedError;
  List<String> get repeatDays =>
      throw _privateConstructorUsedError; // ['MON', 'TUE', etc.]
  String? get label => throw _privateConstructorUsedError;

  /// Serializes this AudioAlarm to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AudioAlarm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AudioAlarmCopyWith<AudioAlarm> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioAlarmCopyWith<$Res> {
  factory $AudioAlarmCopyWith(
          AudioAlarm value, $Res Function(AudioAlarm) then) =
      _$AudioAlarmCopyWithImpl<$Res, AudioAlarm>;
  @useResult
  $Res call(
      {String alarmId,
      String userId,
      String trackId,
      String time,
      bool enabled,
      bool repeatDaily,
      List<String> repeatDays,
      String? label});
}

/// @nodoc
class _$AudioAlarmCopyWithImpl<$Res, $Val extends AudioAlarm>
    implements $AudioAlarmCopyWith<$Res> {
  _$AudioAlarmCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AudioAlarm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alarmId = null,
    Object? userId = null,
    Object? trackId = null,
    Object? time = null,
    Object? enabled = null,
    Object? repeatDaily = null,
    Object? repeatDays = null,
    Object? label = freezed,
  }) {
    return _then(_value.copyWith(
      alarmId: null == alarmId
          ? _value.alarmId
          : alarmId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      trackId: null == trackId
          ? _value.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      enabled: null == enabled
          ? _value.enabled
          : enabled // ignore: cast_nullable_to_non_nullable
              as bool,
      repeatDaily: null == repeatDaily
          ? _value.repeatDaily
          : repeatDaily // ignore: cast_nullable_to_non_nullable
              as bool,
      repeatDays: null == repeatDays
          ? _value.repeatDays
          : repeatDays // ignore: cast_nullable_to_non_nullable
              as List<String>,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AudioAlarmImplCopyWith<$Res>
    implements $AudioAlarmCopyWith<$Res> {
  factory _$$AudioAlarmImplCopyWith(
          _$AudioAlarmImpl value, $Res Function(_$AudioAlarmImpl) then) =
      __$$AudioAlarmImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String alarmId,
      String userId,
      String trackId,
      String time,
      bool enabled,
      bool repeatDaily,
      List<String> repeatDays,
      String? label});
}

/// @nodoc
class __$$AudioAlarmImplCopyWithImpl<$Res>
    extends _$AudioAlarmCopyWithImpl<$Res, _$AudioAlarmImpl>
    implements _$$AudioAlarmImplCopyWith<$Res> {
  __$$AudioAlarmImplCopyWithImpl(
      _$AudioAlarmImpl _value, $Res Function(_$AudioAlarmImpl) _then)
      : super(_value, _then);

  /// Create a copy of AudioAlarm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alarmId = null,
    Object? userId = null,
    Object? trackId = null,
    Object? time = null,
    Object? enabled = null,
    Object? repeatDaily = null,
    Object? repeatDays = null,
    Object? label = freezed,
  }) {
    return _then(_$AudioAlarmImpl(
      alarmId: null == alarmId
          ? _value.alarmId
          : alarmId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      trackId: null == trackId
          ? _value.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      enabled: null == enabled
          ? _value.enabled
          : enabled // ignore: cast_nullable_to_non_nullable
              as bool,
      repeatDaily: null == repeatDaily
          ? _value.repeatDaily
          : repeatDaily // ignore: cast_nullable_to_non_nullable
              as bool,
      repeatDays: null == repeatDays
          ? _value._repeatDays
          : repeatDays // ignore: cast_nullable_to_non_nullable
              as List<String>,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AudioAlarmImpl implements _AudioAlarm {
  const _$AudioAlarmImpl(
      {required this.alarmId,
      required this.userId,
      required this.trackId,
      required this.time,
      this.enabled = true,
      this.repeatDaily = false,
      final List<String> repeatDays = const [],
      this.label})
      : _repeatDays = repeatDays;

  factory _$AudioAlarmImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioAlarmImplFromJson(json);

  @override
  final String alarmId;
  @override
  final String userId;
  @override
  final String trackId;
  @override
  final String time;
// HH:mm format
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final bool repeatDaily;
  final List<String> _repeatDays;
  @override
  @JsonKey()
  List<String> get repeatDays {
    if (_repeatDays is EqualUnmodifiableListView) return _repeatDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_repeatDays);
  }

// ['MON', 'TUE', etc.]
  @override
  final String? label;

  @override
  String toString() {
    return 'AudioAlarm(alarmId: $alarmId, userId: $userId, trackId: $trackId, time: $time, enabled: $enabled, repeatDaily: $repeatDaily, repeatDays: $repeatDays, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioAlarmImpl &&
            (identical(other.alarmId, alarmId) || other.alarmId == alarmId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.trackId, trackId) || other.trackId == trackId) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.repeatDaily, repeatDaily) ||
                other.repeatDaily == repeatDaily) &&
            const DeepCollectionEquality()
                .equals(other._repeatDays, _repeatDays) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      alarmId,
      userId,
      trackId,
      time,
      enabled,
      repeatDaily,
      const DeepCollectionEquality().hash(_repeatDays),
      label);

  /// Create a copy of AudioAlarm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioAlarmImplCopyWith<_$AudioAlarmImpl> get copyWith =>
      __$$AudioAlarmImplCopyWithImpl<_$AudioAlarmImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioAlarmImplToJson(
      this,
    );
  }
}

abstract class _AudioAlarm implements AudioAlarm {
  const factory _AudioAlarm(
      {required final String alarmId,
      required final String userId,
      required final String trackId,
      required final String time,
      final bool enabled,
      final bool repeatDaily,
      final List<String> repeatDays,
      final String? label}) = _$AudioAlarmImpl;

  factory _AudioAlarm.fromJson(Map<String, dynamic> json) =
      _$AudioAlarmImpl.fromJson;

  @override
  String get alarmId;
  @override
  String get userId;
  @override
  String get trackId;
  @override
  String get time; // HH:mm format
  @override
  bool get enabled;
  @override
  bool get repeatDaily;
  @override
  List<String> get repeatDays; // ['MON', 'TUE', etc.]
  @override
  String? get label;

  /// Create a copy of AudioAlarm
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AudioAlarmImplCopyWith<_$AudioAlarmImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
