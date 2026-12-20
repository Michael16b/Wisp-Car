import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/mileage/domain/mileage_calculator.dart';

void main() {
  const calculator = MileageCalculator();

  test('zero and manual distances', () {
    expect(
      calculator
          .calculate(
            const MileageCalculationInput(
              distanceMeters: 0,
              kind: MileageScaleKind.manual,
              fixedAmountCents: 250,
            ),
          )
          .amountCents,
      250,
    );

    expect(
      () => calculator.calculate(
        const MileageCalculationInput(
          distanceMeters: -1,
          kind: MileageScaleKind.manual,
        ),
      ),
      throwsArgumentError,
    );
  });

  test('manual fixed and unit rate round to cents', () {
    final result = calculator.calculate(
      const MileageCalculationInput(
        distanceMeters: 10000,
        kind: MileageScaleKind.manual,
        fixedAmountCents: 500,
        rateMicroEurosPerKm: 500000,
      ),
    );

    expect(result.amountCents, 1000);
  });

  test('company brackets cover boundaries and add fixed amount', () {
    final result = calculator.calculate(
      const MileageCalculationInput(
        distanceMeters: 15000,
        kind: MileageScaleKind.company,
        fixedAmountCents: 300,
        brackets: [
          MileageBracket(
            lowerMeters: 0,
            upperMeters: 10000,
            rateMicroEurosPerKm: 400000,
          ),
          MileageBracket(
            lowerMeters: 10000,
            upperMeters: 20000,
            rateMicroEurosPerKm: 300000,
          ),
        ],
      ),
    );

    expect(result.amountCents, 850);
  });

  test('maximum amount is an absolute cap', () {
    final result = calculator.calculate(
      const MileageCalculationInput(
        distanceMeters: 100000,
        kind: MileageScaleKind.company,
        rateMicroEurosPerKm: 1000000,
        maximumAmountCents: 8000,
      ),
    );

    expect(result.amountCents, 8000);
  });

  test('distance rounding half cent rounds upward', () {
    final result = calculator.calculate(
      const MileageCalculationInput(
        distanceMeters: 1000,
        kind: MileageScaleKind.manual,
        rateMicroEurosPerKm: 505000,
      ),
    );

    expect(result.amountCents, 51);
  });

  test('custom annual mileage tiers are progressive across trips', () {
    final firstTrip = calculator.calculateProgressiveMileageCents(
      brackets: const [
        MileageBracket(
          lowerMeters: 0,
          upperMeters: 5000000,
          rateMicroEurosPerKm: 600000,
        ),
        MileageBracket(lowerMeters: 5000000, rateMicroEurosPerKm: 300000),
      ],
      previousAnnualMeters: 4900000,
      tripMeters: 300000,
    );

    // 100 km at €0.60, then 200 km at €0.30.
    expect(firstTrip, 12000);
  });
}
