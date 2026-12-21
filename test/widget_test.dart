import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:intl/date_symbol_data_local.dart';

import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/features/dashboard/presentation/dashboard_screen.dart';
import 'package:wisp_car/features/energy/presentation/energy_providers.dart';
import 'package:wisp_car/features/trips/presentation/trips_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicle_form_screen.dart';
import 'package:wisp_car/features/trips/presentation/trip_form_screen.dart';

void main() {
  setUpAll(() async => initializeDateFormatting('fr_FR'));

  testWidgets('Wisp Car renders the dashboard shell', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeVehiclesProvider.overrideWith((ref) => Stream.value([])),
          tripsProvider.overrideWith((ref) => Stream.value(<Trip>[])),
          chargingSessionsProvider.overrideWith(
            (ref) => Stream.value(<ChargingSession>[]),
          ),
          fuelSessionsProvider.overrideWith(
            (ref) => Stream.value(<FuelSession>[]),
          ),
        ],
        child: const MaterialApp(home: DashboardScreen()),
      ),
    );
    // The dashboard contains an indeterminate loading state while the local
    // database opens. pumpAndSettle cannot finish while that indicator animates.
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('CONFIGURATION DE VOTRE ESPACE'), findsOneWidget);
    expect(find.text('Configurer mon espace'), findsOneWidget);
  });

  testWidgets('dashboard uses the saved vehicle and its range', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    final vehicle = Vehicle(
      id: 'car-1',
      name: 'Ma voiture',
      brand: 'Renault',
      model: 'Megane E-Tech',
      energyType: 'electric',
      currentMileageMeters: 12340000,
      professionalUse: true,
      wltpRangeMeters: 410000,
      hasLease: false,
      leaseMonthlyPaymentCents: 0,
      archived: false,
      createdAt: now,
      updatedAt: now,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          activeVehiclesProvider.overrideWith((ref) => Stream.value([vehicle])),
          tripsProvider.overrideWith((ref) => Stream.value(<Trip>[])),
          chargingSessionsProvider.overrideWith(
            (ref) => Stream.value(<ChargingSession>[]),
          ),
          fuelSessionsProvider.overrideWith(
            (ref) => Stream.value(<FuelSession>[]),
          ),
        ],
        child: const MaterialApp(home: DashboardScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('Renault Megane E-Tech'), findsOneWidget);
    expect(find.text('410 km'), findsOneWidget);
  });

  testWidgets('vehicle setup advances through its three steps', (tester) async {
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: VehicleFormScreen(experimentalManual: true)),
      ),
    );
    expect(find.text('Étape 1 sur 3'), findsOneWidget);
    final nextAction = find.byKey(
      const ValueKey('vehicle-form-primary-action'),
    );
    await tester.tap(nextAction);
    await tester.pump();
    expect(find.text('Étape 2 sur 3'), findsOneWidget);
    await tester.tap(nextAction);
    await tester.pump();
    expect(find.text('Étape 3 sur 3'), findsOneWidget);
    expect(find.text('Créer le véhicule'), findsOneWidget);
  });

  testWidgets('editing a trip tolerates duplicate and archived vehicle rows', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    await database
        .into(database.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'vehicle-archived',
            name: 'Citroën ë-C3',
            energyType: 'electric',
            archived: const Value(true),
          ),
        );
    await database
        .into(database.trips)
        .insert(
          TripsCompanion.insert(
            id: 'trip-edit',
            vehicleId: 'vehicle-archived',
            tripDate: now,
            distanceMeters: 12000,
          ),
        );
    final trip = await (database.select(database.trips)..limit(1)).getSingle();
    final archived = await (database.select(
      database.vehicles,
    )..limit(1)).getSingle();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          activeVehiclesProvider.overrideWith(
            (ref) => Stream.value([archived, archived]),
          ),
          allVehiclesProvider.overrideWith(
            (ref) => Stream.value([archived, archived]),
          ),
        ],
        child: MaterialApp(home: TripFormScreen(trip: trip)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(tester.takeException(), isNull);
    expect(find.text('Citroën ë-C3'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
