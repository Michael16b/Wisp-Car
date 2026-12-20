import 'package:drift/drift.dart';

import 'app_database.dart';

class OperatorRepository {
  OperatorRepository(this.database);
  final AppDatabase database;

  Stream<List<Operator>> watchAll() {
    final query = database.select(database.operators)
      ..orderBy([(table) => OrderingTerm.asc(table.name)]);
    return query.watch();
  }

  Future<int> insert(OperatorsCompanion companion) {
    return database.into(database.operators).insert(companion);
  }
}

class StationRepository {
  StationRepository(this.database);
  final AppDatabase database;

  Stream<List<Station>> watchAll() {
    final query = database.select(database.stations)
      ..orderBy([(table) => OrderingTerm.asc(table.name)]);
    return query.watch();
  }

  Future<int> insert(StationsCompanion companion) {
    return database.into(database.stations).insert(companion);
  }

  Future<int> updateById(String id, StationsCompanion companion) {
    return (database.update(
      database.stations,
    )..where((table) => table.id.equals(id))).write(companion);
  }
}

class TariffRepository {
  TariffRepository(this.database);
  final AppDatabase database;

  Stream<List<Tariff>> watchForStation(String stationId) {
    final query = database.select(database.tariffs)
      ..where((table) => table.stationId.equals(stationId))
      ..orderBy([(table) => OrderingTerm.desc(table.validFrom)]);
    return query.watch();
  }

  Future<int> insert(TariffsCompanion companion) {
    return database.into(database.tariffs).insert(companion);
  }
}

class ChargingRepository {
  ChargingRepository(this.database);
  final AppDatabase database;

  Stream<List<ChargingSession>> watchAll() {
    final query = database.select(database.chargingSessions)
      ..orderBy([(table) => OrderingTerm.desc(table.sessionDate)]);
    return query.watch();
  }

  Future<int> insert(ChargingSessionsCompanion companion) {
    return database.into(database.chargingSessions).insert(companion);
  }

  Future<int> deleteById(String id) {
    return (database.delete(
      database.chargingSessions,
    )..where((table) => table.id.equals(id))).go();
  }
}

class FuelSessionRepository {
  FuelSessionRepository(this.database);
  final AppDatabase database;

  Stream<List<FuelSession>> watchAll() {
    final query = database.select(database.fuelSessions)
      ..orderBy([(table) => OrderingTerm.desc(table.sessionDate)]);
    return query.watch();
  }

  Future<int> insert(FuelSessionsCompanion companion) {
    return database.into(database.fuelSessions).insert(companion);
  }

  Future<int> deleteById(String id) {
    return (database.delete(
      database.fuelSessions,
    )..where((table) => table.id.equals(id))).go();
  }
}
