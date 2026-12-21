import 'package:drift/drift.dart';

import 'app_database.dart';

class VehicleRepository {
  VehicleRepository(this.database);

  final AppDatabase database;

  Future<List<Vehicle>> getAll({bool includeArchived = false}) {
    final query = database.select(database.vehicles)
      ..orderBy([(table) => OrderingTerm.asc(table.name)]);
    if (!includeArchived) {
      query.where((table) => table.archived.equals(false));
    }
    return query.get();
  }

  Stream<List<Vehicle>> watchAll({bool includeArchived = false}) {
    final query = database.select(database.vehicles)
      ..orderBy([(table) => OrderingTerm.asc(table.name)]);
    if (!includeArchived) {
      query.where((table) => table.archived.equals(false));
    }
    return query.watch();
  }

  Future<int> insert(VehiclesCompanion companion) {
    final initialMileage = companion.currentMileageMeters.present
        ? companion.currentMileageMeters.value
        : 0;
    final withOdometerOffset = companion.odometerOffsetMeters.present
        ? companion
        : companion.copyWith(odometerOffsetMeters: Value(initialMileage));
    return database.into(database.vehicles).insert(withOdometerOffset);
  }

  Future<bool> update(VehiclesCompanion companion) async {
    if (!companion.id.present) return false;
    return await updateById(companion.id.value, companion) > 0;
  }

  Future<int> updateById(String id, VehiclesCompanion companion) async {
    var update = companion;
    if (companion.currentMileageMeters.present) {
      final totalTrips = await database
          .customSelect(
            'SELECT COALESCE(SUM(distance_meters), 0) AS total FROM trips WHERE vehicle_id = ?',
            variables: [Variable.withString(id)],
          )
          .getSingle();
      update = companion.copyWith(
        odometerOffsetMeters: Value(
          companion.currentMileageMeters.value - totalTrips.read<int>('total'),
        ),
      );
    }
    return (database.update(
      database.vehicles,
    )..where((table) => table.id.equals(id))).write(update);
  }

  Future<int> setArchived(String id, bool archived) {
    return updateById(
      id,
      VehiclesCompanion(
        archived: Value(archived),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> deleteById(String id) {
    return (database.delete(
      database.vehicles,
    )..where((table) => table.id.equals(id))).go();
  }
}

class SettingsRepository {
  SettingsRepository(this.database);

  final AppDatabase database;

  Future<String?> getJson(String key) async {
    final row = await (database.select(
      database.settings,
    )..where((table) => table.key.equals(key))).getSingleOrNull();
    return row?.valueJson;
  }

  Future<void> setJson(String key, String valueJson) {
    return database
        .into(database.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(key: key, valueJson: Value(valueJson)),
        );
  }
}
