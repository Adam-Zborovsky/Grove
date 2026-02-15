import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:grove/features/auth/data/repositories/supabase_auth_repository.dart';
import 'package:grove/features/auth/domain/entities/profile.dart';
import 'package:grove/features/auth/domain/repositories/auth_repository.dart';

part 'auth_providers.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return SupabaseAuthRepository(Supabase.instance.client);
}

@riverpod
Stream<Profile?> authStateChanges(AuthStateChangesRef ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
}

@riverpod
Future<Profile?> currentProfile(CurrentProfileRef ref) {
  return ref.watch(authRepositoryProvider).getCurrentProfile();
}
