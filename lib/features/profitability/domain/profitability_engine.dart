class ProfitabilityInput {
  const ProfitabilityInput({
    required this.reimbursedIkCents,
    required this.paidEnergyCents,
    required this.loyaltyAcquiredCents,
    required this.usedLoyaltyCents,
    required this.directVehicleCostsCents,
    required this.completeVehicleCostsCents,
  });

  final int reimbursedIkCents;
  final int paidEnergyCents;
  final int loyaltyAcquiredCents;
  final int usedLoyaltyCents;
  final int directVehicleCostsCents;
  final int completeVehicleCostsCents;
}

class ProfitabilityResult {
  const ProfitabilityResult({
    required this.cashFlowCents,
    required this.netEconomicCents,
    required this.completeEconomicCents,
  });

  final int cashFlowCents;
  final int netEconomicCents;
  final int completeEconomicCents;
}

class ProfitabilityEngine {
  const ProfitabilityEngine();

  ProfitabilityResult calculate(ProfitabilityInput input) {
    for (final amount in [
      input.reimbursedIkCents,
      input.paidEnergyCents,
      input.loyaltyAcquiredCents,
      input.usedLoyaltyCents,
      input.directVehicleCostsCents,
      input.completeVehicleCostsCents,
    ]) {
      if (amount < 0) {
        throw ArgumentError.value(
          amount,
          'amount',
          'Les montants doivent être positifs ou nuls',
        );
      }
    }

    final cashFlowCents = input.reimbursedIkCents - input.paidEnergyCents;
    final netEconomicCents =
        input.reimbursedIkCents -
        input.paidEnergyCents +
        input.loyaltyAcquiredCents -
        input.usedLoyaltyCents;
    final completeEconomicCents =
        input.reimbursedIkCents - input.completeVehicleCostsCents;

    return ProfitabilityResult(
      cashFlowCents: cashFlowCents,
      netEconomicCents: netEconomicCents,
      completeEconomicCents: completeEconomicCents,
    );
  }
}
