import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

@freezed
class Profile with _$Profile {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Profile({
    required String id,
    required String displayName,
    String? avatarUrl,
    @Default('steadyRiser') String rhythmType,
    @Default(1) int gardenerLevel,
    @Default(0) int totalGrowthPoints,
    @Default('UTC') String timezone,
    required DateTime createdAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);
}
