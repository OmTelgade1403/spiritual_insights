// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coloring_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ColoringPage _$ColoringPageFromJson(Map<String, dynamic> json) {
  return _ColoringPage.fromJson(json);
}

/// @nodoc
mixin _$ColoringPage {
  String get pageId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  ColoringModule get module => throw _privateConstructorUsedError;
  String get imageUrl =>
      throw _privateConstructorUsedError; // SVG or PNG outline
  int get pageNumber => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  Map<int, String> get colorMap => throw _privateConstructorUsedError;

  /// Serializes this ColoringPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ColoringPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ColoringPageCopyWith<ColoringPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ColoringPageCopyWith<$Res> {
  factory $ColoringPageCopyWith(
          ColoringPage value, $Res Function(ColoringPage) then) =
      _$ColoringPageCopyWithImpl<$Res, ColoringPage>;
  @useResult
  $Res call(
      {String pageId,
      String title,
      ColoringModule module,
      String imageUrl,
      int pageNumber,
      String description,
      Map<int, String> colorMap});
}

/// @nodoc
class _$ColoringPageCopyWithImpl<$Res, $Val extends ColoringPage>
    implements $ColoringPageCopyWith<$Res> {
  _$ColoringPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ColoringPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageId = null,
    Object? title = null,
    Object? module = null,
    Object? imageUrl = null,
    Object? pageNumber = null,
    Object? description = null,
    Object? colorMap = null,
  }) {
    return _then(_value.copyWith(
      pageId: null == pageId
          ? _value.pageId
          : pageId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      module: null == module
          ? _value.module
          : module // ignore: cast_nullable_to_non_nullable
              as ColoringModule,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      pageNumber: null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      colorMap: null == colorMap
          ? _value.colorMap
          : colorMap // ignore: cast_nullable_to_non_nullable
              as Map<int, String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ColoringPageImplCopyWith<$Res>
    implements $ColoringPageCopyWith<$Res> {
  factory _$$ColoringPageImplCopyWith(
          _$ColoringPageImpl value, $Res Function(_$ColoringPageImpl) then) =
      __$$ColoringPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String pageId,
      String title,
      ColoringModule module,
      String imageUrl,
      int pageNumber,
      String description,
      Map<int, String> colorMap});
}

/// @nodoc
class __$$ColoringPageImplCopyWithImpl<$Res>
    extends _$ColoringPageCopyWithImpl<$Res, _$ColoringPageImpl>
    implements _$$ColoringPageImplCopyWith<$Res> {
  __$$ColoringPageImplCopyWithImpl(
      _$ColoringPageImpl _value, $Res Function(_$ColoringPageImpl) _then)
      : super(_value, _then);

  /// Create a copy of ColoringPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageId = null,
    Object? title = null,
    Object? module = null,
    Object? imageUrl = null,
    Object? pageNumber = null,
    Object? description = null,
    Object? colorMap = null,
  }) {
    return _then(_$ColoringPageImpl(
      pageId: null == pageId
          ? _value.pageId
          : pageId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      module: null == module
          ? _value.module
          : module // ignore: cast_nullable_to_non_nullable
              as ColoringModule,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      pageNumber: null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      colorMap: null == colorMap
          ? _value._colorMap
          : colorMap // ignore: cast_nullable_to_non_nullable
              as Map<int, String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ColoringPageImpl implements _ColoringPage {
  const _$ColoringPageImpl(
      {required this.pageId,
      required this.title,
      required this.module,
      required this.imageUrl,
      required this.pageNumber,
      this.description = '',
      final Map<int, String> colorMap = const {}})
      : _colorMap = colorMap;

  factory _$ColoringPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ColoringPageImplFromJson(json);

  @override
  final String pageId;
  @override
  final String title;
  @override
  final ColoringModule module;
  @override
  final String imageUrl;
// SVG or PNG outline
  @override
  final int pageNumber;
  @override
  @JsonKey()
  final String description;
  final Map<int, String> _colorMap;
  @override
  @JsonKey()
  Map<int, String> get colorMap {
    if (_colorMap is EqualUnmodifiableMapView) return _colorMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_colorMap);
  }

  @override
  String toString() {
    return 'ColoringPage(pageId: $pageId, title: $title, module: $module, imageUrl: $imageUrl, pageNumber: $pageNumber, description: $description, colorMap: $colorMap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ColoringPageImpl &&
            (identical(other.pageId, pageId) || other.pageId == pageId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.module, module) || other.module == module) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._colorMap, _colorMap));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pageId, title, module, imageUrl,
      pageNumber, description, const DeepCollectionEquality().hash(_colorMap));

  /// Create a copy of ColoringPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ColoringPageImplCopyWith<_$ColoringPageImpl> get copyWith =>
      __$$ColoringPageImplCopyWithImpl<_$ColoringPageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ColoringPageImplToJson(
      this,
    );
  }
}

abstract class _ColoringPage implements ColoringPage {
  const factory _ColoringPage(
      {required final String pageId,
      required final String title,
      required final ColoringModule module,
      required final String imageUrl,
      required final int pageNumber,
      final String description,
      final Map<int, String> colorMap}) = _$ColoringPageImpl;

  factory _ColoringPage.fromJson(Map<String, dynamic> json) =
      _$ColoringPageImpl.fromJson;

  @override
  String get pageId;
  @override
  String get title;
  @override
  ColoringModule get module;
  @override
  String get imageUrl; // SVG or PNG outline
  @override
  int get pageNumber;
  @override
  String get description;
  @override
  Map<int, String> get colorMap;

  /// Create a copy of ColoringPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ColoringPageImplCopyWith<_$ColoringPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserColoringProgress _$UserColoringProgressFromJson(Map<String, dynamic> json) {
  return _UserColoringProgress.fromJson(json);
}

/// @nodoc
mixin _$UserColoringProgress {
  String get userId => throw _privateConstructorUsedError;
  String get pageId => throw _privateConstructorUsedError;
  double get completionPercentage => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  int get stars => throw _privateConstructorUsedError; // 0-3 stars
  DateTime get lastModified => throw _privateConstructorUsedError;
  Map<String, String> get coloredAreas => throw _privateConstructorUsedError;

  /// Serializes this UserColoringProgress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserColoringProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserColoringProgressCopyWith<UserColoringProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserColoringProgressCopyWith<$Res> {
  factory $UserColoringProgressCopyWith(UserColoringProgress value,
          $Res Function(UserColoringProgress) then) =
      _$UserColoringProgressCopyWithImpl<$Res, UserColoringProgress>;
  @useResult
  $Res call(
      {String userId,
      String pageId,
      double completionPercentage,
      bool isCompleted,
      int stars,
      DateTime lastModified,
      Map<String, String> coloredAreas});
}

/// @nodoc
class _$UserColoringProgressCopyWithImpl<$Res,
        $Val extends UserColoringProgress>
    implements $UserColoringProgressCopyWith<$Res> {
  _$UserColoringProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserColoringProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? pageId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? stars = null,
    Object? lastModified = null,
    Object? coloredAreas = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      pageId: null == pageId
          ? _value.pageId
          : pageId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      stars: null == stars
          ? _value.stars
          : stars // ignore: cast_nullable_to_non_nullable
              as int,
      lastModified: null == lastModified
          ? _value.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as DateTime,
      coloredAreas: null == coloredAreas
          ? _value.coloredAreas
          : coloredAreas // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserColoringProgressImplCopyWith<$Res>
    implements $UserColoringProgressCopyWith<$Res> {
  factory _$$UserColoringProgressImplCopyWith(_$UserColoringProgressImpl value,
          $Res Function(_$UserColoringProgressImpl) then) =
      __$$UserColoringProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String pageId,
      double completionPercentage,
      bool isCompleted,
      int stars,
      DateTime lastModified,
      Map<String, String> coloredAreas});
}

/// @nodoc
class __$$UserColoringProgressImplCopyWithImpl<$Res>
    extends _$UserColoringProgressCopyWithImpl<$Res, _$UserColoringProgressImpl>
    implements _$$UserColoringProgressImplCopyWith<$Res> {
  __$$UserColoringProgressImplCopyWithImpl(_$UserColoringProgressImpl _value,
      $Res Function(_$UserColoringProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserColoringProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? pageId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? stars = null,
    Object? lastModified = null,
    Object? coloredAreas = null,
  }) {
    return _then(_$UserColoringProgressImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      pageId: null == pageId
          ? _value.pageId
          : pageId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      stars: null == stars
          ? _value.stars
          : stars // ignore: cast_nullable_to_non_nullable
              as int,
      lastModified: null == lastModified
          ? _value.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as DateTime,
      coloredAreas: null == coloredAreas
          ? _value._coloredAreas
          : coloredAreas // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserColoringProgressImpl implements _UserColoringProgress {
  const _$UserColoringProgressImpl(
      {required this.userId,
      required this.pageId,
      required this.completionPercentage,
      this.isCompleted = false,
      this.stars = 0,
      required this.lastModified,
      final Map<String, String> coloredAreas = const {}})
      : _coloredAreas = coloredAreas;

  factory _$UserColoringProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserColoringProgressImplFromJson(json);

  @override
  final String userId;
  @override
  final String pageId;
  @override
  final double completionPercentage;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final int stars;
// 0-3 stars
  @override
  final DateTime lastModified;
  final Map<String, String> _coloredAreas;
  @override
  @JsonKey()
  Map<String, String> get coloredAreas {
    if (_coloredAreas is EqualUnmodifiableMapView) return _coloredAreas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_coloredAreas);
  }

  @override
  String toString() {
    return 'UserColoringProgress(userId: $userId, pageId: $pageId, completionPercentage: $completionPercentage, isCompleted: $isCompleted, stars: $stars, lastModified: $lastModified, coloredAreas: $coloredAreas)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserColoringProgressImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.pageId, pageId) || other.pageId == pageId) &&
            (identical(other.completionPercentage, completionPercentage) ||
                other.completionPercentage == completionPercentage) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.stars, stars) || other.stars == stars) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified) &&
            const DeepCollectionEquality()
                .equals(other._coloredAreas, _coloredAreas));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      pageId,
      completionPercentage,
      isCompleted,
      stars,
      lastModified,
      const DeepCollectionEquality().hash(_coloredAreas));

  /// Create a copy of UserColoringProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserColoringProgressImplCopyWith<_$UserColoringProgressImpl>
      get copyWith =>
          __$$UserColoringProgressImplCopyWithImpl<_$UserColoringProgressImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserColoringProgressImplToJson(
      this,
    );
  }
}

abstract class _UserColoringProgress implements UserColoringProgress {
  const factory _UserColoringProgress(
      {required final String userId,
      required final String pageId,
      required final double completionPercentage,
      final bool isCompleted,
      final int stars,
      required final DateTime lastModified,
      final Map<String, String> coloredAreas}) = _$UserColoringProgressImpl;

  factory _UserColoringProgress.fromJson(Map<String, dynamic> json) =
      _$UserColoringProgressImpl.fromJson;

  @override
  String get userId;
  @override
  String get pageId;
  @override
  double get completionPercentage;
  @override
  bool get isCompleted;
  @override
  int get stars; // 0-3 stars
  @override
  DateTime get lastModified;
  @override
  Map<String, String> get coloredAreas;

  /// Create a copy of UserColoringProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserColoringProgressImplCopyWith<_$UserColoringProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}
