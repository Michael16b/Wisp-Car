import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/features/trips/presentation/trip_form_screen.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_providers.dart';

void main() {
  testWidgets('trip form exposes road profile and a dated return trip', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    final car = Vehicle(
      id: 'car-ui',
      name: 'Citroën ë-C3',
      brand: 'Citroën',
      model: 'ë-C3',
      energyType: 'electric',
      currentMileageMeters: 120000,
      professionalUse: true,
      referenceConsumptionWhPerKm: 138,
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
          activeVehiclesProvider.overrideWith((ref) => Stream.value([car])),
          allVehiclesProvider.overrideWith((ref) => Stream.value([car])),
        ],
        child: const MaterialApp(home: TripFormScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byKey(const ValueKey('trip-road-type')), findsOneWidget);
    expect(find.text('Type de route pour la consommation'), findsOneWidget);
    expect(find.byKey(const ValueKey('trip-add-return')), findsOneWidget);

    await tester.ensureVisible(find.byKey(const ValueKey('trip-add-return')));
    await tester.tap(find.byKey(const ValueKey('trip-add-return')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('trip-return-date')), findsOneWidget);
    expect(find.textContaining('Retour le '), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
