import 'package:nourish/features/home/data/data_source/data_source/water_intake_data_source.dart';
import 'package:nourish/features/home/data/dbo/water_intake_dbo.dart';
import 'package:nourish/features/home/domain/entity/water_intake_entity.dart';

import '../../domain/repository/water_intake_repository.dart';

class WaterIntakeRepositoryImpl implements WaterIntakeRepository {
  final WaterIntakeDataSource _waterIntakeDataSource;

  WaterIntakeRepositoryImpl(this._waterIntakeDataSource);

  @override
  Future<void> addEntry(WaterIntakeEntity entry) async {
    await _waterIntakeDataSource.addEntry(
      WaterIntakeDBO.fromWaterIntakeEntity(entry),
    );
  }

  @override
  Future<void> addAllEntries(List<WaterIntakeDBO> entries) async {
    await _waterIntakeDataSource.addAllEntries(entries);
  }

  @override
  Future<List<WaterIntakeEntity>> getAllEntries() async {
    final dbos = await _waterIntakeDataSource.allEntries();
    return dbos.map(WaterIntakeEntity.fromWaterIntakeDBO).toList();
  }

  @override
  Future<List<WaterIntakeDBO>> getAllEntriesDBO() async {
    return _waterIntakeDataSource.allEntries();
  }

  @override
  Future<List<WaterIntakeEntity>> getEntriesInRange(
      DateTime from,
      DateTime to,
      ) async {
    final dbos = await _waterIntakeDataSource.entriesInRange(from, to);
    return dbos.map(WaterIntakeEntity.fromWaterIntakeDBO).toList();
  }

  @override
  Future<void> deleteEntry(String id) async {
    await _waterIntakeDataSource.deleteEntry(id);
  }
}