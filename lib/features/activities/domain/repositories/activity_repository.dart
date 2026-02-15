import 'package:grove/features/activities/domain/entities/activity.dart';

abstract class ActivityRepository {
  Future<List<Activity>> getTodayCareActivities(String userId);
}
