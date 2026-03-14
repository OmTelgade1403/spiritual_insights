// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coloring_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ColoringPageImpl _$$ColoringPageImplFromJson(Map<String, dynamic> json) =>
    _$ColoringPageImpl(
      pageId: json['pageId'] as String,
      title: json['title'] as String,
      module: $enumDecode(_$ColoringModuleEnumMap, json['module']),
      imageUrl: json['imageUrl'] as String,
      pageNumber: (json['pageNumber'] as num).toInt(),
      description: json['description'] as String? ?? '',
      colorMap: (json['colorMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(int.parse(k), e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$$ColoringPageImplToJson(_$ColoringPageImpl instance) =>
    <String, dynamic>{
      'pageId': instance.pageId,
      'title': instance.title,
      'module': _$ColoringModuleEnumMap[instance.module]!,
      'imageUrl': instance.imageUrl,
      'pageNumber': instance.pageNumber,
      'description': instance.description,
      'colorMap': instance.colorMap.map((k, e) => MapEntry(k.toString(), e)),
    };

const _$ColoringModuleEnumMap = {
  ColoringModule.ganpati: 'ganpati',
  ColoringModule.numberBased: 'numberBased',
};

_$UserColoringProgressImpl _$$UserColoringProgressImplFromJson(
        Map<String, dynamic> json) =>
    _$UserColoringProgressImpl(
      userId: json['userId'] as String,
      pageId: json['pageId'] as String,
      completionPercentage: (json['completionPercentage'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      stars: (json['stars'] as num?)?.toInt() ?? 0,
      lastModified: DateTime.parse(json['lastModified'] as String),
      coloredAreas: (json['coloredAreas'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$$UserColoringProgressImplToJson(
        _$UserColoringProgressImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'pageId': instance.pageId,
      'completionPercentage': instance.completionPercentage,
      'isCompleted': instance.isCompleted,
      'stars': instance.stars,
      'lastModified': instance.lastModified.toIso8601String(),
      'coloredAreas': instance.coloredAreas,
    };
