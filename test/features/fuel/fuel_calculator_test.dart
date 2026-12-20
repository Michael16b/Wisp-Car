import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/fuel/domain/fuel_calculator.dart';

void main() {
  const calculator = FuelCalculator();

  test('computes fuel cost and cost per kilometer', () {
    final result = calculator.calculate(
      quantityMl: 50000,
      unitPriceMicroEurosPerLiter: 1800000,
      distanceMeters: 500000,
    );

    expect(result.costCents, 9000);
    expect(result.costPerKmCents, 18);
  });

  test('rejects negative quantity', () {
    expect(
      () => calculator.calculate(
        quantityMl: -1,
        unitPriceMicroEurosPerLiter: 1800000,
        distanceMeters: 500000,
      ),
      throwsArgumentError,
    );
  });
}
