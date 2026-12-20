enum MileageScaleKind { manual, company, fiscal }

class MileageBracket {
  const MileageBracket({
    required this.lowerMeters,
    this.upperMeters,
    required this.rateMicroEurosPerKm,
  });

  final int lowerMeters;
  final int? upperMeters;
  final int rateMicroEurosPerKm;
}

class MileageCalculationInput {
  const MileageCalculationInput({
    required this.distanceMeters,
    required this.kind,
    this.fixedAmountCents = 0,
    this.rateMicroEurosPerKm,
    this.maximumAmountCents,
    this.brackets = const [],
  });

  final int distanceMeters;
  final MileageScaleKind kind;
  final int fixedAmountCents;
  final int? rateMicroEurosPerKm;
  final int? maximumAmountCents;
  final List<MileageBracket> brackets;
}

class MileageCalculationResult {
  const MileageCalculationResult({
    required this.amountCents,
    required this.distanceMeters,
    required this.scaleKind,
  });

  final int amountCents;
  final int distanceMeters;
  final MileageScaleKind scaleKind;
}

class MileageCalculator {
  const MileageCalculator();

  int calculateProgressiveMileageCents({
    required List<MileageBracket> brackets,
    required int previousAnnualMeters,
    required int tripMeters,
  }) {
    if (previousAnnualMeters < 0 || tripMeters < 0) {
      throw ArgumentError('Les distances doivent être positives ou nulles.');
    }
    final before = calculate(
      MileageCalculationInput(
        distanceMeters: previousAnnualMeters,
        kind: MileageScaleKind.fiscal,
        brackets: brackets,
      ),
    ).amountCents;
    final after = calculate(
      MileageCalculationInput(
        distanceMeters: previousAnnualMeters + tripMeters,
        kind: MileageScaleKind.fiscal,
        brackets: brackets,
      ),
    ).amountCents;
    return (after - before).clamp(0, 1000000000);
  }

  MileageCalculationResult calculate(MileageCalculationInput input) {
    if (input.distanceMeters < 0) {
      throw ArgumentError.value(
        input.distanceMeters,
        'distanceMeters',
        'Doit Ãªtre positive ou nulle',
      );
    }

    var amountCents = 0;

    if (input.kind == MileageScaleKind.manual ||
        input.kind == MileageScaleKind.company) {
      amountCents = input.fixedAmountCents;

      if (input.rateMicroEurosPerKm != null) {
        amountCents += _amountCentsForDistance(
          input.distanceMeters,
          input.rateMicroEurosPerKm!,
        );
      }

      if (input.brackets.isNotEmpty) {
        amountCents = _bracketAmountCents(input.distanceMeters, input.brackets);
      }

      if (input.brackets.isNotEmpty && input.fixedAmountCents != 0) {
        amountCents += input.fixedAmountCents;
      }
    } else {
      amountCents = input.brackets.isEmpty
          ? _amountCentsForDistance(
              input.distanceMeters,
              input.rateMicroEurosPerKm ?? 0,
            )
          : _bracketAmountCents(input.distanceMeters, input.brackets);
    }

    if (input.maximumAmountCents != null) {
      amountCents = amountCents.clamp(0, input.maximumAmountCents!).toInt();
    }

    return MileageCalculationResult(
      amountCents: amountCents,
      distanceMeters: input.distanceMeters,
      scaleKind: input.kind,
    );
  }

  int _bracketAmountCents(int distanceMeters, List<MileageBracket> brackets) {
    final sorted = [...brackets]
      ..sort((left, right) => left.lowerMeters.compareTo(right.lowerMeters));

    var amountCents = 0;
    var remainingMeters = distanceMeters;

    for (final bracket in sorted) {
      if (remainingMeters <= 0) break;
      if (bracket.lowerMeters >= distanceMeters) continue;

      final upperMeters = bracket.upperMeters ?? distanceMeters;
      final bracketStartMeters = bracket.lowerMeters;
      final bracketEndMeters = upperMeters
          .clamp(bracketStartMeters, distanceMeters)
          .toInt();
      if (bracketEndMeters <= bracketStartMeters) continue;

      final bracketDistanceMeters = bracketEndMeters - bracketStartMeters;
      amountCents += _amountCentsForDistance(
        bracketDistanceMeters,
        bracket.rateMicroEurosPerKm,
      );
      remainingMeters -= bracketDistanceMeters;
    }

    return amountCents;
  }

  int _amountCentsForDistance(int distanceMeters, int rateMicroEurosPerKm) {
    if (distanceMeters == 0 || rateMicroEurosPerKm == 0) return 0;

    final numerator = distanceMeters * rateMicroEurosPerKm;
    final denominator = 10000000;
    final divided = numerator ~/ denominator;
    final remainder = numerator % denominator;

    return remainder >= denominator ~/ 2 ? divided + 1 : divided;
  }
}
