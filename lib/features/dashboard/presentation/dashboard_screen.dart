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
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../../vehicles/data/sketchfab_catalog.dart';

const _mint = Color(0xFF52E0A7);
const _aqua = Color(0xFF73DDF1);
const _ink = Color(0xFF09131F);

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
      return _FirstCarView(onAdd: () => context.push('/vehicles/new'));
    }

    final car = cars.first;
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
    final monthTrips = (trips.valueOrNull ?? const <Trip>[])
        .where(
          (item) =>
              item.vehicleId == car.id && !item.tripDate.isBefore(monthStart),
        )
        .toList();
    final monthCharges = (charges.valueOrNull ?? const <ChargingSession>[])
        .where(
          (item) =>
              item.vehicleId == car.id &&
              !item.sessionDate.isBefore(monthStart),
        );
    final monthFuels = (fuels.valueOrNull ?? const <FuelSession>[]).where(
      (item) =>
          item.vehicleId == car.id && !item.sessionDate.isBefore(monthStart),
    );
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
                    sketchfabModel: sketchfab,
                    rangeKm: rangeKm,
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
                          label: 'KILOMÈTRES',
                          value: (distanceMeters / 1000).toStringAsFixed(0),
                          suffix: 'km',
                          icon: Icons.route_rounded,
                          color: _aqua,
                        ),
                        _StatCard(
                          label: 'INDEMNITÉS',
                          value: euros.format(calculatedCents / 100),
                          suffix: '',
                          icon: Icons.account_balance_wallet_outlined,
                          color: _mint,
                        ),
                        _StatCard(
                          label: 'REMBOURSÉ',
                          value: euros.format(reimbursedCents / 100),
                          suffix: '',
                          icon: Icons.task_alt_rounded,
                          color: const Color(0xFFFFC56E),
                        ),
                        _StatCard(
                          label: 'ÉNERGIE',
                          value: euros.format(energyCents / 100),
                          suffix: '',
                          icon: Icons.bolt_rounded,
                          color: const Color(0xFFB9A4FF),
                        ),
                      ];
                      return GridView.count(
                        crossAxisCount: wide ? 4 : 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: wide ? 1.1 : 1.25,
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
                    ...latestTrips.take(3).map((trip) => _TripRow(trip: trip)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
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
    required this.sketchfabModel,
    required this.rangeKm,
    required this.batteryPercent,
    required this.onTap,
  });
  final Vehicle vehicle;
  final Animation<double> motion;
  final bool show3d;
  final SketchfabModel? sketchfabModel;
  final int? rangeKm;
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
              Positioned(
                left: 18,
                right: 18,
                bottom: 14,
                child: Row(
                  children: [
                    _VehicleFact(
                      label: 'KILOMÉTRAGE',
                      value:
                          '${NumberFormat('#,##0', 'fr_FR').format(vehicle.currentMileageMeters ~/ 1000)} km',
                    ),
                    const Spacer(),
                    _VehicleFact(
                      label: batteryPercent != null
                          ? 'BATTERIE · $batteryPercent %'
                          : vehicle.energyType == 'electric' && rangeKm != null
                          ? 'AUTONOMIE WLTP'
                          : 'AUTONOMIE ESTIMÉE',
                      value: rangeKm == null ? 'À renseigner' : '$rangeKm km',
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
                      : CustomPaint(painter: _CarPainter(angle: 0)),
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
    required this.label,
    required this.value,
    required this.suffix,
    required this.icon,
    required this.color,
  });
  final String label, value, suffix;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFF111E2C),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withValues(alpha: .055)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 17),
            const Spacer(),
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ],
        ),
        const Spacer(),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: -.6,
            ),
          ),
        ),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white.withValues(alpha: .5),
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: .9,
          ),
        ),
      ],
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
    color: const Color(0xFF111E2C),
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
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    ),
  );
}

class _TripRow extends StatelessWidget {
  const _TripRow({required this.trip});
  final Trip trip;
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
        color: const Color(0xFF111E2C),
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
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                Text(
                  '${DateFormat('d MMM', 'fr_FR').format(trip.tripDate)} · ${(trip.distanceMeters / 1000).toStringAsFixed(1)} km',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .48),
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
      color: const Color(0xFF111E2C),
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
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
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
            const Spacer(),
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(colors: [_mint, _aqua]),
              ),
              child: const Icon(
                Icons.directions_car_filled_rounded,
                size: 34,
                color: _ink,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'On commence par\nvotre voiture.',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontSize: 36, height: 1.08),
            ),
            const SizedBox(height: 12),
            Text(
              'Choisissez votre modèle et Wisp Car préparera votre espace. Vous pourrez compléter les détails plus tard.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Ajouter ma voiture'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    ),
  );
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
