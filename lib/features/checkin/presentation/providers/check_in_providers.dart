import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/repositories/supabase_check_in_repository.dart';
import '../../domain/entities/check_in.dart';
import '../../domain/repositories/check_in_repository.dart';

part 'check_in_providers.g.dart';

@riverpod
CheckInRepository checkInRepository(CheckInRepositoryRef ref) {
  return SupabaseCheckInRepository(Supabase.instance.client);
}

@riverpod
Future<CheckIn?> todayCheckIn(TodayCheckInRef ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Future.value(null);
  
  return ref.watch(checkInRepositoryProvider).getTodayCheckIn(user.id);
}
