class StationLoyaltyCalculator {
  const StationLoyaltyCalculator._();

  static double rewardEuro({
    required double chargedKwh,
    required double alreadyChargedTodayKwh,
    required double euroPerKwh,
    double dailyCapKwh = 0,
    DateTime? validUntil,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    if (chargedKwh <= 0 || euroPerKwh <= 0) return 0;
    if (validUntil != null &&
        DateTime(today.year, today.month, today.day).isAfter(
          DateTime(validUntil.year, validUntil.month, validUntil.day),
        )) {
      return 0;
    }
    final eligibleKwh = dailyCapKwh <= 0
        ? chargedKwh
        : (dailyCapKwh - alreadyChargedTodayKwh)
              .clamp(0, chargedKwh)
              .toDouble();
    return eligibleKwh * euroPerKwh;
  }
}
