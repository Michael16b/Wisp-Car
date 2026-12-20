import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';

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
  late final AnimationController _carMotion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _carMotion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(activeVehiclesProvider);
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
    required this.onTap,
  });
  final Vehicle vehicle;
  final Animation<double> motion;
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
                left: 20,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'KILOMÉTRAGE',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: .52),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${NumberFormat('#,##0', 'fr_FR').format(vehicle.currentMileageMeters ~/ 1000)} km',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 20,
                child: SizedBox(
                  height: 126,
                  child: AnimatedBuilder(
                    animation: motion,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(0, math.sin(motion.value * math.pi) * -4),
                      child: child,
                    ),
                    child: CustomPaint(painter: _CarPainter()),
                  ),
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
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 400;
    canvas.save();
    canvas.translate((size.width - 400 * scale) / 2, 0);
    canvas.scale(scale, size.height / 126);
    final glow = Paint()
      ..color = _mint.withValues(alpha: .12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
    canvas.drawOval(const Rect.fromLTWH(55, 96, 290, 22), glow);
    final shadow = Paint()..color = Colors.black.withValues(alpha: .55);
    canvas.drawOval(const Rect.fromLTWH(65, 103, 270, 16), shadow);
    final body = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF0FBFA), Color(0xFF94B9C1)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(const Rect.fromLTWH(0, 25, 400, 90));
    final shape = Path()
      ..moveTo(48, 91)
      ..lineTo(69, 70)
      ..quadraticBezierTo(83, 66, 94, 63)
      ..lineTo(125, 35)
      ..quadraticBezierTo(137, 25, 161, 25)
      ..lineTo(261, 25)
      ..quadraticBezierTo(280, 27, 297, 44)
      ..lineTo(318, 67)
      ..lineTo(345, 76)
      ..quadraticBezierTo(357, 81, 360, 93)
      ..lineTo(355, 102)
      ..lineTo(45, 102)
      ..close();
    canvas.drawPath(shape, body);
    final glass = Paint()..color = const Color(0xFF183142);
    final windows = Path()
      ..moveTo(104, 63)
      ..lineTo(132, 38)
      ..quadraticBezierTo(139, 33, 155, 33)
      ..lineTo(198, 33)
      ..lineTo(198, 63)
      ..close()
      ..moveTo(208, 33)
      ..lineTo(259, 33)
      ..quadraticBezierTo(271, 34, 283, 47)
      ..lineTo(297, 63)
      ..close();
    canvas.drawPath(windows, glass);
    final trim = Paint()
      ..color = _aqua
      ..strokeWidth = 2;
    canvas.drawLine(const Offset(203, 33), const Offset(203, 65), trim);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(331, 82, 21, 8),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFFF826B),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(56, 82, 17, 7),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFFFE6A0),
    );
    for (final x in [113.0, 293.0]) {
      canvas.drawCircle(
        Offset(x, 99),
        23,
        Paint()..color = const Color(0xFF07101A),
      );
      canvas.drawCircle(
        Offset(x, 99),
        13,
        Paint()..color = const Color(0xFF698493),
      );
      canvas.drawCircle(
        Offset(x, 99),
        6,
        Paint()..color = const Color(0xFF172936),
      );
      canvas.drawCircle(
        Offset(x, 99),
        23,
        Paint()
          ..color = _aqua.withValues(alpha: .7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CarPainter oldDelegate) => false;
}
