// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckInImpl _$$CheckInImplFromJson(Map<String, dynamic> json) =>
    _$CheckInImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      date: DateTime.parse(json['date'] as String),
      mood: json['mood'] as String,
      energyLevel: (json['energyLevel'] as num).toInt(),
      sleepQuality: json['sleepQuality'] as String?,
      hoursSlept: (json['hoursSlept'] as num?)?.toDouble(),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$CheckInImplToJson(_$CheckInImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'date': instance.date.toIso8601String(),
      'mood': instance.mood,
      'energyLevel': instance.energyLevel,
      'sleepQuality': instance.sleepQuality,
      'hoursSlept': instance.hoursSlept,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
    };
