import '../entities/check_in.dart';

abstract class CheckInRepository {
  Future<void> saveCheckIn(CheckIn checkIn);
  Future<CheckIn?> getTodayCheckIn(String userId);
}
