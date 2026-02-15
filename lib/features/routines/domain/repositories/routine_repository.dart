import '../entities/routine.dart';
import '../../../activities/domain/entities/activity_log.dart';

abstract class RoutineRepository {
  Future<List<Routine>> getUserRoutines(String userId);
  Future<void> logActivity(ActivityLog log);
}
