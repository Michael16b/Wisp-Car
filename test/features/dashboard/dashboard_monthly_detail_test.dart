import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/energy_repositories.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/dashboard/presentation/dashboard_screen.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicle_brand_logo.dart';

void main() {
  setUpAll(() async => initializeDateFormatting('fr_FR'));

  testWidgets('monthly dashboard tiles open their itemized details', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    await VehicleRepository(database).insert(
      VehiclesCompanion.insert(
        id: 'monthly-car',
        name: 'Voiture des trajets',
        brand: const Value('Renault'),
        model: const Value('Mégane'),
        energyType: 'electric',
      ),
    );
    await database
        .into(database.trips)
        .insert(
          TripsCompanion.insert(
            id: 'monthly-trip',
            vehicleId: 'monthly-car',
            tripDate: now,
            departure: const Value('Nantes'),
            destination: const Value('Le Mans'),
            distanceMeters: 365000,
            mileageAmountCents: const Value(17200),
            reimbursedAmountCents: const Value(12000),
          ),
        );
    await ChargingRepository(database).insert(
      ChargingSessionsCompanion.insert(
        id: 'monthly-charge',
        vehicleId: 'monthly-car',
        sessionDate: now,
        energyWh: const Value(34000),
        amountPaidCents: const Value(1100),
        loyaltyValueCents: const Value(782),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const MaterialApp(home: DashboardScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.byType(VehicleBrandLogo), findsOneWidget);
    await tester.ensureVisible(
      find.byKey(const ValueKey('monthly-kilometers')),
    );

    final cases = [
      ('monthly-kilometers', 'Kilomètres parcourus'),
      ('monthly-allowances', 'Indemnités calculées'),
      ('monthly-reimbursed', 'Remboursements reçus'),
      ('monthly-energy', 'Dépenses d’énergie'),
    ];
    for (final (key, title) in cases) {
      await tester.tap(find.byKey(ValueKey(key)));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text(title), findsOneWidget);
      if (key == 'monthly-kilometers') {
        expect(find.text('Nantes → Le Mans'), findsOneWidget);
        expect(find.textContaining('Voiture des trajets'), findsOneWidget);
      }
      if (key == 'monthly-energy') {
        expect(find.textContaining('Recharge · 34.0 kWh'), findsOneWidget);
        expect(find.textContaining('cagnotte'), findsOneWidget);
      }
      Navigator.of(tester.element(find.text(title))).pop();
      await tester.pump(const Duration(milliseconds: 200));
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });
}
