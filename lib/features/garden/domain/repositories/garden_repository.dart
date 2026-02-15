import 'package:grove/features/garden/domain/entities/plant.dart';

abstract class GardenRepository {
  Future<List<Plant>> getUserPlants(String userId);
  Stream<List<Plant>> watchUserPlants(String userId);
  Future<void> waterPlant(String plantId);
}
