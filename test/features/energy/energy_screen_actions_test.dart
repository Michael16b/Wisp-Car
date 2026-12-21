import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/energy/presentation/energy_screen.dart';

void main() {
  testWidgets('energy and trip actions are aligned at the bottom', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await VehicleRepository(database).insert(
      VehiclesCompanion.insert(
        id: 'energy-car',
        name: 'Citroën ë-C3',
        energyType: 'electric',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const MaterialApp(home: EnergyScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    final energyButton = find.byKey(const ValueKey('add-energy-button'));
    final tripButton = find.byKey(const ValueKey('new-trip-button'));
    expect(energyButton, findsOneWidget);
    expect(tripButton, findsOneWidget);
    expect(
      (tester.getCenter(energyButton).dy - tester.getCenter(tripButton).dy)
          .abs(),
      lessThan(1),
    );

    await tester.tap(energyButton);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Ajouter une recharge'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
