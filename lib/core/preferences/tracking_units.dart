import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_providers.dart';
import '../database/repositories.dart';
import '../database/app_database.dart';

class TrackingUnits {
  const TrackingUnits({
    this.distance = 'km',
    this.energy = 'kWh',
    this.volume = 'L',
  });
  final String distance;
  final String energy;
  final String volume;

  static Future<TrackingUnits> load(AppDatabase database) async {
    final json = await SettingsRepository(database).getJson('tracking_units');
    if (json == null) return const TrackingUnits();
    try {
      final values = jsonDecode(json) as Map<String, dynamic>;
      return TrackingUnits(
        distance: values['distance'] as String? ?? 'km',
        energy: values['energy'] as String? ?? 'kWh',
        volume: values['volume'] as String? ?? 'L',
      );
    } catch (_) {
      return const TrackingUnits();
    }
  }

  double fromKm(double km) => distance == 'mi' ? km / 1.609344 : km;
  double toKm(double value) => distance == 'mi' ? value * 1.609344 : value;
  double fromKwh(double kwh) => energy == 'Wh' ? kwh * 1000 : kwh;
  double toKwh(double value) => energy == 'Wh' ? value / 1000 : value;
  double fromLitres(double litres) =>
      volume == 'gal' ? litres / 3.785411784 : litres;
  double toLitres(double value) =>
      volume == 'gal' ? value * 3.785411784 : value;
}

final trackingUnitsProvider = FutureProvider<TrackingUnits>(
  (ref) => TrackingUnits.load(ref.read(appDatabaseProvider)),
);
