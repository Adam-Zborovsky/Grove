// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileImpl _$$ProfileImplFromJson(Map<String, dynamic> json) =>
    _$ProfileImpl(
      id: json['id'] as String,
      displayName: json['display_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      rhythmType: json['rhythm_type'] as String? ?? 'steadyRiser',
      gardenerLevel: (json['gardener_level'] as num?)?.toInt() ?? 1,
      totalGrowthPoints: (json['total_growth_points'] as num?)?.toInt() ?? 0,
      timezone: json['timezone'] as String? ?? 'UTC',
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ProfileImplToJson(_$ProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'rhythm_type': instance.rhythmType,
      'gardener_level': instance.gardenerLevel,
      'total_growth_points': instance.totalGrowthPoints,
      'timezone': instance.timezone,
      'created_at': instance.createdAt.toIso8601String(),
    };
