import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/loyalty/domain/loyalty_engine.dart';

void main() {
  const engine = LoyaltyEngine();

  test('tracks earned, redeemed, expired and available balance', () {
    final balance = engine.calculate(const [
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.earned,
        amountMicroUnits: 1000,
      ),
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.earned,
        amountMicroUnits: 500,
      ),
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.redeemed,
        amountMicroUnits: 300,
      ),
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.expired,
        amountMicroUnits: 200,
      ),
    ]);

    expect(balance.totalEarned, 1500);
    expect(balance.totalRedeemed, 300);
    expect(balance.totalExpired, 200);
    expect(balance.available, 1000);
  });

  test('correction is tracked separately and can restore balance', () {
    final balance = engine.calculate(const [
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.earned,
        amountMicroUnits: 100,
      ),
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.correction,
        amountMicroUnits: 50,
      ),
    ]);

    expect(balance.totalCorrected, 50);
    expect(balance.available, 150);
  });

  test('negative balance never returns a negative available amount', () {
    final balance = engine.calculate(const [
      LoyaltyTransactionInput(
        operation: LoyaltyOperation.redeemed,
        amountMicroUnits: 100,
      ),
    ]);

    expect(balance.available, 0);
  });

  test('negative transaction amount is rejected', () {
    expect(
      () => engine.calculate(const [
        LoyaltyTransactionInput(
          operation: LoyaltyOperation.earned,
          amountMicroUnits: -1,
        ),
      ]),
      throwsArgumentError,
    );
  });
}
