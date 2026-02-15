// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityImpl _$$ActivityImplFromJson(Map<String, dynamic> json) =>
    _$ActivityImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String?,
      name: json['name'] as String,
      category: json['category'] as String,
      activityType: json['activity_type'] as String,
      defaultDuration: (json['default_duration'] as num?)?.toInt(),
      defaultTarget: (json['default_target'] as num?)?.toInt(),
      growthPoints: (json['growth_points'] as num?)?.toInt() ?? 10,
      isSystem: json['is_system'] as bool? ?? false,
    );

Map<String, dynamic> _$$ActivityImplToJson(_$ActivityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'category': instance.category,
      'activity_type': instance.activityType,
      'default_duration': instance.defaultDuration,
      'default_target': instance.defaultTarget,
      'growth_points': instance.growthPoints,
      'is_system': instance.isSystem,
    };
