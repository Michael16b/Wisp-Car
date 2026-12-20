class FuelCalculationResult {
  const FuelCalculationResult({
    required this.costCents,
    required this.costPerKmCents,
  });

  final int costCents;
  final int costPerKmCents;
}

class FuelCalculator {
  const FuelCalculator();

  FuelCalculationResult calculate({
    required int quantityMl,
    required int unitPriceMicroEurosPerLiter,
    required int distanceMeters,
  }) {
    if (quantityMl < 0 || unitPriceMicroEurosPerLiter < 0) {
      throw ArgumentError('Quantité ou tarif invalide');
    }
    if (distanceMeters < 0) {
      throw ArgumentError.value(
        distanceMeters,
        'distanceMeters',
        'Doit être positive ou nulle',
      );
    }

    final totalNumerator = quantityMl * unitPriceMicroEurosPerLiter;
    final costCents = _round(totalNumerator, 10000000);

    if (distanceMeters == 0) {
      return FuelCalculationResult(costCents: costCents, costPerKmCents: 0);
    }

    final perKmNumerator = costCents * 1000;
    final costPerKmCents = _round(perKmNumerator, distanceMeters);

    return FuelCalculationResult(
      costCents: costCents,
      costPerKmCents: costPerKmCents,
    );
  }

  int _round(int numerator, int denominator) {
    final quotient = numerator ~/ denominator;
    final remainder = numerator % denominator;
    return remainder >= denominator ~/ 2 ? quotient + 1 : quotient;
  }
}
