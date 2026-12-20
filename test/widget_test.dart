import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:wisp_car/app/app.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/features/dashboard/presentation/dashboard_screen.dart';
import 'package:wisp_car/features/energy/presentation/energy_providers.dart';
import 'package:wisp_car/features/trips/presentation/trips_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_providers.dart';

void main() {
  setUpAll(() async => initializeDateFormatting('fr_FR'));

  testWidgets('Wisp Car renders the dashboard shell', (tester) async {
    await tester.pumpWidget(const WispCarApp());
    // The dashboard contains an indeterminate loading state while the local
    // database opens. pumpAndSettle cannot finish while that indicator animates.
    await tester.pump();

    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Trajets'), findsOneWidget);
    expect(find.text('Énergie'), findsOneWidget);
  });

  testWidgets('dashboard uses the saved vehicle and its range', (tester) async {
    final now = DateTime.now();
    final vehicle = Vehicle(
      id: 'car-1',
      name: 'Ma voiture',
      brand: 'Renault',
      model: 'Megane E-Tech',
      energyType: 'electric',
      currentMileageMeters: 12340000,
      wltpRangeMeters: 410000,
      archived: false,
      createdAt: now,
      updatedAt: now,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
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
}
