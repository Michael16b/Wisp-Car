import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/vehicles/presentation/vehicle_form_screen.dart';

void main() {
  const brands = [
    'Abarth',
    'Alfa Romeo',
    'Alpine',
    'Audi',
    'BMW',
    'Citroën',
    'Dacia',
    'Ford',
    'Hyundai',
    'Kia',
    'Renault',
    'Volkswagen',
  ];

  testWidgets('brand grid adapts from phone to desktop without overflow', (
    tester,
  ) async {
    var selected = '';
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    Widget app() => MaterialApp(
      home: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            VehicleBrandGrid(
              brands: brands,
              onSelected: (brand) => selected = brand,
              logoBuilder: (brand) => CircleAvatar(child: Text(brand[0])),
            ),
          ],
        ),
      ),
    );

    await tester.pumpWidget(app());
    expect(find.byKey(const ValueKey('vehicle-brand-citroen')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('vehicle-brand-citroen')));
    expect(selected, 'Citroën');
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(1440, 900);
    await tester.pumpWidget(app());
    expect(
      find.byKey(const ValueKey('vehicle-brand-volkswagen')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
