// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garden_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gardenRepositoryHash() => r'e5c8dbfe4bcf50fa7329f0c622da076a83735b94';

/// See also [gardenRepository].
@ProviderFor(gardenRepository)
final gardenRepositoryProvider = AutoDisposeProvider<GardenRepository>.internal(
  gardenRepository,
  name: r'gardenRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$gardenRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GardenRepositoryRef = AutoDisposeProviderRef<GardenRepository>;
String _$userPlantsHash() => r'72a434348d4fd7874caa9ab03cc900d74433c298';

/// See also [userPlants].
@ProviderFor(userPlants)
final userPlantsProvider = AutoDisposeStreamProvider<List<Plant>>.internal(
  userPlants,
  name: r'userPlantsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userPlantsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserPlantsRef = AutoDisposeStreamProviderRef<List<Plant>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
