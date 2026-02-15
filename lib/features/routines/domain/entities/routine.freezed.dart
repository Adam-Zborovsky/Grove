// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'routine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Routine _$RoutineFromJson(Map<String, dynamic> json) {
  return _Routine.fromJson(json);
}

/// @nodoc
mixin _$Routine {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get estimatedMinutes => throw _privateConstructorUsedError;
  String? get preferredTime => throw _privateConstructorUsedError;
  List<int>? get scheduledDays => throw _privateConstructorUsedError;
  bool get isTemplate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<RoutineStep> get steps => throw _privateConstructorUsedError;

  /// Serializes this Routine to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineCopyWith<Routine> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineCopyWith<$Res> {
  factory $RoutineCopyWith(Routine value, $Res Function(Routine) then) =
      _$RoutineCopyWithImpl<$Res, Routine>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String? description,
      int estimatedMinutes,
      String? preferredTime,
      List<int>? scheduledDays,
      bool isTemplate,
      DateTime createdAt,
      List<RoutineStep> steps});
}

/// @nodoc
class _$RoutineCopyWithImpl<$Res, $Val extends Routine>
    implements $RoutineCopyWith<$Res> {
  _$RoutineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? description = freezed,
    Object? estimatedMinutes = null,
    Object? preferredTime = freezed,
    Object? scheduledDays = freezed,
    Object? isTemplate = null,
    Object? createdAt = null,
    Object? steps = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      estimatedMinutes: null == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      preferredTime: freezed == preferredTime
          ? _value.preferredTime
          : preferredTime // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduledDays: freezed == scheduledDays
          ? _value.scheduledDays
          : scheduledDays // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      isTemplate: null == isTemplate
          ? _value.isTemplate
          : isTemplate // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      steps: null == steps
          ? _value.steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<RoutineStep>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoutineImplCopyWith<$Res> implements $RoutineCopyWith<$Res> {
  factory _$$RoutineImplCopyWith(
          _$RoutineImpl value, $Res Function(_$RoutineImpl) then) =
      __$$RoutineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String? description,
      int estimatedMinutes,
      String? preferredTime,
      List<int>? scheduledDays,
      bool isTemplate,
      DateTime createdAt,
      List<RoutineStep> steps});
}

/// @nodoc
class __$$RoutineImplCopyWithImpl<$Res>
    extends _$RoutineCopyWithImpl<$Res, _$RoutineImpl>
    implements _$$RoutineImplCopyWith<$Res> {
  __$$RoutineImplCopyWithImpl(
      _$RoutineImpl _value, $Res Function(_$RoutineImpl) _then)
      : super(_value, _then);

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? description = freezed,
    Object? estimatedMinutes = null,
    Object? preferredTime = freezed,
    Object? scheduledDays = freezed,
    Object? isTemplate = null,
    Object? createdAt = null,
    Object? steps = null,
  }) {
    return _then(_$RoutineImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      estimatedMinutes: null == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      preferredTime: freezed == preferredTime
          ? _value.preferredTime
          : preferredTime // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduledDays: freezed == scheduledDays
          ? _value._scheduledDays
          : scheduledDays // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      isTemplate: null == isTemplate
          ? _value.isTemplate
          : isTemplate // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      steps: null == steps
          ? _value._steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<RoutineStep>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutineImpl implements _Routine {
  const _$RoutineImpl(
      {required this.id,
      required this.userId,
      required this.name,
      this.description,
      required this.estimatedMinutes,
      this.preferredTime,
      final List<int>? scheduledDays,
      this.isTemplate = false,
      required this.createdAt,
      final List<RoutineStep> steps = const []})
      : _scheduledDays = scheduledDays,
        _steps = steps;

  factory _$RoutineImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutineImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int estimatedMinutes;
  @override
  final String? preferredTime;
  final List<int>? _scheduledDays;
  @override
  List<int>? get scheduledDays {
    final value = _scheduledDays;
    if (value == null) return null;
    if (_scheduledDays is EqualUnmodifiableListView) return _scheduledDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final bool isTemplate;
  @override
  final DateTime createdAt;
  final List<RoutineStep> _steps;
  @override
  @JsonKey()
  List<RoutineStep> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  @override
  String toString() {
    return 'Routine(id: $id, userId: $userId, name: $name, description: $description, estimatedMinutes: $estimatedMinutes, preferredTime: $preferredTime, scheduledDays: $scheduledDays, isTemplate: $isTemplate, createdAt: $createdAt, steps: $steps)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.preferredTime, preferredTime) ||
                other.preferredTime == preferredTime) &&
            const DeepCollectionEquality()
                .equals(other._scheduledDays, _scheduledDays) &&
            (identical(other.isTemplate, isTemplate) ||
                other.isTemplate == isTemplate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._steps, _steps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      name,
      description,
      estimatedMinutes,
      preferredTime,
      const DeepCollectionEquality().hash(_scheduledDays),
      isTemplate,
      createdAt,
      const DeepCollectionEquality().hash(_steps));

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineImplCopyWith<_$RoutineImpl> get copyWith =>
      __$$RoutineImplCopyWithImpl<_$RoutineImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineImplToJson(
      this,
    );
  }
}

abstract class _Routine implements Routine {
  const factory _Routine(
      {required final String id,
      required final String userId,
      required final String name,
      final String? description,
      required final int estimatedMinutes,
      final String? preferredTime,
      final List<int>? scheduledDays,
      final bool isTemplate,
      required final DateTime createdAt,
      final List<RoutineStep> steps}) = _$RoutineImpl;

  factory _Routine.fromJson(Map<String, dynamic> json) = _$RoutineImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get estimatedMinutes;
  @override
  String? get preferredTime;
  @override
  List<int>? get scheduledDays;
  @override
  bool get isTemplate;
  @override
  DateTime get createdAt;
  @override
  List<RoutineStep> get steps;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineImplCopyWith<_$RoutineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoutineStep _$RoutineStepFromJson(Map<String, dynamic> json) {
  return _RoutineStep.fromJson(json);
}

/// @nodoc
mixin _$RoutineStep {
  String get id => throw _privateConstructorUsedError;
  String get routineId => throw _privateConstructorUsedError;
  String? get activityId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;

  /// Serializes this RoutineStep to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineStepCopyWith<RoutineStep> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineStepCopyWith<$Res> {
  factory $RoutineStepCopyWith(
          RoutineStep value, $Res Function(RoutineStep) then) =
      _$RoutineStepCopyWithImpl<$Res, RoutineStep>;
  @useResult
  $Res call(
      {String id,
      String routineId,
      String? activityId,
      String name,
      String? description,
      int durationSeconds,
      int sortOrder,
      String category});
}

/// @nodoc
class _$RoutineStepCopyWithImpl<$Res, $Val extends RoutineStep>
    implements $RoutineStepCopyWith<$Res> {
  _$RoutineStepCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? routineId = null,
    Object? activityId = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? durationSeconds = null,
    Object? sortOrder = null,
    Object? category = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      routineId: null == routineId
          ? _value.routineId
          : routineId // ignore: cast_nullable_to_non_nullable
              as String,
      activityId: freezed == activityId
          ? _value.activityId
          : activityId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoutineStepImplCopyWith<$Res>
    implements $RoutineStepCopyWith<$Res> {
  factory _$$RoutineStepImplCopyWith(
          _$RoutineStepImpl value, $Res Function(_$RoutineStepImpl) then) =
      __$$RoutineStepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String routineId,
      String? activityId,
      String name,
      String? description,
      int durationSeconds,
      int sortOrder,
      String category});
}

/// @nodoc
class __$$RoutineStepImplCopyWithImpl<$Res>
    extends _$RoutineStepCopyWithImpl<$Res, _$RoutineStepImpl>
    implements _$$RoutineStepImplCopyWith<$Res> {
  __$$RoutineStepImplCopyWithImpl(
      _$RoutineStepImpl _value, $Res Function(_$RoutineStepImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? routineId = null,
    Object? activityId = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? durationSeconds = null,
    Object? sortOrder = null,
    Object? category = null,
  }) {
    return _then(_$RoutineStepImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      routineId: null == routineId
          ? _value.routineId
          : routineId // ignore: cast_nullable_to_non_nullable
              as String,
      activityId: freezed == activityId
          ? _value.activityId
          : activityId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutineStepImpl implements _RoutineStep {
  const _$RoutineStepImpl(
      {required this.id,
      required this.routineId,
      this.activityId,
      required this.name,
      this.description,
      required this.durationSeconds,
      required this.sortOrder,
      required this.category});

  factory _$RoutineStepImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutineStepImplFromJson(json);

  @override
  final String id;
  @override
  final String routineId;
  @override
  final String? activityId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int durationSeconds;
  @override
  final int sortOrder;
  @override
  final String category;

  @override
  String toString() {
    return 'RoutineStep(id: $id, routineId: $routineId, activityId: $activityId, name: $name, description: $description, durationSeconds: $durationSeconds, sortOrder: $sortOrder, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineStepImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.routineId, routineId) ||
                other.routineId == routineId) &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, routineId, activityId, name,
      description, durationSeconds, sortOrder, category);

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineStepImplCopyWith<_$RoutineStepImpl> get copyWith =>
      __$$RoutineStepImplCopyWithImpl<_$RoutineStepImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineStepImplToJson(
      this,
    );
  }
}

abstract class _RoutineStep implements RoutineStep {
  const factory _RoutineStep(
      {required final String id,
      required final String routineId,
      final String? activityId,
      required final String name,
      final String? description,
      required final int durationSeconds,
      required final int sortOrder,
      required final String category}) = _$RoutineStepImpl;

  factory _RoutineStep.fromJson(Map<String, dynamic> json) =
      _$RoutineStepImpl.fromJson;

  @override
  String get id;
  @override
  String get routineId;
  @override
  String? get activityId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get durationSeconds;
  @override
  int get sortOrder;
  @override
  String get category;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineStepImplCopyWith<_$RoutineStepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
