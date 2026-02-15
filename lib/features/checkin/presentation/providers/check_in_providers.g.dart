// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_in_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$checkInRepositoryHash() => r'e074a84c1cbece316ad3aac7d4d887dc115efcca';

/// See also [checkInRepository].
@ProviderFor(checkInRepository)
final checkInRepositoryProvider =
    AutoDisposeProvider<CheckInRepository>.internal(
  checkInRepository,
  name: r'checkInRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$checkInRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CheckInRepositoryRef = AutoDisposeProviderRef<CheckInRepository>;
String _$todayCheckInHash() => r'4990a1c01acf5c79239791ddb3a7216c6323fda7';

/// See also [todayCheckIn].
@ProviderFor(todayCheckIn)
final todayCheckInProvider = AutoDisposeFutureProvider<CheckIn?>.internal(
  todayCheckIn,
  name: r'todayCheckInProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$todayCheckInHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayCheckInRef = AutoDisposeFutureProviderRef<CheckIn?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
