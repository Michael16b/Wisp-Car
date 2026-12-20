import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/mileage/domain/french_mileage_scale.dart';

void main() {
  group('FrenchMileageScale', () {
    test('applies the official 3 CV thermal coefficient', () {
      expect(
        FrenchMileageScale.reimbursementCents(
          yearToDateKm: 0,
          tripKm: 100,
          fiscalPower: 3,
          energyType: 'thermal',
        ),
        5290,
      );
    });

    test('applies the 20 percent uplift to an electric vehicle', () {
      expect(
        FrenchMileageScale.reimbursementCents(
          yearToDateKm: 0,
          tripKm: 100,
          fiscalPower: 3,
          energyType: 'electric',
        ),
        6350,
      );
    });

    test('uses the annual cumulative bracket when a trip crosses 5000 km', () {
      expect(
        FrenchMileageScale.reimbursementCents(
          yearToDateKm: 5000,
          tripKm: 100,
          fiscalPower: 3,
          energyType: 'thermal',
        ),
        3160,
      );
    });
  });
}
