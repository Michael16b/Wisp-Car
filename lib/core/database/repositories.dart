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

  Future<int> insert(VehiclesCompanion companion) {
    return database.into(database.vehicles).insert(companion);
  }

  Future<bool> update(VehiclesCompanion companion) {
    return database.update(database.vehicles).replace(companion);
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
