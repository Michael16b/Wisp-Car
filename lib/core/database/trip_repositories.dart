import 'package:drift/drift.dart';

import 'app_database.dart';

class MileageRepository {
  MileageRepository(this.database);

  final AppDatabase database;

  Future<List<MileageScale>> getScales() {
    final query = database.select(database.mileageScales)
      ..orderBy([(table) => OrderingTerm.desc(table.effectiveFrom)]);
    return query.get();
  }

  Future<int> insertScale(MileageScalesCompanion companion) {
    return database.into(database.mileageScales).insert(companion);
  }

  Future<List<MileageScaleBracket>> getBrackets(String scaleId) {
    final query = database.select(database.mileageScaleBrackets)
      ..where((table) => table.scaleId.equals(scaleId))
      ..orderBy([(table) => OrderingTerm.asc(table.lowerBoundMeters)]);
    return query.get();
  }

  Future<int> insertBracket(MileageScaleBracketsCompanion companion) {
    return database.into(database.mileageScaleBrackets).insert(companion);
  }
}

class TripRepository {
  TripRepository(this.database);

  final AppDatabase database;

  Stream<List<Trip>> watchAll() {
    final query = database.select(database.trips)
      ..orderBy([(table) => OrderingTerm.desc(table.tripDate)]);
    return query.watch();
  }

  Future<int> insert(TripsCompanion companion) {
    return database.transaction(() async {
      final inserted = await database.into(database.trips).insert(companion);
      await _recalculateVehicleMileage(companion.vehicleId.value);
      return inserted;
    });
  }

  Future<int> updateById(String id, TripsCompanion companion) {
    return database.transaction(() async {
      final previous = await (database.select(
        database.trips,
      )..where((table) => table.id.equals(id))).getSingleOrNull();
      final updated = await (database.update(
        database.trips,
      )..where((table) => table.id.equals(id))).write(companion);
      if (previous != null) {
        await _recalculateVehicleMileage(previous.vehicleId);
        final nextVehicleId = companion.vehicleId.present
            ? companion.vehicleId.value
            : previous.vehicleId;
        if (nextVehicleId != previous.vehicleId) {
          await _recalculateVehicleMileage(nextVehicleId);
        }
      }
      return updated;
    });
  }

  Future<int> deleteById(String id) {
    return database.transaction(() async {
      final previous = await (database.select(
        database.trips,
      )..where((table) => table.id.equals(id))).getSingleOrNull();
      final deleted = await (database.delete(
        database.trips,
      )..where((table) => table.id.equals(id))).go();
      if (previous != null) {
        await _recalculateVehicleMileage(previous.vehicleId);
      }
      return deleted;
    });
  }

  Future<void> _recalculateVehicleMileage(String vehicleId) async {
    final vehicle = await (database.select(
      database.vehicles,
    )..where((table) => table.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null) return;
    final totals = await database
        .customSelect(
          'SELECT COALESCE(SUM(distance_meters), 0) AS total FROM trips WHERE vehicle_id = ?',
          variables: [Variable.withString(vehicleId)],
        )
        .getSingle();
    final offset = vehicle.odometerOffsetMeters ?? vehicle.currentMileageMeters;
    final currentMileageMeters = offset + totals.read<int>('total');
    await (database.update(
      database.vehicles,
    )..where((table) => table.id.equals(vehicleId))).write(
      VehiclesCompanion(
        odometerOffsetMeters: Value(offset),
        currentMileageMeters: Value(currentMileageMeters),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
