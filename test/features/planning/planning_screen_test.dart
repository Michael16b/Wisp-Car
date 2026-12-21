import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/energy/presentation/energy_providers.dart';
import 'package:wisp_car/features/planning/presentation/planning_screen.dart';
import 'package:wisp_car/features/trips/presentation/trips_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_providers.dart';

void main() {
  setUpAll(() => initializeDateFormatting('fr_FR'));

  testWidgets('calendar can add a planned trip and a garage stop', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    await VehicleRepository(database).insert(
      VehiclesCompanion.insert(
        id: 'planner-vehicle',
        name: 'Citroën ë-C3',
        brand: const Value('Citroën'),
        model: const Value('ë-C3'),
        energyType: 'electric',
        referenceConsumptionWhPerKm: const Value(150),
      ),
    );
    final savedVehicle = await VehicleRepository(database).getAll();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          activeVehiclesProvider.overrideWith(
            (ref) => Stream.value(savedVehicle),
          ),
          tripsProvider.overrideWith((ref) => Stream.value(<Trip>[])),
          chargingSessionsProvider.overrideWith(
            (ref) => Stream.value(<ChargingSession>[]),
          ),
          fuelSessionsProvider.overrideWith(
            (ref) => Stream.value(<FuelSession>[]),
          ),
        ],
        child: const MaterialApp(home: PlanningScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Planning'), findsOneWidget);
    expect(find.byKey(ValueKey('planning-day-${now.day}')), findsOneWidget);
    await tester.tap(find.byTooltip('Planifier un trajet'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('planned-trip-recurrence')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chaque semaine').last);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('planned-trip-repeat-until')),
      findsOneWidget,
    );
    await tester.enterText(
      find.byKey(const ValueKey('planned-trip-distance')),
      '120',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('save-planned-trip')));
    await tester.pumpAndSettle();
    final plannedTrips =
        jsonDecode(
              (await SettingsRepository(database).getJson('planned_trips'))!,
            )
            as List;
    expect(plannedTrips.length, greaterThanOrEqualTo(8));
    expect(plannedTrips.first['distanceMeters'], 120000);
    expect(plannedTrips.first['recurrence'], 'weekly');

    await tester.tap(find.byTooltip('Planifier un passage au garage'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '120');
    await tester.tap(find.byKey(const ValueKey('save-garage-stop')));
    await tester.pumpAndSettle();
    expect(find.text('Rendez-vous au garage'), findsOneWidget);
    expect(
      await SettingsRepository(database).getJson('planned_garage_stops'),
      contains('"estimatedCostCents":12000'),
    );
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
