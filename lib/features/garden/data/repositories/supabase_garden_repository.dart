import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/plant.dart';
import '../../domain/repositories/garden_repository.dart';

class SupabaseGardenRepository implements GardenRepository {
  final SupabaseClient _supabase;

  SupabaseGardenRepository(this._supabase);

  @override
  Future<List<Plant>> getUserPlants(String userId) async {
    final response = await _supabase
        .from('plants')
        .select()
        .eq('user_id', userId);
    
    return (response as List).map((json) => Plant.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Stream<List<Plant>> watchUserPlants(String userId) {
    return _supabase
        .from('plants')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .map((data) => data.map((json) => Plant.fromJson(json as Map<String, dynamic>)).toList());
  }

  @override
  Future<void> waterPlant(String plantId) async {
    await _supabase
        .from('plants')
        .update({'last_watered': DateTime.now().toIso8601String()})
        .eq('id', plantId);
  }
}
