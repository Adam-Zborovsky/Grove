import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/activities/data/repositories/supabase_activity_repository.dart';
import 'package:grove/features/activities/domain/entities/activity.dart';
import 'package:grove/features/activities/domain/repositories/activity_repository.dart';

part 'activity_providers.g.dart';

@riverpod
ActivityRepository activityRepository(ActivityRepositoryRef ref) {
  return SupabaseActivityRepository(Supabase.instance.client);
}

@riverpod
Future<List<Activity>> todayActivities(TodayActivitiesRef ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Future.value([]);
  
  return ref.watch(activityRepositoryProvider).getTodayCareActivities(user.id);
}
