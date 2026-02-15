import 'package:freezed_annotation/freezed_annotation.dart';

part 'routine.freezed.dart';
part 'routine.g.dart';

@freezed
class Routine with _$Routine {
  const factory Routine({
    required String id,
    required String userId,
    required String name,
    String? description,
    required int estimatedMinutes,
    String? preferredTime,
    List<int>? scheduledDays,
    @Default(false) bool isTemplate,
    required DateTime createdAt,
    @Default([]) List<RoutineStep> steps,
  }) = _Routine;

  factory Routine.fromJson(Map<String, dynamic> json) => _$RoutineFromJson(json);
}

@freezed
class RoutineStep with _$RoutineStep {
  const factory RoutineStep({
    required String id,
    required String routineId,
    String? activityId,
    required String name,
    String? description,
    required int durationSeconds,
    required int sortOrder,
    required String category,
  }) = _RoutineStep;

  factory RoutineStep.fromJson(Map<String, dynamic> json) => _$RoutineStepFromJson(json);
}
