import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/features/planning/domain/planning_entry.dart';
import 'package:wisp_car/features/planning/domain/planning_forecast.dart';

void main() {
  final jan = DateTime(2027, 1, 15);
  final vehicle = Vehicle(
    id: 'lease-ev',
    name: 'Électrique en LLD',
    brand: 'Test',
    model: 'EV',
    energyType: 'electric',
    fiscalPower: 4,
    currentMileageMeters: 10000000,
    professionalUse: true,
    referenceConsumptionWhPerKm: 200,
    hasLease: true,
    leaseMonthlyPaymentCents: 32000,
    leaseContractEndDate: DateTime(2027, 1, 31),
    leaseMileageLimitMeters: 10100000,
    leasePenaltyCentsPerKm: 1000,
    archived: false,
    createdAt: DateTime(2025, 1, 1),
    updatedAt: DateTime(2025, 1, 1),
  );

  test('forecasts progressive IK, energy, rent and contract end penalty', () {
    final trip = PlannedTrip(
      id: 'plan-a',
      vehicleId: vehicle.id,
      date: jan,
      distanceMeters: 200000,
      professional: true,
    );
    final result = const PlanningForecastCalculator().calculate(
      month: jan,
      plannedTrips: [trip],
      garageStops: const [],
      vehicles: [vehicle],
      completedTrips: const [],
      mileagePreferences: {
        'professionalUse': true,
        'scale': 'company',
        'companyRateEuroPerKm': .6,
      },
      electricityPricePerKwh: {vehicle.id: .3},
      fuelPricePerLiter: const {},
      consumptionProfiles: const {},
    );

    expect(result.totalIkCents, 12000);
    expect(result.energyCents, 1200);
    expect(result.leaseCents, 32000);
    expect(result.penaltyCents, 10000);
    expect(result.netCents, -31200);
  });

  test('garage period excludes trips from IK and energy projections', () {
    final trip = PlannedTrip(
      id: 'plan-in-garage',
      vehicleId: vehicle.id,
      date: jan,
      distanceMeters: 100000,
      professional: true,
    );
    final stop = GarageStop(
      id: 'garage-a',
      vehicleId: vehicle.id,
      start: DateTime(2027, 1, 14),
      end: DateTime(2027, 1, 16),
      reason: 'Entretien',
      estimatedCostCents: 5000,
    );
    final result = const PlanningForecastCalculator().calculate(
      month: jan,
      plannedTrips: [trip],
      garageStops: [stop],
      vehicles: [vehicle],
      completedTrips: const [],
      mileagePreferences: const {'professionalUse': true, 'scale': 'company'},
      electricityPricePerKwh: const {},
      fuelPricePerLiter: const {},
      consumptionProfiles: const {},
    );

    expect(result.unavailableTrips, 1);
    expect(result.totalIkCents, 0);
    expect(result.energyCents, 0);
    expect(result.leaseCents, 32000);
    expect(result.garageCents, 5000);
    expect(result.netCents, -37000);
  });

  test('monthly rent stops after LOA/LLD contract end', () {
    final result = const PlanningForecastCalculator().calculate(
      month: DateTime(2027, 2),
      plannedTrips: const [],
      garageStops: const [],
      vehicles: [vehicle],
      completedTrips: const [],
      mileagePreferences: const {},
      electricityPricePerKwh: const {},
      fuelPricePerLiter: const {},
      consumptionProfiles: const {},
    );

    expect(result.leaseCents, 0);
  });

  test('personal-use lease remains an expense but does not reduce net IK', () {
    final personalVehicle = vehicle.copyWith(professionalUse: false);
    final result = const PlanningForecastCalculator().calculate(
      month: jan,
      plannedTrips: const [],
      garageStops: const [],
      vehicles: [personalVehicle],
      completedTrips: const [],
      mileagePreferences: const {'professionalUse': true},
      electricityPricePerKwh: const {},
      fuelPricePerLiter: const {},
      consumptionProfiles: const {},
    );

    expect(result.leaseCents, 32000);
    expect(result.deductibleLeaseCents, 0);
    expect(result.netCents, 0);
  });

  test('future monthly IK include earlier planned professional kilometres', () {
    final earlier = PlannedTrip(
      id: 'jan',
      vehicleId: vehicle.id,
      date: DateTime(2027, 1, 10),
      distanceMeters: 100000,
      professional: true,
    );
    final february = PlannedTrip(
      id: 'feb',
      vehicleId: vehicle.id,
      date: DateTime(2027, 2, 10),
      distanceMeters: 100000,
      professional: true,
    );
    final result = const PlanningForecastCalculator().calculate(
      month: DateTime(2027, 2),
      plannedTrips: [earlier, february],
      garageStops: const [],
      vehicles: [vehicle],
      completedTrips: const [],
      mileagePreferences: {
        'professionalUse': true,
        'scale': 'custom',
        'customTiers': [
          {'upperKm': 100, 'rateEuroPerKm': .5},
          {'upperKm': 200, 'rateEuroPerKm': .2},
          {'upperKm': null, 'rateEuroPerKm': .1},
        ],
      },
      electricityPricePerKwh: const {},
      fuelPricePerLiter: const {},
      consumptionProfiles: const {},
    );

    expect(result.totalIkCents, 2000);
  });
}
