import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../domain/dashboard_aggregator.dart';

final dashboardPeriodProvider = StateProvider<DashboardFilters>((ref) {
  final now = DateTime.now();
  return DashboardFilters(
    periodStart: DateTime(now.year, now.month, 1),
    periodEnd: DateTime(now.year, now.month + 1, 0, 23, 59, 59),
  );
});

final dashboardVehicleFilterProvider = StateProvider<String?>((ref) => null);

final mileageSettingsProvider = FutureProvider<Map<String, dynamic>>((
  ref,
) async {
  final json = await SettingsRepository(
    ref.watch(appDatabaseProvider),
  ).getJson('mileage_preferences');
  if (json == null) return const {};
  try {
    return Map<String, dynamic>.from(jsonDecode(json) as Map);
  } catch (_) {
    return const {};
  }
});
