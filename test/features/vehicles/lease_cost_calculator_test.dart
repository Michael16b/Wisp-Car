import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/vehicles/domain/lease_cost_calculator.dart';

void main() {
  const calculator = LeaseCostCalculator();

  test('monthly lease rent is charged only while the contract is active', () {
    final createdAt = DateTime(2026, 1, 5);
    expect(
      calculator.monthlyRentCents(
        hasLease: true,
        rentCents: 45900,
        vehicleCreatedAt: createdAt,
        month: DateTime(2026, 6),
        contractEndDate: DateTime(2026, 6, 30),
      ),
      45900,
    );
    expect(
      calculator.monthlyRentCents(
        hasLease: true,
        rentCents: 45900,
        vehicleCreatedAt: createdAt,
        month: DateTime(2026, 7),
        contractEndDate: DateTime(2026, 6, 30),
      ),
      0,
    );
  });

  test('mileage penalty is estimated only after the configured trigger', () {
    expect(
      calculator.estimatedMileagePenaltyCents(
        currentMileageMeters: 60250000,
        contractMileageLimitMeters: 60000000,
        penaltyCentsPerKm: 120,
        triggerReached: false,
      ),
      0,
    );
    expect(
      calculator.estimatedMileagePenaltyCents(
        currentMileageMeters: 60250000,
        contractMileageLimitMeters: 60000000,
        penaltyCentsPerKm: 120,
        triggerReached: true,
      ),
      30000,
    );
  });

  test('missing limits and non-excess mileage produce no penalty', () {
    expect(
      calculator.estimatedMileagePenaltyCents(
        currentMileageMeters: 59000000,
        contractMileageLimitMeters: 60000000,
        penaltyCentsPerKm: 120,
        triggerReached: true,
      ),
      0,
    );
    expect(
      calculator.estimatedMileagePenaltyCents(
        currentMileageMeters: 63000000,
        contractMileageLimitMeters: null,
        penaltyCentsPerKm: 120,
        triggerReached: true,
      ),
      0,
    );
  });
}
