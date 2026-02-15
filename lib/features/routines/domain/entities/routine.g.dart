// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoutineImpl _$$RoutineImplFromJson(Map<String, dynamic> json) =>
    _$RoutineImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
      preferredTime: json['preferredTime'] as String?,
      scheduledDays: (json['scheduledDays'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      isTemplate: json['isTemplate'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      steps: (json['steps'] as List<dynamic>?)
              ?.map((e) => RoutineStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$RoutineImplToJson(_$RoutineImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'description': instance.description,
      'estimatedMinutes': instance.estimatedMinutes,
      'preferredTime': instance.preferredTime,
      'scheduledDays': instance.scheduledDays,
      'isTemplate': instance.isTemplate,
      'createdAt': instance.createdAt.toIso8601String(),
      'steps': instance.steps,
    };

_$RoutineStepImpl _$$RoutineStepImplFromJson(Map<String, dynamic> json) =>
    _$RoutineStepImpl(
      id: json['id'] as String,
      routineId: json['routineId'] as String,
      activityId: json['activityId'] as String?,
      name: json['name'] as String,
      description: json['description'] as String?,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      sortOrder: (json['sortOrder'] as num).toInt(),
      category: json['category'] as String,
    );

Map<String, dynamic> _$$RoutineStepImplToJson(_$RoutineStepImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'routineId': instance.routineId,
      'activityId': instance.activityId,
      'name': instance.name,
      'description': instance.description,
      'durationSeconds': instance.durationSeconds,
      'sortOrder': instance.sortOrder,
      'category': instance.category,
    };
