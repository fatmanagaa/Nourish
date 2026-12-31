import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:logging/logging.dart';
import 'package:nourish/features/home/data/dbo/water_intake_dbo.dart';
import 'package:nourish/core/utils/hive_db_provider.dart';
import '../data_source/water_intake_data_source.dart';

class WaterIntakeDataSourceImpl implements WaterIntakeDataSource {
  final log = Logger('WaterIntakeDataSource');
  final HiveDBProvider _db;

  WaterIntakeDataSourceImpl(this._db);

  Box<WaterIntakeDBO> get _waterIntakeBox => _db.waterIntakeBox;

  @override
  Future<void> addEntry(WaterIntakeDBO entry) async {
    log.fine('Adding water intake ${entry.amountMl} ml at ${entry.dateTime}');
    await _waterIntakeBox.put(entry.id, entry);
  }

  @override
  Future<void> addAllEntries(List<WaterIntakeDBO> entries) async {
    log.fine('Adding ${entries.length} water intake entries');
    await _waterIntakeBox.putAll({
      for (final entry in entries) entry.id: entry,
    });
  }

  @override
  Future<List<WaterIntakeDBO>> allEntries() async {
    return _waterIntakeBox.values.toList();
  }

  @override
  Future<List<WaterIntakeDBO>> entriesInRange(
      DateTime from,
      DateTime to,
      ) async {
    return _waterIntakeBox.values
        .where(
          (entry) =>
      !entry.dateTime.isBefore(from) && entry.dateTime.isBefore(to),
    )
        .toList();
  }

  @override
  Future<WaterIntakeDBO?> getEntry(String id) async {
    return _waterIntakeBox.get(id);
  }

  @override
  Future<void> deleteEntry(String id) async {
    log.fine('Deleting water intake entry $id');
    await _waterIntakeBox.delete(id);
  }
}