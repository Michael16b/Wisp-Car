class DashboardFilters {
  const DashboardFilters({
    required this.periodStart,
    required this.periodEnd,
    this.vehicleId,
  });

  final DateTime periodStart;
  final DateTime periodEnd;
  final String? vehicleId;
}

class DashboardTripData {
  const DashboardTripData({
    required this.date,
    required this.vehicleId,
    required this.distanceMeters,
    required this.calculatedIkCents,
    required this.reimbursedIkCents,
  });

  final DateTime date;
  final String vehicleId;
  final int distanceMeters;
  final int calculatedIkCents;
  final int reimbursedIkCents;
}

class DashboardChargeData {
  const DashboardChargeData({
    required this.date,
    required this.vehicleId,
    required this.energyWh,
    required this.amountPaidCents,
  });

  final DateTime date;
  final String vehicleId;
  final int energyWh;
  final int amountPaidCents;
}

class DashboardFuelData {
  const DashboardFuelData({
    required this.date,
    required this.vehicleId,
    required this.quantityMl,
    required this.totalPaidCents,
  });

  final DateTime date;
  final String vehicleId;
  final int quantityMl;
  final int totalPaidCents;
}

class DashboardLoyaltyData {
  const DashboardLoyaltyData({
    required this.date,
    required this.transactionType,
    required this.amountMicroUnits,
  });

  final DateTime date;
  final String transactionType;
  final int amountMicroUnits;
}

class DashboardExpenseData {
  const DashboardExpenseData({
    required this.date,
    required this.vehicleId,
    required this.amountCents,
  });

  final DateTime date;
  final String vehicleId;
  final int amountCents;
}

class DashboardTotals {
  const DashboardTotals({
    required this.calculatedIkCents,
    required this.reimbursedIkCents,
    required this.energyPaidCents,
    required this.loyaltyEarnedCents,
    required this.loyaltyUsedCents,
    required this.completeCostCents,
    required this.distanceMeters,
    required this.energyWh,
  });

  final int calculatedIkCents;
  final int reimbursedIkCents;
  final int energyPaidCents;
  final int loyaltyEarnedCents;
  final int loyaltyUsedCents;
  final int completeCostCents;
  final int distanceMeters;
  final int energyWh;
}

class DashboardAggregator {
  const DashboardAggregator();

  DashboardTotals calculate({
    required DashboardFilters filters,
    required List<DashboardTripData> trips,
    required List<DashboardChargeData> charges,
    required List<DashboardFuelData> fuels,
    required List<DashboardLoyaltyData> loyalty,
    required List<DashboardExpenseData> expenses,
  }) {
    bool inPeriod(DateTime date) {
      return !date.isBefore(filters.periodStart) &&
          !date.isAfter(filters.periodEnd);
    }

    bool inVehicle(String vehicleId) {
      return filters.vehicleId == null || filters.vehicleId == vehicleId;
    }

    final filteredTrips = trips
        .where((item) => inPeriod(item.date) && inVehicle(item.vehicleId))
        .toList();
    final filteredCharges = charges
        .where((item) => inPeriod(item.date) && inVehicle(item.vehicleId))
        .toList();
    final filteredFuels = fuels
        .where((item) => inPeriod(item.date) && inVehicle(item.vehicleId))
        .toList();
    final filteredExpenses = expenses
        .where((item) => inPeriod(item.date) && inVehicle(item.vehicleId))
        .toList();
    final filteredLoyalty = loyalty
        .where((item) => inPeriod(item.date))
        .toList();

    final calculatedIkCents = filteredTrips.fold<int>(
      0,
      (sum, item) => sum + item.calculatedIkCents,
    );
    final reimbursedIkCents = filteredTrips.fold<int>(
      0,
      (sum, item) => sum + item.reimbursedIkCents,
    );
    final energyPaidCents =
        filteredCharges.fold<int>(
          0,
          (sum, item) => sum + item.amountPaidCents,
        ) +
        filteredFuels.fold<int>(0, (sum, item) => sum + item.totalPaidCents);
    final loyaltyEarnedCents = filteredLoyalty.fold<int>(0, (sum, item) {
      if (item.transactionType == 'earn' || item.transactionType == 'gain') {
        return sum + item.amountMicroUnits ~/ 10000;
      }
      return sum;
    });
    final loyaltyUsedCents = filteredLoyalty.fold<int>(0, (sum, item) {
      if (item.transactionType == 'used' ||
          item.transactionType == 'redeemed') {
        return sum + item.amountMicroUnits ~/ 10000;
      }
      return sum;
    });
    final directExpensesCents = filteredExpenses.fold<int>(
      0,
      (sum, item) => sum + item.amountCents,
    );

    return DashboardTotals(
      calculatedIkCents: calculatedIkCents,
      reimbursedIkCents: reimbursedIkCents,
      energyPaidCents: energyPaidCents,
      loyaltyEarnedCents: loyaltyEarnedCents,
      loyaltyUsedCents: loyaltyUsedCents,
      completeCostCents: energyPaidCents + directExpensesCents,
      distanceMeters: filteredTrips.fold<int>(
        0,
        (sum, item) => sum + item.distanceMeters,
      ),
      energyWh: filteredCharges.fold<int>(
        0,
        (sum, item) => sum + item.energyWh,
      ),
    );
  }
}
