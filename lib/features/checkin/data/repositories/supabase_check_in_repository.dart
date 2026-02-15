import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/check_in.dart';
import '../../domain/repositories/check_in_repository.dart';

class SupabaseCheckInRepository implements CheckInRepository {
  final SupabaseClient _supabase;

  SupabaseCheckInRepository(this._supabase);

  @override
  Future<void> saveCheckIn(CheckIn checkIn) async {
    final data = checkIn.toJson();
    // Remove ID if it's new, let database generate it
    if (checkIn.id.isEmpty) {
      data.remove('id');
    }
    
    await _supabase.from('checkins').upsert(data);
  }

  @override
  Future<CheckIn?> getTodayCheckIn(String userId) async {
    final now = DateTime.now();
    final today = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    
    final response = await _supabase
        .from('checkins')
        .select()
        .eq('user_id', userId)
        .eq('date', today)
        .maybeSingle();

    if (response == null) return null;
    return CheckIn.fromJson(response as Map<String, dynamic>);
  }
}
