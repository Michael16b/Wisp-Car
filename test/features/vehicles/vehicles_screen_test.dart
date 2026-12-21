import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicle_brand_logo.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_providers.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicles_screen.dart';

void main() {
  testWidgets('garage saves professional use and current battery level', (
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
        id: 'garage-car',
        name: 'Citroën ë-C3',
        brand: const Value('Citroën'),
        model: const Value('ë-C3'),
        energyType: 'electric',
        currentMileageMeters: const Value(35000000),
        referenceConsumptionWhPerKm: const Value(138),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          vehicleImageProvider.overrideWith((ref, query) async => null),
        ],
        child: const MaterialApp(home: VehiclesScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(VehicleBrandLogo), findsOneWidget);
    expect(find.text('Citroën ë-C3'), findsWidgets);
    expect(find.text('Usage professionnel'), findsOneWidget);
    await tester.ensureVisible(find.text('Usage professionnel'));
    await tester.tap(find.byType(Switch).first);
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      (await VehicleRepository(database).getAll()).single.professionalUse,
      isTrue,
    );

    await tester.ensureVisible(find.text('À renseigner'));
    await tester.tap(find.text('À renseigner'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Batterie actuelle'), findsOneWidget);
    await tester.tap(find.text('Enregistrer'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      (await VehicleRepository(
        database,
      ).getAll()).single.currentBatteryPermille,
      800,
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
