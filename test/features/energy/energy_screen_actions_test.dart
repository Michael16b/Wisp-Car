import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/energy/presentation/energy_screen.dart';

void main() {
  testWidgets('one animated action button reveals energy and trip choices', (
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

    final menuButton = find.byKey(const ValueKey('add-actions-menu'));
    expect(menuButton, findsOneWidget);
    expect(find.byKey(const ValueKey('add-energy-button')), findsNothing);
    expect(find.byKey(const ValueKey('new-trip-button')), findsNothing);

    await tester.tap(menuButton);
    await tester.pumpAndSettle();
    final energyButton = find.byKey(const ValueKey('add-energy-button'));
    expect(energyButton, findsOneWidget);
    expect(find.byKey(const ValueKey('new-trip-button')), findsOneWidget);
    await tester.ensureVisible(energyButton);
    await tester.tap(energyButton);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Ajouter une recharge'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
