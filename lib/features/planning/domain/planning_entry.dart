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
    this.recurrence = 'none',
    this.recurrenceUntil,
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
  final String recurrence;
  final DateTime? recurrenceUntil;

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
    'recurrence': recurrence,
    'recurrenceUntil': recurrenceUntil?.toIso8601String(),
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
    recurrence: value['recurrence'] as String? ?? 'none',
    recurrenceUntil: value['recurrenceUntil'] is String
        ? DateTime.tryParse(value['recurrenceUntil'] as String)
        : null,
  );
}

List<PlannedTrip> expandPlannedTripRecurrence(PlannedTrip trip) {
  if (trip.recurrence == 'none' || trip.recurrenceUntil == null) {
    return [trip];
  }
  final until = DateTime(
    trip.recurrenceUntil!.year,
    trip.recurrenceUntil!.month,
    trip.recurrenceUntil!.day,
  );
  final result = <PlannedTrip>[];
  var date = DateTime(trip.date.year, trip.date.month, trip.date.day);
  for (var index = 0; !date.isAfter(until) && index < 400; index++) {
    result.add(
      PlannedTrip(
        id: index == 0 ? trip.id : '${trip.id}-$index',
        vehicleId: trip.vehicleId,
        date: date,
        distanceMeters: trip.distanceMeters,
        professional: trip.professional,
        departure: trip.departure,
        destination: trip.destination,
        roadType: trip.roadType,
        fuelConsumptionLPer100Km: trip.fuelConsumptionLPer100Km,
        recurrence: trip.recurrence,
        recurrenceUntil: until,
      ),
    );
    date = switch (trip.recurrence) {
      'daily' => trip.date.add(Duration(days: index + 1)),
      'weekly' => trip.date.add(Duration(days: 7 * (index + 1))),
      'monthly' => _dateInCalendarMonth(trip.date, index + 1),
      _ => until.add(const Duration(days: 1)),
    };
  }
  return result;
}

DateTime _dateInCalendarMonth(DateTime anchor, int monthOffset) {
  final nextMonth = DateTime(anchor.year, anchor.month + monthOffset);
  final lastDay = DateTime(nextMonth.year, nextMonth.month + 1, 0).day;
  return DateTime(
    nextMonth.year,
    nextMonth.month,
    anchor.day.clamp(1, lastDay).toInt(),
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
