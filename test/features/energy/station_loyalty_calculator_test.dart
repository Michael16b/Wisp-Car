import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/energy/domain/station_loyalty_calculator.dart';

void main() {
  test('estimates the configured loyalty value from charged kWh', () {
    expect(
      StationLoyaltyCalculator.rewardEuro(
        chargedKwh: 34,
        alreadyChargedTodayKwh: 0,
        euroPerKwh: .23,
        now: DateTime(2026, 12, 20, 12),
      ),
      closeTo(7.82, .001),
    );
  });

  test('applies the daily eligible kWh cap across sessions', () {
    expect(
      StationLoyaltyCalculator.rewardEuro(
        chargedKwh: 20,
        alreadyChargedTodayKwh: 75,
        euroPerKwh: .23,
        dailyCapKwh: 80,
        now: DateTime(2026, 12, 20, 12),
      ),
      closeTo(1.15, .001),
    );
  });

  test(
    'promotion is active through its expiry date and expires the next day',
    () {
      final expiry = DateTime(2026, 12, 20);
      expect(
        StationLoyaltyCalculator.rewardEuro(
          chargedKwh: 10,
          alreadyChargedTodayKwh: 0,
          euroPerKwh: .23,
          validUntil: expiry,
          now: DateTime(2026, 12, 20, 23, 59),
        ),
        closeTo(2.3, .001),
      );
      expect(
        StationLoyaltyCalculator.rewardEuro(
          chargedKwh: 10,
          alreadyChargedTodayKwh: 0,
          euroPerKwh: .23,
          validUntil: expiry,
          now: DateTime(2026, 12, 21),
        ),
        0,
      );
    },
  );
}
