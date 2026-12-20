import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/dashboard_aggregator.dart';

final dashboardPeriodProvider = StateProvider<DashboardFilters>((ref) {
  final now = DateTime.now();
  return DashboardFilters(
    periodStart: DateTime(now.year, now.month, 1),
    periodEnd: DateTime(now.year, now.month + 1, 0, 23, 59, 59),
  );
});

final dashboardVehicleFilterProvider = StateProvider<String?>((ref) => null);
