enum LoyaltyOperation { earned, redeemed, expired, correction }

class LoyaltyTransactionInput {
  const LoyaltyTransactionInput({
    required this.operation,
    required this.amountMicroUnits,
  });

  final LoyaltyOperation operation;
  final int amountMicroUnits;
}

class LoyaltyBalance {
  const LoyaltyBalance({
    required this.totalEarned,
    required this.totalRedeemed,
    required this.totalExpired,
    required this.totalCorrected,
    required this.available,
  });

  final int totalEarned;
  final int totalRedeemed;
  final int totalExpired;
  final int totalCorrected;
  final int available;
}

class LoyaltyEngine {
  const LoyaltyEngine();

  LoyaltyBalance calculate(List<LoyaltyTransactionInput> transactions) {
    var earned = 0;
    var redeemed = 0;
    var expired = 0;
    var corrected = 0;

    for (final transaction in transactions) {
      if (transaction.amountMicroUnits < 0) {
        throw ArgumentError.value(
          transaction.amountMicroUnits,
          'amountMicroUnits',
          'Doit être positive ou nulle',
        );
      }

      switch (transaction.operation) {
        case LoyaltyOperation.earned:
          earned += transaction.amountMicroUnits;
        case LoyaltyOperation.redeemed:
          redeemed += transaction.amountMicroUnits;
        case LoyaltyOperation.expired:
          expired += transaction.amountMicroUnits;
        case LoyaltyOperation.correction:
          corrected += transaction.amountMicroUnits;
      }
    }

    final available = earned - redeemed - expired + corrected;
    return LoyaltyBalance(
      totalEarned: earned,
      totalRedeemed: redeemed,
      totalExpired: expired,
      totalCorrected: corrected,
      available: available < 0 ? 0 : available,
    );
  }
}
