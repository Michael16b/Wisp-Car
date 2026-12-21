import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/database/app_database.dart';

import '../features/trips/presentation/trip_form_screen.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/energy/presentation/energy_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/api_settings_screen.dart';
import '../features/settings/presentation/tracking_units_screen.dart';
import '../features/statistics/presentation/statistics_screen.dart';
import '../features/trips/presentation/trips_screen.dart';
import '../features/profitability/presentation/profitability_screen.dart';
import '../features/history/presentation/history_screen.dart';
import '../features/backup/presentation/backup_screen.dart';
import '../features/vehicles/presentation/vehicle_form_screen.dart';
import '../features/vehicles/presentation/vehicles_screen.dart';
import '../features/vehicles/presentation/sketchfab_connect_screen.dart';
import '../features/vehicles/presentation/vehicles_providers.dart';
import '../features/mileage/presentation/mileage_settings_screen.dart';
import '../features/loyalty/presentation/loyalty_cards_screen.dart';
import '../features/planning/presentation/planning_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/backup', builder: (context, state) => const BackupScreen()),
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/profitability',
      builder: (context, state) => const ProfitabilityScreen(),
    ),
    GoRoute(
      path: '/trips/new',
      builder: (context, state) => const TripFormScreen(),
    ),
    GoRoute(path: '/energy', redirect: (context, state) => '/trips'),
    GoRoute(
      path: '/settings/mileage',
      builder: (context, state) => const MileageSettingsScreen(),
    ),
    GoRoute(
      path: '/settings/units',
      builder: (context, state) => const TrackingUnitsScreen(),
    ),
    GoRoute(
      path: '/settings/apis',
      builder: (context, state) => const ApiSettingsScreen(),
    ),
    GoRoute(
      path: '/loyalty/cards',
      builder: (context, state) => const LoyaltyCardsScreen(),
    ),
    GoRoute(
      path: '/settings/sketchfab',
      builder: (context, state) => const SketchfabConnectScreen(),
    ),
    GoRoute(
      path: '/trips/:id/edit',
      builder: (context, state) {
        final trip = state.extra;
        if (trip is! Trip) return const TripsScreen();
        return TripFormScreen(trip: trip);
      },
    ),
    GoRoute(
      path: '/vehicles',
      builder: (context, state) => const VehiclesScreen(),
    ),
    GoRoute(
      path: '/vehicles/new',
      builder: (context, state) => VehicleFormScreen(
        experimentalManual: state.uri.queryParameters['mode'] == 'manual',
        onboarding: state.uri.queryParameters['setup'] == 'true',
      ),
    ),
    GoRoute(
      path: '/vehicles/:id/edit',
      builder: (context, state) {
        final vehicle = state.extra;
        if (vehicle is! Vehicle) {
          return const VehiclesScreen();
        }
        return VehicleFormScreen(vehicle: vehicle);
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return WispNavigationShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/trips',
              builder: (context, state) => const EnergyScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/planning',
              builder: (context, state) => const PlanningScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistics',
              builder: (context, state) => const StatisticsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class WispNavigationShell extends ConsumerWidget {
  const WispNavigationShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: 'Accueil',
    ),
    NavigationDestination(
      icon: Icon(Icons.route_outlined),
      selectedIcon: Icon(Icons.route),
      label: 'Trajets',
    ),
    NavigationDestination(
      icon: Icon(Icons.calendar_month_outlined),
      selectedIcon: Icon(Icons.calendar_month_rounded),
      label: 'Planning',
    ),
    NavigationDestination(
      icon: Icon(Icons.insights_outlined),
      selectedIcon: Icon(Icons.insights),
      label: 'Statistiques',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Réglages',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(activeVehiclesProvider);
    final initializing =
        navigationShell.currentIndex == 0 &&
        (vehicles.isLoading && !vehicles.hasValue ||
            vehicles.valueOrNull?.isEmpty == true);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: initializing
          ? null
          : NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
              destinations: destinations,
            ),
    );
  }
}
