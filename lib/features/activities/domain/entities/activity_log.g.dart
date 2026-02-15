// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityLogImpl _$$ActivityLogImplFromJson(Map<String, dynamic> json) =>
    _$ActivityLogImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      activityId: json['activityId'] as String,
      plantId: json['plantId'] as String?,
      completedAt: DateTime.parse(json['completedAt'] as String),
      duration: (json['duration'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      note: json['note'] as String?,
      growthPointsEarned: (json['growthPointsEarned'] as num?)?.toInt() ?? 0,
      routineId: json['routineId'] as String?,
    );

Map<String, dynamic> _$$ActivityLogImplToJson(_$ActivityLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'activityId': instance.activityId,
      'plantId': instance.plantId,
      'completedAt': instance.completedAt.toIso8601String(),
      'duration': instance.duration,
      'count': instance.count,
      'note': instance.note,
      'growthPointsEarned': instance.growthPointsEarned,
      'routineId': instance.routineId,
    };
