import '../../../core/database/app_database.dart';
import '../../mileage/domain/french_mileage_scale.dart';
import '../../mileage/domain/mileage_calculator.dart';
import '../../vehicles/domain/lease_cost_calculator.dart';
import 'planning_entry.dart';

class PlannedTripEstimate {
  const PlannedTripEstimate({
    required this.trip,
    required this.ikCents,
    required this.energyCostCents,
    required this.inGarage,
  });

  final PlannedTrip trip;
  final int ikCents;
  final int energyCostCents;
  final bool inGarage;
}

class PlanningForecast {
  const PlanningForecast({
    required this.estimates,
    required this.leaseCents,
    required this.deductibleLeaseCents,
    required this.penaltyCents,
    required this.garageCents,
  });

  final List<PlannedTripEstimate> estimates;
  final int leaseCents;
  final int deductibleLeaseCents;
  final int penaltyCents;
  final int garageCents;

  int get totalIkCents => estimates.fold(0, (sum, item) => sum + item.ikCents);
  int get energyCents =>
      estimates.fold(0, (sum, item) => sum + item.energyCostCents);
  int get unavailableTrips => estimates.where((item) => item.inGarage).length;
  int get netCents =>
      totalIkCents -
      energyCents -
      deductibleLeaseCents -
      penaltyCents -
      garageCents;
}

class PlanningForecastCalculator {
  const PlanningForecastCalculator();

  PlanningForecast calculate({
    required DateTime month,
    required List<PlannedTrip> plannedTrips,
    required List<GarageStop> garageStops,
    required List<Vehicle> vehicles,
    required List<Trip> completedTrips,
    required Map<String, dynamic> mileagePreferences,
    required Map<String, double> electricityPricePerKwh,
    required Map<String, double> fuelPricePerLiter,
    required Map<String, Map<String, double>> consumptionProfiles,
  }) {
    final monthStart = DateTime(month.year, month.month);
    final monthEnd = DateTime(month.year, month.month + 1);
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final cars = {for (final vehicle in vehicles) vehicle.id: vehicle};
    final items =
        plannedTrips
            .where(
              (item) =>
                  !item.date.isBefore(monthStart) &&
                  item.date.isBefore(monthEnd),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    final resetAnnually =
        mileagePreferences['resetEachFiscalYear'] as bool? ?? true;
    final savedYear = (mileagePreferences['previousAnnualKmYear'] as num?)
        ?.toInt();
    final savedKm =
        resetAnnually && savedYear != null && savedYear != month.year
        ? 0
        : (mileagePreferences['previousAnnualKm'] as num?)?.toInt() ?? 0;
    final estimates = <PlannedTripEstimate>[];

    for (final item in items) {
      final car = cars[item.vehicleId];
      final unavailable = garageStops.any(
        (stop) => stop.vehicleId == item.vehicleId && stop.includes(item.date),
      );
      if (car == null || unavailable) {
        estimates.add(
          PlannedTripEstimate(
            trip: item,
            ikCents: 0,
            energyCostCents: 0,
            inGarage: unavailable,
          ),
        );
        continue;
      }

      final km = item.distanceMeters / 1000;
      final recordedKm = completedTrips
          .where(
            (trip) =>
                trip.vehicleId == car.id &&
                trip.tripType == 'professional' &&
                trip.tripDate.year == item.date.year &&
                !trip.tripDate.isAfter(item.date),
          )
          .fold<int>(0, (sum, trip) => sum + trip.distanceMeters ~/ 1000);
      final earlierPlannedKm = plannedTrips
          .where(
            (trip) =>
                trip.vehicleId == car.id &&
                trip.professional &&
                trip.date.year == item.date.year &&
                trip.date.isBefore(item.date) &&
                !garageStops.any(
                  (stop) =>
                      stop.vehicleId == car.id && stop.includes(trip.date),
                ),
          )
          .fold<int>(0, (sum, trip) => sum + trip.distanceMeters ~/ 1000);
      final previousKm = (savedKm + recordedKm + earlierPlannedKm).clamp(
        0,
        1000000,
      );
      final useForWork = mileagePreferences['professionalUse'] as bool? ?? true;
      final scale = mileagePreferences['scale'] as String? ?? 'fiscal';
      final customRate = _customRate(
        mileagePreferences,
        previousKm,
        km.round(),
      );
      final ik = !item.professional || !useForWork
          ? 0
          : scale == 'company'
          ? (km *
                    ((mileagePreferences['companyRateEuroPerKm'] as num?)
                            ?.toDouble() ??
                        .6) *
                    100)
                .round()
          : scale == 'custom'
          ? customRate
          : FrenchMileageScale.reimbursementCents(
              yearToDateKm: previousKm,
              tripKm: km.round(),
              fiscalPower: car.fiscalPower ?? 5,
              energyType: car.energyType,
              electricUpliftEnabled:
                  mileagePreferences['electricUplift'] as bool? ?? true,
            );
      var energyCostCents = 0;
      if (car.energyType == 'electric') {
        final profile = consumptionProfiles[car.id] ?? const {};
        final consumption =
            profile[item.roadType] ??
            ((car.referenceConsumptionWhPerKm ?? 160) / 10);
        final kwh = km * consumption / 100;
        energyCostCents = (kwh * (electricityPricePerKwh[car.id] ?? .25) * 100)
            .round();
      } else {
        final liters = km * item.fuelConsumptionLPer100Km / 100;
        energyCostCents = (liters * (fuelPricePerLiter[car.id] ?? 1.8) * 100)
            .round();
      }
      estimates.add(
        PlannedTripEstimate(
          trip: item,
          ikCents: ik,
          energyCostCents: energyCostCents,
          inGarage: false,
        ),
      );
    }

    const leaseCalculator = LeaseCostCalculator();
    var leaseCents = 0;
    var deductibleLeaseCents = 0;
    var penaltyCents = 0;
    final deductLeaseFromNet =
        mileagePreferences['deductLeaseFromNet'] as bool? ?? true;
    final leaseDeductionPercent =
        ((mileagePreferences['leaseDeductionPercent'] as num?)?.toInt() ?? 100)
            .clamp(0, 100);
    final garageCents = garageStops
        .where(
          (stop) =>
              !stop.start.isBefore(monthStart) && stop.start.isBefore(monthEnd),
        )
        .fold<int>(0, (sum, stop) => sum + stop.estimatedCostCents);
    for (final car in vehicles.where((item) => item.hasLease)) {
      final rentCents = leaseCalculator.monthlyRentCents(
        hasLease: car.hasLease,
        rentCents: car.leaseMonthlyPaymentCents,
        vehicleCreatedAt: car.createdAt,
        month: month,
        contractEndDate: car.leaseContractEndDate,
      );
      leaseCents += rentCents;
      deductibleLeaseCents += leaseCalculator.deductibleRentCents(
        rentCents: rentCents,
        professionalUse: car.professionalUse,
        deductFromIkNet: deductLeaseFromNet,
        deductionPercent: leaseDeductionPercent,
      );
      final endDate = car.leaseContractEndDate;
      final endsThisMonth =
          endDate != null &&
          endDate.year == month.year &&
          endDate.month == month.month;
      final plannedKm = plannedTrips
          .where(
            (trip) =>
                trip.vehicleId == car.id &&
                !trip.date.isBefore(todayStart) &&
                !trip.date.isAfter(endDate ?? monthEnd) &&
                !garageStops.any(
                  (stop) =>
                      stop.vehicleId == car.id && stop.includes(trip.date),
                ),
          )
          .fold<int>(0, (sum, trip) => sum + trip.distanceMeters);
      if (endsThisMonth && car.leaseMileageLimitMeters != null) {
        penaltyCents += leaseCalculator.estimatedMileagePenaltyCents(
          currentMileageMeters: car.currentMileageMeters + plannedKm,
          contractMileageLimitMeters: car.leaseMileageLimitMeters,
          penaltyCentsPerKm: car.leasePenaltyCentsPerKm,
          triggerReached: true,
        );
      }
    }
    return PlanningForecast(
      estimates: estimates,
      leaseCents: leaseCents,
      deductibleLeaseCents: deductibleLeaseCents,
      penaltyCents: penaltyCents,
      garageCents: garageCents,
    );
  }

  int _customRate(Map<String, dynamic> preferences, int startKm, int tripKm) {
    final tiers = preferences['customTiers'];
    if (tiers is! List) return 0;
    var lowerKm = 0;
    final brackets = <MileageBracket>[];
    for (final value in tiers.whereType<Map>()) {
      final rate = (value['rateEuroPerKm'] as num?)?.toDouble() ?? 0;
      final upper = (value['upperKm'] as num?)?.toInt();
      if (rate < 0 || (upper != null && upper <= lowerKm)) continue;
      brackets.add(
        MileageBracket(
          lowerMeters: lowerKm * 1000,
          upperMeters: upper == null ? null : upper * 1000,
          rateMicroEurosPerKm: (rate * 1000000).round(),
        ),
      );
      if (upper == null) break;
      lowerKm = upper;
    }
    return const MileageCalculator().calculateProgressiveMileageCents(
      brackets: brackets,
      previousAnnualMeters: startKm * 1000,
      tripMeters: tripKm * 1000,
    );
  }
}
