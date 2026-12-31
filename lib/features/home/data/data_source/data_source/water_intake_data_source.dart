import 'package:nourish/features/home/data/dbo/water_intake_dbo.dart';

/// Stores water intake entries — one row per sip. We hold every entry rather
/// than coalescing to a daily total so the "undo last" affordance can roll a
/// single mistap back without throwing away the rest of the day's log, and
/// so a future "graph of hydration through the day" view is cheap to add.
abstract interface class WaterIntakeDataSource {
  Future<void> addEntry(WaterIntakeDBO entry);
  Future<void> addAllEntries(List<WaterIntakeDBO> entries);
  Future<List<WaterIntakeDBO>> allEntries();
  Future<List<WaterIntakeDBO>> entriesInRange(DateTime from, DateTime to);
  Future<WaterIntakeDBO?> getEntry(String id);
  Future<void> deleteEntry(String id);
}