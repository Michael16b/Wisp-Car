import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../../vehicles/data/sketchfab_catalog.dart';
import '../../vehicles/presentation/vehicle_brand_logo.dart';

const _mint = Color(0xFF52E0A7);
const _aqua = Color(0xFF73DDF1);

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _carMotion;

  @override
  void initState() {
    super.initState();
    _carMotion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _loadCarViewPreference();
  }

  Future<void> _loadCarViewPreference() async {
    final json = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('vehicle_visual_3d');
    if (!mounted || json == null) return;
    try {
      final enabled = (jsonDecode(json) as Map<String, dynamic>)['enabled'];
      if (enabled is bool) {
        ref.read(vehicleVisual3dProvider.notifier).state = enabled;
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _carMotion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(activeVehiclesProvider);
    final show3dVehicle = ref.watch(vehicleVisual3dProvider);
    final units =
        ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits();
    final trips = ref.watch(tripsProvider);
    final charges = ref.watch(chargingSessionsProvider);
    final fuels = ref.watch(fuelSessionsProvider);
    final snapshots = [vehicles, trips, charges, fuels];
    if (snapshots.any((value) => value.isLoading && !value.hasValue)) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final error = snapshots.where((value) => value.hasError).firstOrNull;
    if (error != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off_rounded, size: 42),
                const SizedBox(height: 12),
                const Text('Impossible de lire vos données locales.'),
                TextButton(
                  onPressed: () {
                    ref.invalidate(activeVehiclesProvider);
                    ref.invalidate(tripsProvider);
                    ref.invalidate(chargingSessionsProvider);
                    ref.invalidate(fuelSessionsProvider);
                  },
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final cars = vehicles.valueOrNull ?? const <Vehicle>[];
    if (cars.isEmpty) {
      return _FirstCarView(
        onAdd: () => context.push('/vehicles/new?setup=true'),
      );
    }

    final car = cars.first;
    final carImage = show3dVehicle
        ? null
        : ref
              .watch(vehicleImageProvider('${car.brand} ${car.model}'))
              .valueOrNull;
    final platformSupportsViewer =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
    final sketchfab = show3dVehicle && platformSupportsViewer
        ? ref
              .watch(sketchfabModelProvider('${car.brand} ${car.model}'))
              .valueOrNull
        : null;
    final carCharges =
        (charges.valueOrNull ?? const <ChargingSession>[])
            .where((session) => session.vehicleId == car.id)
            .toList()
          ..sort((a, b) => b.sessionDate.compareTo(a.sessionDate));
    final lastCharge = carCharges.firstOrNull;
    final carFills =
        (fuels.valueOrNull ?? const <FuelSession>[])
            .where(
              (session) =>
                  session.vehicleId == car.id && session.isCompleteFill,
            )
            .toList()
          ..sort((a, b) => b.sessionDate.compareTo(a.sessionDate));
    final lastFullFill = carFills.firstOrNull;
    final healthPermille = (1000 - (car.batteryDegradationPermille ?? 0)).clamp(
      0,
      1000,
    );
    final wltpRangeKm = car.wltpRangeMeters == null
        ? null
        : ((car.wltpRangeMeters! * healthPermille / 1000000).round());
    final batteryRangeKm =
        car.batteryUsableWh == null ||
            car.referenceConsumptionWhPerKm == null ||
            car.referenceConsumptionWhPerKm! <= 0
        ? null
        : ((car.batteryUsableWh! * healthPermille / 1000) /
                  car.referenceConsumptionWhPerKm!)
              .round();
    final fullElectricRangeKm = wltpRangeKm == null
        ? batteryRangeKm
        : batteryRangeKm == null
        ? wltpRangeKm
        : math.min(wltpRangeKm, batteryRangeKm);
    final batteryPermille = lastCharge?.batteryEndPermille;
    final electricRangeKm = fullElectricRangeKm == null
        ? null
        : batteryPermille == null
        ? fullElectricRangeKm
        : fullElectricRangeKm * batteryPermille ~/ 1000;
    final fuelRangeKm =
        lastFullFill == null ||
            car.tankCapacityMl == null ||
            car.referenceConsumptionWhPerKm == null ||
            car.referenceConsumptionWhPerKm! <= 0 ||
            car.currentMileageMeters < lastFullFill.mileageMeters
        ? null
        : ((car.tankCapacityMl! / 1000 -
                      (car.currentMileageMeters - lastFullFill.mileageMeters) /
                          1000 *
                          car.referenceConsumptionWhPerKm! /
                          1000) /
                  (car.referenceConsumptionWhPerKm! / 1000))
              .clamp(0, double.infinity)
              .round();
    final rangeKm = car.energyType == 'electric'
        ? electricRangeKm
        : car.energyType == 'hybrid'
        ? (electricRangeKm == null
              ? fuelRangeKm
              : fuelRangeKm == null
              ? electricRangeKm
              : electricRangeKm + fuelRangeKm)
        : fuelRangeKm;
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month);
    final monthEnd = DateTime(now.year, now.month + 1);
    final monthTrips = (trips.valueOrNull ?? const <Trip>[])
        .where(
          (item) =>
              !item.tripDate.isBefore(monthStart) &&
              item.tripDate.isBefore(monthEnd),
        )
        .toList();
    final monthCharges = (charges.valueOrNull ?? const <ChargingSession>[])
        .where(
          (item) =>
              !item.sessionDate.isBefore(monthStart) &&
              item.sessionDate.isBefore(monthEnd),
        )
        .toList();
    final monthFuels = (fuels.valueOrNull ?? const <FuelSession>[])
        .where(
          (item) =>
              !item.sessionDate.isBefore(monthStart) &&
              item.sessionDate.isBefore(monthEnd),
        )
        .toList();
    final distanceMeters = monthTrips.fold<int>(
      0,
      (sum, trip) => sum + trip.distanceMeters,
    );
    final calculatedCents = monthTrips.fold<int>(
      0,
      (sum, trip) => sum + trip.mileageAmountCents,
    );
    final reimbursedCents = monthTrips.fold<int>(
      0,
      (sum, trip) => sum + trip.reimbursedAmountCents,
    );
    final energyCents =
        monthCharges.fold<int>(
          0,
          (sum, item) =>
              sum + (item.amountPaidCents ?? item.estimatedAmountCents ?? 0),
        ) +
        monthFuels.fold<int>(0, (sum, item) => sum + item.totalPaidCents);
    final latestTrips = [...monthTrips]
      ..sort((a, b) => b.tripDate.compareTo(a.tripDate));
    final monthName = DateFormat('MMMM yyyy', 'fr_FR').format(now);
    final euros = NumberFormat.currency(
      locale: 'fr_FR',
      symbol: '€',
      decimalDigits: 0,
    );

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
              sliver: SliverList.list(
                children: [
                  _TopLine(onVehicles: () => context.push('/vehicles')),
                  const SizedBox(height: 26),
                  Text(
                    'VOTRE ESPACE DE CONDUITE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: _mint,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Tout roule.',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 34,
                      letterSpacing: -1.2,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _VehicleShowcase(
                    vehicle: car,
                    motion: _carMotion,
                    show3d: show3dVehicle,
                    imageUrl: carImage,
                    sketchfabModel: sketchfab,
                    rangeKm: rangeKm,
                    distanceUnit: units.distance,
                    convertKm: units.fromKm,
                    batteryPercent: batteryPermille == null
                        ? null
                        : (batteryPermille / 10).round(),
                    onTap: () => context.push('/vehicles'),
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Ce mois-ci',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 21),
                        ),
                      ),
                      Text(
                        monthName,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: _aqua),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth > 600;
                      final tiles = [
                        _StatCard(
                          key: const ValueKey('monthly-kilometers'),
                          label: 'KILOMÈTRES',
                          value: units
                              .fromKm(distanceMeters / 1000)
                              .toStringAsFixed(0),
                          suffix: units.distance,
                          icon: Icons.route_rounded,
                          color: _aqua,
                          onTap: () => _showMonthlyDetailSheet(
                            context,
                            title: 'Kilomètres parcourus',
                            total:
                                '${units.fromKm(distanceMeters / 1000).toStringAsFixed(1)} ${units.distance}',
                            details: monthTrips
                                .map(
                                  (trip) => _MonthlyDetail(
                                    date: trip.tripDate,
                                    title: _monthlyRouteTitle(trip),
                                    subtitle:
                                        '${_carName(cars, trip.vehicleId)} · ${trip.tripType == 'professional' ? 'Professionnel' : 'Personnel'}',
                                    value:
                                        '${units.fromKm(trip.distanceMeters / 1000).toStringAsFixed(1)} ${units.distance}',
                                    icon: Icons.route_rounded,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        _StatCard(
                          key: const ValueKey('monthly-allowances'),
                          label: 'INDEMNITÉS',
                          value: euros.format(calculatedCents / 100),
                          suffix: '',
                          icon: Icons.account_balance_wallet_outlined,
                          color: _mint,
                          onTap: () => _showMonthlyDetailSheet(
                            context,
                            title: 'Indemnités calculées',
                            total: euros.format(calculatedCents / 100),
                            details: monthTrips
                                .where((trip) => trip.mileageAmountCents != 0)
                                .map(
                                  (trip) => _MonthlyDetail(
                                    date: trip.tripDate,
                                    title: _monthlyRouteTitle(trip),
                                    subtitle:
                                        '${_carName(cars, trip.vehicleId)} · ${units.fromKm(trip.distanceMeters / 1000).toStringAsFixed(1)} ${units.distance}',
                                    value: euros.format(
                                      trip.mileageAmountCents / 100,
                                    ),
                                    icon: Icons.account_balance_wallet_outlined,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        _StatCard(
                          key: const ValueKey('monthly-reimbursed'),
                          label: 'REMBOURSÉ',
                          value: euros.format(reimbursedCents / 100),
                          suffix: '',
                          icon: Icons.task_alt_rounded,
                          color: const Color(0xFFFFC56E),
                          onTap: () => _showMonthlyDetailSheet(
                            context,
                            title: 'Remboursements reçus',
                            total: euros.format(reimbursedCents / 100),
                            details: monthTrips
                                .where(
                                  (trip) => trip.reimbursedAmountCents != 0,
                                )
                                .map(
                                  (trip) => _MonthlyDetail(
                                    date: trip.tripDate,
                                    title: _monthlyRouteTitle(trip),
                                    subtitle:
                                        '${_carName(cars, trip.vehicleId)} · ${units.fromKm(trip.distanceMeters / 1000).toStringAsFixed(1)} ${units.distance}',
                                    value: euros.format(
                                      trip.reimbursedAmountCents / 100,
                                    ),
                                    icon: Icons.task_alt_rounded,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        _StatCard(
                          key: const ValueKey('monthly-energy'),
                          label: 'ÉNERGIE',
                          value: euros.format(energyCents / 100),
                          suffix: '',
                          icon: Icons.bolt_rounded,
                          color: const Color(0xFFB9A4FF),
                          onTap: () => _showMonthlyDetailSheet(
                            context,
                            title: 'Dépenses d’énergie',
                            total: euros.format(energyCents / 100),
                            details: [
                              ...monthCharges.map((charge) {
                                final amount =
                                    charge.amountPaidCents ??
                                    charge.estimatedAmountCents ??
                                    0;
                                final kwh = charge.energyWh == null
                                    ? null
                                    : units.fromKwh(charge.energyWh! / 1000);
                                return _MonthlyDetail(
                                  date: charge.sessionDate,
                                  title: kwh == null
                                      ? 'Recharge'
                                      : 'Recharge · ${kwh.toStringAsFixed(1)} ${units.energy}',
                                  subtitle:
                                      '${_carName(cars, charge.vehicleId)} · payé ${euros.format(amount / 100)}${charge.loyaltyValueCents > 0 ? ' · cagnotte ${euros.format(charge.loyaltyValueCents / 100)}' : ''}',
                                  value: euros.format(amount / 100),
                                  icon: Icons.bolt_rounded,
                                );
                              }),
                              ...monthFuels.map(
                                (fuel) => _MonthlyDetail(
                                  date: fuel.sessionDate,
                                  title:
                                      'Plein · ${units.fromLitres(fuel.quantityMl / 1000).toStringAsFixed(1)} ${units.volume}',
                                  subtitle:
                                      '${_carName(cars, fuel.vehicleId)} · ${fuel.fuelType}',
                                  value: euros.format(
                                    fuel.totalPaidCents / 100,
                                  ),
                                  icon: Icons.local_gas_station_rounded,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ];
                      return GridView.count(
                        crossAxisCount: wide ? 4 : 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: wide ? 1.55 : 1.25,
                        children: tiles,
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Raccourcis',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: 21),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.add_road_rounded,
                          label: 'Trajet',
                          tint: _mint,
                          onTap: () => context.push('/trips/new'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.bolt_rounded,
                          label: 'Énergie',
                          tint: _aqua,
                          onTap: () => context.go('/energy'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.directions_car_filled_rounded,
                          label: 'Garage',
                          tint: const Color(0xFFFFC56E),
                          onTap: () => context.push('/vehicles'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Derniers trajets',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 21),
                        ),
                      ),
                      if (latestTrips.isNotEmpty)
                        TextButton(
                          onPressed: () => context.go('/trips'),
                          child: const Text('Tout voir'),
                        ),
                    ],
                  ),
                  if (latestTrips.isEmpty)
                    _NoTrips(onAdd: () => context.push('/trips/new'))
                  else
                    ...latestTrips
                        .take(3)
                        .map(
                          (trip) => _TripRow(
                            trip: trip,
                            distance: units.fromKm(trip.distanceMeters / 1000),
                            unit: units.distance,
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _carName(List<Vehicle> cars, String vehicleId) =>
    cars.where((car) => car.id == vehicleId).firstOrNull?.name ?? 'Véhicule';

String _monthlyRouteTitle(Trip trip) {
  final places = [
    trip.departure,
    trip.destination,
  ].whereType<String>().where((place) => place.trim().isNotEmpty).toList();
  return places.isEmpty ? 'Trajet sans adresse' : places.join(' → ');
}

void _showMonthlyDetailSheet(
  BuildContext context, {
  required String title,
  required String total,
  required List<_MonthlyDetail> details,
}) {
  details.sort((a, b) => b.date.compareTo(a.date));
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: .72,
      minChildSize: .4,
      maxChildSize: .95,
      builder: (context, scrollController) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  total,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: details.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('Aucune opération enregistrée ce mois-ci.'),
                    ),
                  )
                : ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: details.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final detail = details[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(detail.icon, size: 19),
                          ),
                          title: Text(
                            detail.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            '${DateFormat('d MMM yyyy', 'fr_FR').format(detail.date)} · ${detail.subtitle}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Text(
                            detail.value,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    ),
  );
}

class _MonthlyDetail {
  const _MonthlyDetail({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.icon,
  });

  final DateTime date;
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
}

class _TopLine extends StatelessWidget {
  const _TopLine({required this.onVehicles});
  final VoidCallback onVehicles;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(
          'assets/brand/wisp-car-icon.png',
          width: 42,
          height: 42,
        ),
      ),
      const SizedBox(width: 11),
      Text(
        'Wisp Car',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20),
      ),
      const Spacer(),
      IconButton.filledTonal(
        onPressed: onVehicles,
        tooltip: 'Mon garage',
        icon: const Icon(Icons.directions_car_filled_outlined),
      ),
    ],
  );
}

class _VehicleShowcase extends StatelessWidget {
  const _VehicleShowcase({
    required this.vehicle,
    required this.motion,
    required this.show3d,
    required this.imageUrl,
    required this.sketchfabModel,
    required this.rangeKm,
    required this.distanceUnit,
    required this.convertKm,
    required this.batteryPercent,
    required this.onTap,
  });
  final Vehicle vehicle;
  final Animation<double> motion;
  final bool show3d;
  final String? imageUrl;
  final SketchfabModel? sketchfabModel;
  final int? rangeKm;
  final String distanceUnit;
  final double Function(double km) convertKm;
  final int? batteryPercent;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final name = [
      vehicle.brand,
      vehicle.model,
    ].where((value) => value.trim().isNotEmpty).join(' ');
    final title = name.isEmpty ? vehicle.name : name;
    final kind = switch (vehicle.energyType) {
      'electric' => 'Électrique',
      'hybrid' => 'Hybride',
      _ => 'Thermique',
    };
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
          height: 238,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1B3444), Color(0xFF101D2D), Color(0xFF0D2929)],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: .08)),
            boxShadow: [
              BoxShadow(
                color: _mint.withValues(alpha: .10),
                blurRadius: 36,
                offset: const Offset(12, 14),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -40,
                top: -90,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _aqua.withValues(alpha: .09),
                      width: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 20,
                top: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    kind.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                      color: _aqua,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                top: 20,
                right: 116,
                child: Row(
                  children: [
                    VehicleBrandLogo(
                      brand: vehicle.brand.trim().isNotEmpty
                          ? vehicle.brand.trim()
                          : vehicle.name.trim().split(RegExp(r'\s+')).first,
                      size: 42,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.4,
                            ),
                          ),
                          if (vehicle.year != null)
                            Text(
                              '${vehicle.year}',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: .58),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 14,
                child: Row(
                  children: [
                    _VehicleFact(
                      label: 'KILOMÉTRAGE',
                      value:
                          '${NumberFormat('#,##0', 'fr_FR').format(convertKm(vehicle.currentMileageMeters / 1000).round())} $distanceUnit',
                    ),
                    const Spacer(),
                    _VehicleFact(
                      label: batteryPercent != null
                          ? 'BATTERIE · $batteryPercent %'
                          : vehicle.energyType == 'electric' && rangeKm != null
                          ? 'AUTONOMIE WLTP'
                          : 'AUTONOMIE ESTIMÉE',
                      value: rangeKm == null
                          ? 'À renseigner'
                          : '${convertKm(rangeKm!.toDouble()).round()} $distanceUnit',
                      alignEnd: true,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 44,
                child: SizedBox(
                  height: 126,
                  child: show3d && sketchfabModel != null
                      ? _SketchfabEmbed(model: sketchfabModel!)
                      : show3d
                      ? AnimatedBuilder(
                          animation: motion,
                          builder: (context, _) {
                            final angle = (motion.value - .5) * .22;
                            return Transform.translate(
                              offset: Offset(
                                0,
                                math.sin(motion.value * math.pi) * -4,
                              ),
                              child: CustomPaint(
                                painter: _CarPainter(angle: angle),
                              ),
                            );
                          },
                        )
                      : imageUrl != null
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 44),
                          child: Image.network(
                            imageUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) =>
                                const _FlatCarIllustration(),
                          ),
                        )
                      : const _FlatCarIllustration(),
                ),
              ),
              Positioned(
                right: 18,
                bottom: 17,
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 17,
                  color: Colors.white.withValues(alpha: .55),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SketchfabEmbed extends StatefulWidget {
  const _SketchfabEmbed({required this.model});
  final SketchfabModel model;
  @override
  State<_SketchfabEmbed> createState() => _SketchfabEmbedState();
}

class _SketchfabEmbedState extends State<_SketchfabEmbed> {
  late final WebViewController _controller;
  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadRequest(widget.model.embedUri);
  }

  @override
  void didUpdateWidget(covariant _SketchfabEmbed oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.model.uid != widget.model.uid) {
      _controller.loadRequest(widget.model.embedUri);
    }
  }

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(14),
    child: WebViewWidget(controller: _controller),
  );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.suffix,
    required this.icon,
    required this.color,
    required this.onTap,
  });
  final String label, value, suffix;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: .4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 17),
                const Spacer(),
                Icon(
                  Icons.chevron_right_rounded,
                  color: color.withValues(alpha: .8),
                  size: 17,
                ),
              ],
            ),
            const Spacer(),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -.6,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: .9,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _VehicleFact extends StatelessWidget {
  const _VehicleFact({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });
  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: alignEnd
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          color: Colors.white.withValues(alpha: .52),
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
        ),
      ),
      const SizedBox(height: 3),
      Text(
        value,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ],
  );
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.tint,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final Color tint;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Column(
          children: [
            Icon(icon, size: 21, color: tint),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _TripRow extends StatelessWidget {
  const _TripRow({
    required this.trip,
    required this.distance,
    required this.unit,
  });
  final Trip trip;
  final double distance;
  final String unit;
  @override
  Widget build(BuildContext context) {
    final route = [
      trip.departure,
      trip.destination,
    ].whereType<String>().where((s) => s.isNotEmpty).join('  →  ');
    final title = route.isEmpty ? 'Déplacement' : route;
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Container(
            width: 37,
            height: 37,
            decoration: BoxDecoration(
              color: _mint.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.navigation_rounded, color: _mint, size: 18),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  '${DateFormat('d MMM', 'fr_FR').format(trip.tripDate)} · ${distance.toStringAsFixed(1)} $unit',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Text(
            NumberFormat.currency(
              locale: 'fr_FR',
              symbol: '€',
              decimalDigits: 0,
            ).format(trip.mileageAmountCents / 100),
            style: const TextStyle(color: _mint, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _NoTrips extends StatelessWidget {
  const _NoTrips({required this.onAdd});
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      children: [
        const Icon(Icons.route_outlined, color: _aqua),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Vos trajets enregistrés apparaîtront ici.',
            style: TextStyle(fontSize: 13),
          ),
        ),
        IconButton(
          onPressed: onAdd,
          icon: const Icon(Icons.add_circle_outline, color: _mint),
        ),
      ],
    ),
  );
}

class _FirstCarView extends StatelessWidget {
  const _FirstCarView({required this.onAdd});
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/brand/wisp-car-icon.png',
                        width: 42,
                        height: 42,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Text(
                      'Wisp Car',
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF173747),
                        Color(0xFF0D252B),
                        Color(0xFF112132),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: _aqua.withValues(alpha: .14)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: _mint.withValues(alpha: .13),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.auto_awesome_rounded,
                              color: _mint,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'CONFIGURATION DE VOTRE ESPACE',
                            style: TextStyle(
                              color: _mint,
                              fontSize: 11,
                              letterSpacing: 1.25,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'Tout commence\navec votre voiture.',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontSize: 38,
                              height: 1.03,
                              letterSpacing: -1,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'En quelques étapes, Wisp Car prépare votre garage, votre suivi des trajets et le calcul de vos frais.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const SizedBox(
                        height: 125,
                        width: double.infinity,
                        child: _OnboardingCar(),
                      ),
                      const SizedBox(height: 20),
                      const _SetupBenefit(
                        icon: Icons.route_rounded,
                        title: 'Trajets et indemnités',
                        detail: 'Départs, distances, remboursements',
                      ),
                      const SizedBox(height: 10),
                      const _SetupBenefit(
                        icon: Icons.bolt_rounded,
                        title: 'Coût réel de la voiture',
                        detail: 'Énergie, dépenses et cagnottes',
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: onAdd,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text('Configurer mon espace'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 17),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'Vos données restent sur cet appareil.',
                          style: TextStyle(
                            color: Color(0xFF9BAABD),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _SetupBenefit extends StatelessWidget {
  const _SetupBenefit({
    required this.icon,
    required this.title,
    required this.detail,
  });
  final IconData icon;
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 18, color: _aqua),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            Text(
              detail,
              style: const TextStyle(fontSize: 12, color: Color(0xFF9BAABD)),
            ),
          ],
        ),
      ),
    ],
  );
}

class _OnboardingCar extends StatefulWidget {
  const _OnboardingCar();
  @override
  State<_OnboardingCar> createState() => _OnboardingCarState();
}

class _OnboardingCarState extends State<_OnboardingCar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, child) => Transform.translate(
      offset: Offset(
        math.sin(_controller.value * math.pi * 2) * 7,
        math.sin(_controller.value * math.pi) * -4,
      ),
      child: child,
    ),
    child: const CustomPaint(painter: _FlatCarPainter()),
  );
}

class _FlatCarIllustration extends StatelessWidget {
  const _FlatCarIllustration();
  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _FlatCarPainter(),
    child: const SizedBox.expand(),
  );
}

class _FlatCarPainter extends CustomPainter {
  const _FlatCarPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / 280;
    final left = size.width * .08;
    final top = size.height * .18;
    final width = size.width * .84;
    final height = size.height * .58;
    canvas.drawOval(
      Rect.fromLTWH(
        left + 16 * unit,
        top + height * .78,
        width - 32 * unit,
        14 * unit,
      ),
      Paint()..color = const Color(0x55000000),
    );
    final body = Path()
      ..moveTo(left, top + height * .64)
      ..quadraticBezierTo(
        left + 6 * unit,
        top + height * .50,
        left + 27 * unit,
        top + height * .45,
      )
      ..lineTo(left + 58 * unit, top + height * .39)
      ..lineTo(left + 82 * unit, top + height * .12)
      ..quadraticBezierTo(
        left + 90 * unit,
        top + height * .02,
        left + 112 * unit,
        top + height * .02,
      )
      ..lineTo(left + width * .64, top + height * .10)
      ..quadraticBezierTo(
        left + width * .71,
        top + height * .13,
        left + width * .77,
        top + height * .42,
      )
      ..lineTo(left + width - 12 * unit, top + height * .47)
      ..quadraticBezierTo(
        left + width,
        top + height * .52,
        left + width,
        top + height * .64,
      )
      ..lineTo(left + width - 5 * unit, top + height * .84)
      ..lineTo(left + 8 * unit, top + height * .84)
      ..close();
    canvas.drawPath(body, Paint()..color = const Color(0xFF72D7CB));
    final windows = Path()
      ..moveTo(left + 66 * unit, top + height * .39)
      ..lineTo(left + 88 * unit, top + height * .12)
      ..quadraticBezierTo(
        left + 92 * unit,
        top + height * .08,
        left + 108 * unit,
        top + height * .08,
      )
      ..lineTo(left + 124 * unit, top + height * .10)
      ..lineTo(left + 124 * unit, top + height * .39)
      ..close()
      ..moveTo(left + 130 * unit, top + height * .10)
      ..lineTo(left + width * .61, top + height * .15)
      ..quadraticBezierTo(
        left + width * .66,
        top + height * .17,
        left + width * .70,
        top + height * .39,
      )
      ..close();
    canvas.drawPath(windows, Paint()..color = const Color(0xFF153348));
    for (final x in [left + width * .24, left + width * .75]) {
      canvas.drawCircle(
        Offset(x, top + height * .77),
        17 * unit,
        Paint()..color = const Color(0xFF101A27),
      );
      canvas.drawCircle(
        Offset(x, top + height * .77),
        8 * unit,
        Paint()..color = const Color(0xFF9AB4B7),
      );
      canvas.drawCircle(
        Offset(x, top + height * .77),
        3 * unit,
        Paint()..color = const Color(0xFF405766),
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left + 7 * unit, top + height * .57, 14 * unit, 8 * unit),
        Radius.circular(4 * unit),
      ),
      Paint()..color = const Color(0xFFFFE9A5),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          left + width - 18 * unit,
          top + height * .57,
          11 * unit,
          8 * unit,
        ),
        Radius.circular(4 * unit),
      ),
      Paint()..color = const Color(0xFFFF8578),
    );
  }

  @override
  bool shouldRepaint(covariant _FlatCarPainter oldDelegate) => false;
}

class _CarPainter extends CustomPainter {
  const _CarPainter({required this.angle});
  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    final unit = math.min(size.width / 4.8, size.height / 2.4).toDouble();
    final yaw = angle - .30;
    const pitch = .46;
    final cy = math.cos(yaw), sy = math.sin(yaw);
    final cp = math.cos(pitch), sp = math.sin(pitch);
    final camera = 5.2;
    final center = Offset(size.width / 2, size.height * .76);
    final transformed = <_Point3, _Point3>{};

    _Point3 rotate(_Point3 point) => transformed.putIfAbsent(point, () {
      final rx = point.x * cy + point.z * sy;
      final rz = -point.x * sy + point.z * cy;
      return _Point3(rx, point.y * cp - rz * sp, point.y * sp + rz * cp);
    });

    Offset project(_Point3 point) {
      final p = rotate(point);
      final perspective = camera / (camera - p.z);
      return Offset(
        center.dx + p.x * unit * perspective,
        center.dy - p.y * unit * perspective,
      );
    }

    Path polygon(List<_Point3> points) {
      final path = Path()
        ..moveTo(project(points.first).dx, project(points.first).dy);
      for (final point in points.skip(1)) {
        final offset = project(point);
        path.lineTo(offset.dx, offset.dy);
      }
      return path..close();
    }

    const x = 1.58, z = .92, low = .20, high = .76;
    final body = <List<_Point3>>[
      [
        const _Point3(-x, low, -z),
        const _Point3(x, low, -z),
        const _Point3(x, low, z),
        const _Point3(-x, low, z),
      ],
      [
        const _Point3(-x, low, -z),
        const _Point3(-x, low, z),
        const _Point3(-x, high, z * .76),
        const _Point3(-x, high, -z * .76),
      ],
      [
        const _Point3(x, low, -z),
        const _Point3(x, high, -z * .76),
        const _Point3(x, high, z * .76),
        const _Point3(x, low, z),
      ],
      [
        const _Point3(-x, low, -z),
        const _Point3(-x, high, -z * .76),
        const _Point3(x, high, -z * .76),
        const _Point3(x, low, -z),
      ],
      [
        const _Point3(-x, low, z),
        const _Point3(x, low, z),
        const _Point3(x, high, z * .76),
        const _Point3(-x, high, z * .76),
      ],
      [
        const _Point3(-1.04, high, -.54),
        const _Point3(1.04, high, -.54),
        const _Point3(.82, 1.18, -.35),
        const _Point3(-.82, 1.18, -.35),
      ],
      [
        const _Point3(-1.04, high, .54),
        const _Point3(-.82, 1.18, .35),
        const _Point3(.82, 1.18, .35),
        const _Point3(1.04, high, .54),
      ],
      [
        const _Point3(-1.04, high, -.54),
        const _Point3(-.82, 1.18, -.35),
        const _Point3(-.82, 1.18, .35),
        const _Point3(-1.04, high, .54),
      ],
      [
        const _Point3(1.04, high, -.54),
        const _Point3(1.04, high, .54),
        const _Point3(.82, 1.18, .35),
        const _Point3(.82, 1.18, -.35),
      ],
      [
        const _Point3(-.82, 1.18, -.35),
        const _Point3(.82, 1.18, -.35),
        const _Point3(.82, 1.18, .35),
        const _Point3(-.82, 1.18, .35),
      ],
    ];
    final orderedFaces = body.map((face) {
      final depth =
          face.map((point) => rotate(point).z).reduce((a, b) => a + b) /
          face.length;
      return (points: face, depth: depth);
    }).toList()..sort((a, b) => a.depth.compareTo(b.depth));

    final haze = Paint()
      ..color = _mint.withValues(alpha: .13)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 15),
        width: unit * 3.9,
        height: 15,
      ),
      haze,
    );
    for (final wheel in [
      const _Point3(-1.04, .20, -.58),
      const _Point3(-1.04, .20, .58),
      const _Point3(1.04, .20, -.58),
      const _Point3(1.04, .20, .58),
    ]) {
      final point = project(wheel);
      final radius = unit * .24 * camera / (camera - rotate(wheel).z);
      canvas.drawCircle(
        point,
        radius,
        Paint()..color = const Color(0xFF07101A),
      );
      canvas.drawCircle(
        point,
        radius * .59,
        Paint()..color = const Color(0xFF758A94),
      );
      canvas.drawCircle(
        point,
        radius * .27,
        Paint()..color = const Color(0xFF172936),
      );
      canvas.drawCircle(
        point,
        radius,
        Paint()
          ..color = _aqua.withValues(alpha: .55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
    const faceColors = [
      Color(0xFF637E89),
      Color(0xFFC5DADC),
      Color(0xFF819EA8),
      Color(0xFFD8E9E8),
      Color(0xFFA8C1C4),
      Color(0xFF718C94),
      Color(0xFF213A49),
      Color(0xFF667E88),
      Color(0xFF526D78),
      Color(0xFFE9F4F2),
    ];
    for (var index = 0; index < orderedFaces.length; index++) {
      canvas.drawPath(
        polygon(orderedFaces[index].points),
        Paint()..color = faceColors[index],
      );
    }
    final glass = Paint()..color = const Color(0xFF163242);
    canvas.drawPath(
      polygon(const [
        _Point3(-.91, .80, -.50),
        _Point3(-.72, 1.11, -.33),
        _Point3(-.08, 1.11, -.33),
        _Point3(-.08, .80, -.50),
      ]),
      glass,
    );
    canvas.drawPath(
      polygon(const [
        _Point3(.08, .80, -.50),
        _Point3(.08, 1.11, -.33),
        _Point3(.72, 1.11, -.33),
        _Point3(.91, .80, -.50),
      ]),
      Paint()..color = const Color(0xFF27495A),
    );
    final frontLight = project(const _Point3(-1.48, .48, .90));
    final rearLight = project(const _Point3(1.48, .48, -.90));
    canvas.drawCircle(frontLight, 3, Paint()..color = const Color(0xFFFFE6A0));
    canvas.drawCircle(rearLight, 3, Paint()..color = const Color(0xFFFF826B));
  }

  @override
  bool shouldRepaint(covariant _CarPainter oldDelegate) =>
      oldDelegate.angle != angle;
}

class _Point3 {
  const _Point3(this.x, this.y, this.z);
  final double x, y, z;
}
