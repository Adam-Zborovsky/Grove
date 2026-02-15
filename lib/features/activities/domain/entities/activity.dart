import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity.freezed.dart';
part 'activity.g.dart';

@freezed
class Activity with _$Activity {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Activity({
    required String id,
    String? userId,
    required String name,
    required String category,
    required String activityType, // timed, counted, boolean, journaled
    int? defaultDuration,
    int? defaultTarget,
    @Default(10) int growthPoints,
    @Default(false) bool isSystem,
  }) = _Activity;

  factory Activity.fromJson(Map<String, dynamic> json) => _$ActivityFromJson(json);
}
