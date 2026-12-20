import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/charging/domain/charging_calculator.dart';

void main() {
  const calculator = ChargingCalculator();

  test('26.4 kWh at 0.17 euro includes no hidden fee', () {
    final result = calculator.calculate(
      const ChargingCalculationInput(
        energyWh: 26400,
        priceMicroEurosPerKwh: 170000,
      ),
    );

    expect(result.estimatedAmountCents, 449);
  });

  test('real amount paid has priority over estimate', () {
    final result = calculator.calculate(
      const ChargingCalculationInput(
        energyWh: 26400,
        priceMicroEurosPerKwh: 320000,
        actualAmountCents: 845,
        cashbackMicroEurosPerKwh: 230000,
      ),
    );

    expect(result.amountPaidCents, 845);
    expect(result.cashbackCents, 607);
    expect(result.netEconomicCostCents, 238);
  });

  test('SOC estimate uses usable battery capacity', () {
    final energy = calculator.estimateEnergyWh(
      usableBatteryWh: 44000,
      startPermille: 200,
      endPermille: 800,
    );

    expect(energy, 26400);
  });

  test('invalid negative energy is rejected', () {
    expect(
      () => calculator.calculate(
        const ChargingCalculationInput(
          energyWh: -1,
          priceMicroEurosPerKwh: 170000,
        ),
      ),
      throwsArgumentError,
    );
  });
}
