class PlannedTrip {
  const PlannedTrip({
    required this.id,
    required this.vehicleId,
    required this.date,
    required this.distanceMeters,
    required this.professional,
    this.departure = '',
    this.destination = '',
    this.roadType = 'road',
    this.fuelConsumptionLPer100Km = 7,
  });

  final String id;
  final String vehicleId;
  final DateTime date;
  final int distanceMeters;
  final bool professional;
  final String departure;
  final String destination;
  final String roadType;
  final double fuelConsumptionLPer100Km;

  Map<String, Object?> toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'date': date.toIso8601String(),
    'distanceMeters': distanceMeters,
    'professional': professional,
    'departure': departure,
    'destination': destination,
    'roadType': roadType,
    'fuelConsumptionLPer100Km': fuelConsumptionLPer100Km,
  };

  factory PlannedTrip.fromJson(Map value) => PlannedTrip(
    id: value['id'] as String,
    vehicleId: value['vehicleId'] as String,
    date: DateTime.parse(value['date'] as String),
    distanceMeters: (value['distanceMeters'] as num).toInt(),
    professional: value['professional'] as bool? ?? false,
    departure: value['departure'] as String? ?? '',
    destination: value['destination'] as String? ?? '',
    roadType: value['roadType'] as String? ?? 'road',
    fuelConsumptionLPer100Km:
        (value['fuelConsumptionLPer100Km'] as num?)?.toDouble() ?? 7,
  );
}

class GarageStop {
  const GarageStop({
    required this.id,
    required this.vehicleId,
    required this.start,
    required this.end,
    required this.reason,
    this.estimatedCostCents = 0,
  });

  final String id;
  final String vehicleId;
  final DateTime start;
  final DateTime end;
  final String reason;
  final int estimatedCostCents;

  Map<String, Object?> toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'start': start.toIso8601String(),
    'end': end.toIso8601String(),
    'reason': reason,
    'estimatedCostCents': estimatedCostCents,
  };

  factory GarageStop.fromJson(Map value) => GarageStop(
    id: value['id'] as String,
    vehicleId: value['vehicleId'] as String,
    start: DateTime.parse(value['start'] as String),
    end: DateTime.parse(value['end'] as String),
    reason: value['reason'] as String? ?? 'Garage',
    estimatedCostCents: (value['estimatedCostCents'] as num?)?.toInt() ?? 0,
  );

  bool includes(DateTime date) =>
      !date.isBefore(DateTime(start.year, start.month, start.day)) &&
      !date.isAfter(DateTime(end.year, end.month, end.day));
}
