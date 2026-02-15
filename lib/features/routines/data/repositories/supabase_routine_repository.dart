import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:grove/features/routines/domain/entities/routine.dart';
import 'package:grove/features/routines/domain/repositories/routine_repository.dart';
import 'package:grove/features/activities/domain/entities/activity_log.dart';

class SupabaseRoutineRepository implements RoutineRepository {
  final SupabaseClient _supabase;

  SupabaseRoutineRepository(this._supabase);

  @override
  Future<List<Routine>> getUserRoutines(String userId) async {
    final response = await _supabase
        .from('routines')
        .select('*, routine_steps(*)')
        .eq('user_id', userId);
    
    return (response as List).map((json) {
      final stepsJson = (json['routine_steps'] as List?) ?? [];
      final routineData = Map<String, dynamic>.from(json as Map);
      routineData['steps'] = stepsJson;
      return Routine.fromJson(routineData);
    }).toList();
  }

  @override
  Future<void> logActivity(ActivityLog log) async {
    final data = log.toJson();
    if (log.id.isEmpty) {
      data.remove('id');
    }
    await _supabase.from('activity_logs').insert(data);
  }
}
