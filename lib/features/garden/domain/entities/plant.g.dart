// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlantImpl _$$PlantImplFromJson(Map<String, dynamic> json) => _$PlantImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      category: json['category'] as String,
      plantType: json['plant_type'] as String,
      growthStage: (json['growth_stage'] as num?)?.toInt() ?? 0,
      healthScore: (json['health_score'] as num?)?.toDouble() ?? 50.0,
      currentStreak: (json['current_streak'] as num?)?.toInt() ?? 0,
      level: (json['level'] as num?)?.toInt() ?? 1,
      lastWatered: json['last_watered'] == null
          ? null
          : DateTime.parse(json['last_watered'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$PlantImplToJson(_$PlantImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'category': instance.category,
      'plant_type': instance.plantType,
      'growth_stage': instance.growthStage,
      'health_score': instance.healthScore,
      'current_streak': instance.currentStreak,
      'level': instance.level,
      'last_watered': instance.lastWatered?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
