// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Activity _$ActivityFromJson(Map<String, dynamic> json) {
  return _Activity.fromJson(json);
}

/// @nodoc
mixin _$Activity {
  String get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get activityType =>
      throw _privateConstructorUsedError; // timed, counted, boolean, journaled
  int? get defaultDuration => throw _privateConstructorUsedError;
  int? get defaultTarget => throw _privateConstructorUsedError;
  int get growthPoints => throw _privateConstructorUsedError;
  bool get isSystem => throw _privateConstructorUsedError;

  /// Serializes this Activity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Activity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityCopyWith<Activity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityCopyWith<$Res> {
  factory $ActivityCopyWith(Activity value, $Res Function(Activity) then) =
      _$ActivityCopyWithImpl<$Res, Activity>;
  @useResult
  $Res call(
      {String id,
      String? userId,
      String name,
      String category,
      String activityType,
      int? defaultDuration,
      int? defaultTarget,
      int growthPoints,
      bool isSystem});
}

/// @nodoc
class _$ActivityCopyWithImpl<$Res, $Val extends Activity>
    implements $ActivityCopyWith<$Res> {
  _$ActivityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Activity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = null,
    Object? category = null,
    Object? activityType = null,
    Object? defaultDuration = freezed,
    Object? defaultTarget = freezed,
    Object? growthPoints = null,
    Object? isSystem = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as String,
      defaultDuration: freezed == defaultDuration
          ? _value.defaultDuration
          : defaultDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      defaultTarget: freezed == defaultTarget
          ? _value.defaultTarget
          : defaultTarget // ignore: cast_nullable_to_non_nullable
              as int?,
      growthPoints: null == growthPoints
          ? _value.growthPoints
          : growthPoints // ignore: cast_nullable_to_non_nullable
              as int,
      isSystem: null == isSystem
          ? _value.isSystem
          : isSystem // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActivityImplCopyWith<$Res>
    implements $ActivityCopyWith<$Res> {
  factory _$$ActivityImplCopyWith(
          _$ActivityImpl value, $Res Function(_$ActivityImpl) then) =
      __$$ActivityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? userId,
      String name,
      String category,
      String activityType,
      int? defaultDuration,
      int? defaultTarget,
      int growthPoints,
      bool isSystem});
}

/// @nodoc
class __$$ActivityImplCopyWithImpl<$Res>
    extends _$ActivityCopyWithImpl<$Res, _$ActivityImpl>
    implements _$$ActivityImplCopyWith<$Res> {
  __$$ActivityImplCopyWithImpl(
      _$ActivityImpl _value, $Res Function(_$ActivityImpl) _then)
      : super(_value, _then);

  /// Create a copy of Activity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = null,
    Object? category = null,
    Object? activityType = null,
    Object? defaultDuration = freezed,
    Object? defaultTarget = freezed,
    Object? growthPoints = null,
    Object? isSystem = null,
  }) {
    return _then(_$ActivityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as String,
      defaultDuration: freezed == defaultDuration
          ? _value.defaultDuration
          : defaultDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      defaultTarget: freezed == defaultTarget
          ? _value.defaultTarget
          : defaultTarget // ignore: cast_nullable_to_non_nullable
              as int?,
      growthPoints: null == growthPoints
          ? _value.growthPoints
          : growthPoints // ignore: cast_nullable_to_non_nullable
              as int,
      isSystem: null == isSystem
          ? _value.isSystem
          : isSystem // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _$ActivityImpl implements _Activity {
  const _$ActivityImpl(
      {required this.id,
      this.userId,
      required this.name,
      required this.category,
      required this.activityType,
      this.defaultDuration,
      this.defaultTarget,
      this.growthPoints = 10,
      this.isSystem = false});

  factory _$ActivityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityImplFromJson(json);

  @override
  final String id;
  @override
  final String? userId;
  @override
  final String name;
  @override
  final String category;
  @override
  final String activityType;
// timed, counted, boolean, journaled
  @override
  final int? defaultDuration;
  @override
  final int? defaultTarget;
  @override
  @JsonKey()
  final int growthPoints;
  @override
  @JsonKey()
  final bool isSystem;

  @override
  String toString() {
    return 'Activity(id: $id, userId: $userId, name: $name, category: $category, activityType: $activityType, defaultDuration: $defaultDuration, defaultTarget: $defaultTarget, growthPoints: $growthPoints, isSystem: $isSystem)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.defaultDuration, defaultDuration) ||
                other.defaultDuration == defaultDuration) &&
            (identical(other.defaultTarget, defaultTarget) ||
                other.defaultTarget == defaultTarget) &&
            (identical(other.growthPoints, growthPoints) ||
                other.growthPoints == growthPoints) &&
            (identical(other.isSystem, isSystem) ||
                other.isSystem == isSystem));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, category,
      activityType, defaultDuration, defaultTarget, growthPoints, isSystem);

  /// Create a copy of Activity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityImplCopyWith<_$ActivityImpl> get copyWith =>
      __$$ActivityImplCopyWithImpl<_$ActivityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityImplToJson(
      this,
    );
  }
}

abstract class _Activity implements Activity {
  const factory _Activity(
      {required final String id,
      final String? userId,
      required final String name,
      required final String category,
      required final String activityType,
      final int? defaultDuration,
      final int? defaultTarget,
      final int growthPoints,
      final bool isSystem}) = _$ActivityImpl;

  factory _Activity.fromJson(Map<String, dynamic> json) =
      _$ActivityImpl.fromJson;

  @override
  String get id;
  @override
  String? get userId;
  @override
  String get name;
  @override
  String get category;
  @override
  String get activityType; // timed, counted, boolean, journaled
  @override
  int? get defaultDuration;
  @override
  int? get defaultTarget;
  @override
  int get growthPoints;
  @override
  bool get isSystem;

  /// Create a copy of Activity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityImplCopyWith<_$ActivityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
