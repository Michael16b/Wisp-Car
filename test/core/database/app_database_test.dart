import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/repositories.dart';

void main() {
  test('creates the schema and performs vehicle CRUD', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    final repository = VehicleRepository(database);
    await repository.insert(
      VehiclesCompanion.insert(
        id: 'vehicle-electric',
        name: 'Citroën ë-C3',
        brand: const Value('Citroën'),
        model: const Value('ë-C3'),
        year: const Value(2024),
        energyType: 'electric',
        batteryUsableWh: const Value(44000),
      ),
    );

    var vehicles = await repository.getAll();
    expect(vehicles, hasLength(1));
    expect(vehicles.single.name, 'Citroën ë-C3');

    await repository.update(
      VehiclesCompanion(
        id: const Value('vehicle-electric'),
        name: const Value('ë-C3 principale'),
        brand: const Value('Citroën'),
        model: const Value('ë-C3'),
        year: const Value(2024),
        energyType: const Value('electric'),
        batteryUsableWh: const Value(44000),
      ),
    );

    vehicles = await repository.getAll();
    expect(vehicles.single.name, 'ë-C3 principale');

    await repository.deleteById('vehicle-electric');
    expect(await repository.getAll(), isEmpty);
  });

  test('stores settings and persists a vehicle after reopening', () async {
    final directory = await Directory.systemTemp.createTemp('wisp-car-db');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}${Platform.pathSeparator}wisp.sqlite');

    final first = AppDatabase(NativeDatabase(file));
    await VehicleRepository(first).insert(
      VehiclesCompanion.insert(
        id: 'persisted-vehicle',
        name: 'Véhicule local',
        energyType: 'thermal',
      ),
    );
    await SettingsRepository(first).setJson('theme', '{"mode":"dark"}');
    await first.close();

    final reopened = AppDatabase(NativeDatabase(file));
    addTearDown(reopened.close);

    final vehicles = await VehicleRepository(reopened).getAll();
    expect(vehicles.single.id, 'persisted-vehicle');

    final theme = await SettingsRepository(reopened).getJson('theme');
    expect(theme, '{"mode":"dark"}');

    final tableCheck = await reopened
        .customSelect(
          "SELECT COUNT(*) AS count FROM sqlite_master WHERE type = 'table' AND name = 'vehicles'",
        )
        .getSingle();
    expect(tableCheck.read<int>('count'), 1);
  });
}
