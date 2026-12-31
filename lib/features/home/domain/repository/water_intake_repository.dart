import '../../data/dbo/water_intake_dbo.dart';
import '../entity/water_intake_entity.dart';

abstract interface class WaterIntakeRepository {
  Future<void> addEntry(WaterIntakeEntity entry);
  Future<void> addAllEntries(List<WaterIntakeDBO> entries);
  Future<List<WaterIntakeEntity>> getAllEntries();
  Future<List<WaterIntakeDBO>> getAllEntriesDBO();
  Future<List<WaterIntakeEntity>> getEntriesInRange(DateTime from, DateTime to);
  Future<void> deleteEntry(String id);
}