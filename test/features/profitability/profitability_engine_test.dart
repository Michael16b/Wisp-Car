import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/profitability/domain/profitability_engine.dart';

void main() {
  const engine = ProfitabilityEngine();

  test(
    'keeps cash-flow, net-economic and complete-economic results separate',
    () {
      final result = engine.calculate(
        ProfitabilityInput(
          reimbursedIkCents: 10000,
          paidEnergyCents: 2500,
          loyaltyAcquiredCents: 800,
          usedLoyaltyCents: 200,
          directVehicleCostsCents: 3500,
          completeVehicleCostsCents: 6000,
        ),
      );

      expect(result.cashFlowCents, 7500);
      expect(result.netEconomicCents, 8100);
      expect(result.completeEconomicCents, 4000);
    },
  );

  test('acquired loyalty and paid energy are not counted twice', () {
    final result = engine.calculate(
      const ProfitabilityInput(
        reimbursedIkCents: 5000,
        paidEnergyCents: 1000,
        loyaltyAcquiredCents: 607,
        usedLoyaltyCents: 607,
        directVehicleCostsCents: 1607,
        completeVehicleCostsCents: 2000,
      ),
    );

    expect(result.cashFlowCents, 4000);
    expect(result.netEconomicCents, 4000);
  });

  test('negative values are rejected', () {
    expect(
      () => engine.calculate(
        const ProfitabilityInput(
          reimbursedIkCents: -1,
          paidEnergyCents: 0,
          loyaltyAcquiredCents: 0,
          usedLoyaltyCents: 0,
          directVehicleCostsCents: 0,
          completeVehicleCostsCents: 0,
        ),
      ),
      throwsArgumentError,
    );
  });
}
