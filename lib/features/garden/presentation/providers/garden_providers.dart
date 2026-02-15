import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/garden/data/repositories/supabase_garden_repository.dart';
import 'package:grove/features/garden/domain/entities/plant.dart';
import 'package:grove/features/garden/domain/repositories/garden_repository.dart';

part 'garden_providers.g.dart';

@riverpod
GardenRepository gardenRepository(GardenRepositoryRef ref) {
  return SupabaseGardenRepository(Supabase.instance.client);
}

@riverpod
Stream<List<Plant>> userPlants(UserPlantsRef ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Stream.value([]);
  
  return ref.watch(gardenRepositoryProvider).watchUserPlants(user.id);
}
