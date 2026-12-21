class LeaseCostCalculator {
  const LeaseCostCalculator();

  int monthlyRentCents({
    required bool hasLease,
    required int rentCents,
    required DateTime vehicleCreatedAt,
    required DateTime month,
    DateTime? contractEndDate,
  }) {
    if (!hasLease || rentCents <= 0) return 0;
    final monthStart = DateTime(month.year, month.month);
    final monthEnd = DateTime(month.year, month.month + 1);
    final registeredByMonthEnd = vehicleCreatedAt.isBefore(monthEnd);
    final contractStillActive =
        contractEndDate == null ||
        !DateTime(
          contractEndDate.year,
          contractEndDate.month,
        ).isBefore(monthStart);
    return registeredByMonthEnd && contractStillActive ? rentCents : 0;
  }

  int estimatedMileagePenaltyCents({
    required int currentMileageMeters,
    required int? contractMileageLimitMeters,
    required int? penaltyCentsPerKm,
    required bool triggerReached,
  }) {
    if (!triggerReached ||
        contractMileageLimitMeters == null ||
        penaltyCentsPerKm == null ||
        penaltyCentsPerKm <= 0) {
      return 0;
    }
    final excessMeters = currentMileageMeters - contractMileageLimitMeters;
    if (excessMeters <= 0) return 0;
    // Despite the legacy column name, values are now milli-euros per km.
    return (excessMeters * penaltyCentsPerKm / 10000).round();
  }
}
