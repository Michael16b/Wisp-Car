class ChargingCalculationInput {
  const ChargingCalculationInput({
    required this.energyWh,
    required this.priceMicroEurosPerKwh,
    this.sessionFeeCents = 0,
    this.actualAmountCents,
    this.cashbackMicroEurosPerKwh = 0,
  });

  final int energyWh;
  final int priceMicroEurosPerKwh;
  final int sessionFeeCents;
  final int? actualAmountCents;
  final int cashbackMicroEurosPerKwh;
}

class ChargingCalculationResult {
  const ChargingCalculationResult({
    required this.estimatedAmountCents,
    required this.amountPaidCents,
    required this.cashbackCents,
    required this.netEconomicCostCents,
  });

  final int estimatedAmountCents;
  final int amountPaidCents;
  final int cashbackCents;
  final int netEconomicCostCents;
}

class ChargingCalculator {
  const ChargingCalculator();

  ChargingCalculationResult calculate(ChargingCalculationInput input) {
    if (input.energyWh < 0) {
      throw ArgumentError.value(
        input.energyWh,
        'energyWh',
        'Doit être positive ou nulle',
      );
    }

    final energyCostCents = _roundHalfUp(
      input.energyWh * input.priceMicroEurosPerKwh,
      10000000,
    );
    final estimatedAmountCents = energyCostCents + input.sessionFeeCents;
    final amountPaidCents = input.actualAmountCents ?? estimatedAmountCents;
    final cashbackCents = _roundHalfUp(
      input.energyWh * input.cashbackMicroEurosPerKwh,
      10000000,
    );

    return ChargingCalculationResult(
      estimatedAmountCents: estimatedAmountCents,
      amountPaidCents: amountPaidCents,
      cashbackCents: cashbackCents,
      netEconomicCostCents: amountPaidCents - cashbackCents,
    );
  }

  int estimateEnergyWh({
    required int usableBatteryWh,
    required int startPermille,
    required int endPermille,
  }) {
    if (usableBatteryWh < 0 ||
        startPermille < 0 ||
        endPermille < startPermille ||
        endPermille > 1000) {
      throw ArgumentError('Niveaux de batterie invalides');
    }
    return usableBatteryWh * (endPermille - startPermille) ~/ 1000;
  }

  int _roundHalfUp(int numerator, int denominator) {
    if (numerator == 0) return 0;
    final quotient = numerator ~/ denominator;
    final remainder = numerator % denominator;
    return remainder >= denominator ~/ 2 ? quotient + 1 : quotient;
  }
}
