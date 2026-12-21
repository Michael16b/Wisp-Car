import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/core/database/energy_repositories.dart';
import 'package:wisp_car/core/database/trip_repositories.dart';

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
        hasLease: const Value(true),
        leaseMonthlyPaymentCents: const Value(45900),
        leaseContractEndDate: Value(DateTime(2028, 6, 30)),
        leaseMileageLimitMeters: const Value(60000000),
        leasePenaltyCentsPerKm: const Value(120),
      ),
    );

    var vehicles = await repository.getAll();
    expect(vehicles, hasLength(1));
    expect(vehicles.single.name, 'Citroën ë-C3');
    expect(vehicles.single.hasLease, isTrue);
    expect(vehicles.single.leaseMonthlyPaymentCents, 45900);
    expect(vehicles.single.leaseContractEndDate, DateTime(2028, 6, 30));
    expect(vehicles.single.leaseMileageLimitMeters, 60000000);
    expect(vehicles.single.leasePenaltyCentsPerKm, 120);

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

  test('upgrades a version 1 vehicle table without losing its row', () async {
    final executor = NativeDatabase.memory(
      setup: (database) {
        database.execute(
          'CREATE TABLE vehicles (id TEXT PRIMARY KEY, name TEXT NOT NULL, energy_type TEXT NOT NULL)',
        );
        database.execute(
          "INSERT INTO vehicles (id, name, energy_type) VALUES ('old-car', 'Voiture existante', 'electric')",
        );
        database.execute('PRAGMA user_version = 1');
      },
    );
    final database = AppDatabase(executor);
    addTearDown(database.close);

    final vehicle = await database.customSelect('''
      SELECT id, name, has_lease, lease_monthly_payment_cents
      FROM vehicles WHERE id = 'old-car'
    ''').getSingle();
    expect(vehicle.read<String>('name'), 'Voiture existante');
    expect(vehicle.read<bool>('has_lease'), isFalse);
    expect(vehicle.read<int>('lease_monthly_payment_cents'), 0);
  });

  test('migration preserves starting odometer and applies recorded trips', () async {
    final executor = NativeDatabase.memory(
      setup: (database) {
        database.execute(
          'CREATE TABLE vehicles (id TEXT PRIMARY KEY, current_mileage_meters INTEGER NOT NULL)',
        );
        database.execute(
          "INSERT INTO vehicles (id, current_mileage_meters) VALUES ('old-car', 35000000)",
        );
        database.execute(
          'CREATE TABLE trips (id TEXT PRIMARY KEY, vehicle_id TEXT NOT NULL, distance_meters INTEGER NOT NULL)',
        );
        database.execute(
          "INSERT INTO trips (id, vehicle_id, distance_meters) VALUES ('saved-trip', 'old-car', 500000)",
        );
        database.execute('PRAGMA user_version = 3');
      },
    );
    final database = AppDatabase(executor);
    addTearDown(database.close);

    final vehicle = await database
        .customSelect(
          'SELECT current_mileage_meters, odometer_offset_meters FROM vehicles WHERE id = ?',
          variables: [Variable.withString('old-car')],
        )
        .getSingle();
    expect(vehicle.read<int>('odometer_offset_meters'), 35000000);
    expect(vehicle.read<int>('current_mileage_meters'), 35500000);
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

  test('stores a charging session with its energy and paid amount', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await VehicleRepository(database).insert(
      VehiclesCompanion.insert(
        id: 'energy-car',
        name: 'Megane',
        energyType: 'electric',
      ),
    );
    final repository = ChargingRepository(database);
    await repository.insert(
      ChargingSessionsCompanion.insert(
        id: 'charge-1',
        vehicleId: 'energy-car',
        sessionDate: DateTime(2026, 12, 20),
        energyWh: const Value(22500),
        amountPaidCents: const Value(840),
      ),
    );
    final sessions = await database.select(database.chargingSessions).get();
    expect(sessions.single.energyWh, 22500);
    expect(sessions.single.amountPaidCents, 840);
  });

  test(
    'stores every connector type configured for a charging station',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);

      await database
          .into(database.stations)
          .insert(
            StationsCompanion.insert(
              id: 'home-station',
              name: 'Borne maison',
              stationType: const Value('Type 2, CCS Combo 2'),
            ),
          );

      final station = await database.select(database.stations).getSingle();
      expect(station.stationType, 'Type 2, CCS Combo 2');
    },
  );

  test(
    'stores per-vehicle settings and route type on recorded trips',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final vehicles = VehicleRepository(database);
      await vehicles.insert(
        VehiclesCompanion.insert(
          id: 'profile-car',
          name: 'Voiture suivie',
          energyType: 'electric',
          currentBatteryPermille: const Value(730),
          professionalUse: const Value(true),
        ),
      );
      final tripRepository = TripRepository(database);
      await tripRepository.insert(
        TripsCompanion.insert(
          id: 'highway-trip',
          vehicleId: 'profile-car',
          tripDate: DateTime(2026, 12, 21),
          distanceMeters: 120000,
          tripType: const Value('professional'),
          roadType: const Value('highway'),
        ),
      );

      final vehicle = (await vehicles.getAll()).single;
      final trip = (await database.select(database.trips).get()).single;
      expect(vehicle.professionalUse, isTrue);
      expect(vehicle.currentBatteryPermille, 730);
      expect(trip.roadType, 'highway');
    },
  );

  test(
    'actual trip distances update vehicle odometer on add, edit and delete',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final vehicles = VehicleRepository(database);
      final trips = TripRepository(database);
      await vehicles.insert(
        VehiclesCompanion.insert(
          id: 'odometer-car',
          name: 'Voiture compteur',
          energyType: 'electric',
          currentMileageMeters: const Value(35000000),
        ),
      );

      final trip = TripsCompanion.insert(
        id: 'odometer-trip',
        vehicleId: 'odometer-car',
        tripDate: DateTime(2026, 12, 21),
        distanceMeters: 500000,
      );
      await trips.insert(trip);
      expect((await vehicles.getAll()).single.currentMileageMeters, 35500000);

      await trips.updateById(
        'odometer-trip',
        const TripsCompanion(distanceMeters: Value(750000)),
      );
      expect((await vehicles.getAll()).single.currentMileageMeters, 35750000);

      await trips.deleteById('odometer-trip');
      expect((await vehicles.getAll()).single.currentMileageMeters, 35000000);
    },
  );

  test(
    'manual odometer correction becomes the base for future trip totals',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final vehicles = VehicleRepository(database);
      final trips = TripRepository(database);
      await vehicles.insert(
        VehiclesCompanion.insert(
          id: 'corrected-car',
          name: 'Compteur corrigé',
          energyType: 'electric',
          currentMileageMeters: const Value(35000000),
        ),
      );
      await trips.insert(
        TripsCompanion.insert(
          id: 'old-trip',
          vehicleId: 'corrected-car',
          tripDate: DateTime(2026, 12, 21),
          distanceMeters: 500000,
        ),
      );
      await vehicles.updateById(
        'corrected-car',
        const VehiclesCompanion(currentMileageMeters: Value(36000000)),
      );

      await trips.insert(
        TripsCompanion.insert(
          id: 'new-trip',
          vehicleId: 'corrected-car',
          tripDate: DateTime(2026, 12, 22),
          distanceMeters: 250000,
        ),
      );

      expect((await vehicles.getAll()).single.currentMileageMeters, 36250000);
    },
  );
}
