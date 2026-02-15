import 'package:freezed_annotation/freezed_annotation.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

@freezed
class Plant with _$Plant {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Plant({
    required String id,
    required String userId,
    required String category, // body, mind, learn, connect, create, rest
    required String plantType, // oak, lavender, vine, etc.
    @Default(0) int growthStage,
    @Default(50.0) double healthScore,
    @Default(0) int currentStreak,
    @Default(1) int level,
    DateTime? lastWatered,
    required DateTime createdAt,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);
}
