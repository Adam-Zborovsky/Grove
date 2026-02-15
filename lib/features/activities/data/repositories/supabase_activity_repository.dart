import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/activity.dart';
import '../../domain/repositories/activity_repository.dart';

class SupabaseActivityRepository implements ActivityRepository {
  final SupabaseClient _supabase;

  SupabaseActivityRepository(this._supabase);

  @override
  Future<List<Activity>> getTodayCareActivities(String userId) async {
    final response = await _supabase
        .from('activities')
        .select()
        .eq('is_system', true)
        .limit(4);
    
    return (response as List).map((json) => Activity.fromJson(json as Map<String, dynamic>)).toList();
  }
}
