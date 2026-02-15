// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$routineRepositoryHash() => r'23f87c89ffe1336dd9d3e6d76376216718fc47fe';

/// See also [routineRepository].
@ProviderFor(routineRepository)
final routineRepositoryProvider =
    AutoDisposeProvider<RoutineRepository>.internal(
  routineRepository,
  name: r'routineRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$routineRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RoutineRepositoryRef = AutoDisposeProviderRef<RoutineRepository>;
String _$userRoutinesHash() => r'c9cbe0c6c9394487bceea3065955230a062f8b4c';

/// See also [userRoutines].
@ProviderFor(userRoutines)
final userRoutinesProvider = AutoDisposeFutureProvider<List<Routine>>.internal(
  userRoutines,
  name: r'userRoutinesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userRoutinesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserRoutinesRef = AutoDisposeFutureProviderRef<List<Routine>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
