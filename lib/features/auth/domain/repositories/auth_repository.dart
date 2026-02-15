import 'package:grove/features/auth/domain/entities/profile.dart';

abstract class AuthRepository {
  Stream<Profile?> get authStateChanges;
  Future<void> signInWithEmail({required String email, required String password});
  Future<void> signOut();
  Future<Profile?> getCurrentProfile();
}
