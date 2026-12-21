import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../domain/planning_entry.dart';

class PlanningRepository {
  PlanningRepository(this.settings);

  final SettingsRepository settings;

  Future<List<PlannedTrip>> plannedTrips() async {
    final raw = await settings.getJson('planned_trips');
    if (raw == null) return const [];
    try {
      return (jsonDecode(raw) as List)
          .whereType<Map>()
          .map(PlannedTrip.fromJson)
          .toList()
        ..sort((a, b) => a.date.compareTo(b.date));
    } on Object {
      return const [];
    }
  }

  Future<void> savePlannedTrips(List<PlannedTrip> trips) => settings.setJson(
    'planned_trips',
    jsonEncode(trips.map((item) => item.toJson()).toList()),
  );

  Future<List<GarageStop>> garageStops() async {
    final raw = await settings.getJson('planned_garage_stops');
    if (raw == null) return const [];
    try {
      return (jsonDecode(raw) as List)
          .whereType<Map>()
          .map(GarageStop.fromJson)
          .toList()
        ..sort((a, b) => a.start.compareTo(b.start));
    } on Object {
      return const [];
    }
  }

  Future<void> saveGarageStops(List<GarageStop> stops) => settings.setJson(
    'planned_garage_stops',
    jsonEncode(stops.map((item) => item.toJson()).toList()),
  );
}

final planningRepositoryProvider = Provider<PlanningRepository>((ref) {
  return PlanningRepository(SettingsRepository(ref.watch(appDatabaseProvider)));
});
