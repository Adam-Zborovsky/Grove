import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/repositories/supabase_routine_repository.dart';
import '../../domain/entities/routine.dart';
import '../../domain/repositories/routine_repository.dart';

part 'routine_providers.g.dart';

@riverpod
RoutineRepository routineRepository(RoutineRepositoryRef ref) {
  return SupabaseRoutineRepository(Supabase.instance.client);
}

@riverpod
Future<List<Routine>> userRoutines(UserRoutinesRef ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Future.value([]);
  
  return ref.watch(routineRepositoryProvider).getUserRoutines(user.id);
}
