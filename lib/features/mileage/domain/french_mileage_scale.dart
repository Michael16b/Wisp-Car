/// Official passenger-car mileage scale coefficients retained for 2026.
/// Distances are annual professional kilometres; electricity has the 20% uplift.
class FrenchMileageScale {
  const FrenchMileageScale._();

  static const _electric = [
    (first: .635, middle: .379, fixed: 1278.0, last: .444),
    (first: .727, middle: .408, fixed: 1596.0, last: .488),
    (first: .763, middle: .428, fixed: 1674.0, last: .512),
    (first: .798, middle: .449, fixed: 1748.0, last: .536),
    (first: .836, middle: .473, fixed: 1818.0, last: .564),
  ];
  static const _other = [
    (first: .529, middle: .316, fixed: 1065.0, last: .370),
    (first: .606, middle: .340, fixed: 1330.0, last: .407),
    (first: .636, middle: .357, fixed: 1395.0, last: .427),
    (first: .665, middle: .374, fixed: 1457.0, last: .447),
    (first: .697, middle: .394, fixed: 1515.0, last: .470),
  ];

  static int reimbursementCents({
    required int yearToDateKm,
    required int tripKm,
    required int fiscalPower,
    required String energyType,
    bool electricUpliftEnabled = true,
  }) {
    final coefficients = energyType == 'electric' && electricUpliftEnabled
        ? _electric
        : _other;
    final row = coefficients[(fiscalPower.clamp(3, 7) - 3).clamp(0, 4)];
    double amount(int km) {
      if (km <= 5000) return km * row.first;
      if (km <= 20000) return km * row.middle + row.fixed;
      return km * row.last;
    }

    final start = yearToDateKm.clamp(0, 1000000);
    final end = (start + tripKm).clamp(0, 1000000);
    return ((amount(end) - amount(start)) * 100).round();
  }
}
