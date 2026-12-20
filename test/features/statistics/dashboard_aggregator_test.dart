import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/statistics/domain/dashboard_aggregator.dart';

void main() {
  const aggregator = DashboardAggregator();

  test('filters period and vehicle consistently', () {
    final totals = aggregator.calculate(
      filters: DashboardFilters(
        periodStart: DateTime(2026, 1, 1),
        periodEnd: DateTime(2026, 12, 31),
        vehicleId: 'vehicle-a',
      ),
      trips: [
        DashboardTripData(
          date: DateTime(2026, 4, 10),
          vehicleId: 'vehicle-a',
          distanceMeters: 100000,
          calculatedIkCents: 4000,
          reimbursedIkCents: 3500,
        ),
        DashboardTripData(
          date: DateTime(2026, 5, 10),
          vehicleId: 'vehicle-b',
          distanceMeters: 500000,
          calculatedIkCents: 9000,
          reimbursedIkCents: 9000,
        ),
        DashboardTripData(
          date: DateTime(2025, 12, 31),
          vehicleId: 'vehicle-a',
          distanceMeters: 300000,
          calculatedIkCents: 8000,
          reimbursedIkCents: 8000,
        ),
      ],
      charges: [
        DashboardChargeData(
          date: DateTime(2026, 4, 11),
          vehicleId: 'vehicle-a',
          energyWh: 26400,
          amountPaidCents: 449,
        ),
        DashboardChargeData(
          date: DateTime(2026, 4, 12),
          vehicleId: 'vehicle-b',
          energyWh: 50000,
          amountPaidCents: 5000,
        ),
      ],
      fuels: [],
      loyalty: [
        DashboardLoyaltyData(
          date: DateTime(2026, 4, 15),
          transactionType: 'gain',
          amountMicroUnits: 6070000,
        ),
      ],
      expenses: [
        DashboardExpenseData(
          date: DateTime(2026, 4, 20),
          vehicleId: 'vehicle-a',
          amountCents: 2000,
        ),
      ],
    );

    expect(totals.calculatedIkCents, 4000);
    expect(totals.reimbursedIkCents, 3500);
    expect(totals.energyPaidCents, 449);
    expect(totals.loyaltyEarnedCents, 607);
    expect(totals.completeCostCents, 2449);
    expect(totals.distanceMeters, 100000);
    expect(totals.energyWh, 26400);
  });

  test('an empty dataset produces exact zero totals', () {
    final totals = aggregator.calculate(
      filters: DashboardFilters(
        periodStart: DateTime(2026, 1, 1),
        periodEnd: DateTime(2026, 1, 31),
      ),
      trips: [],
      charges: [],
      fuels: [],
      loyalty: [],
      expenses: [],
    );

    expect(totals.calculatedIkCents, 0);
    expect(totals.reimbursedIkCents, 0);
    expect(totals.energyPaidCents, 0);
    expect(totals.completeCostCents, 0);
  });
}
