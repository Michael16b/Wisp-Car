import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../../core/widgets/empty_state.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import 'vehicle_brand_logo.dart';
import 'vehicles_providers.dart';

class VehiclesScreen extends ConsumerStatefulWidget {
  const VehiclesScreen({super.key});
  @override
  ConsumerState<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends ConsumerState<VehiclesScreen> {
  bool _compact = false;

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(allVehiclesProvider);
    final trips = ref.watch(tripsProvider).valueOrNull ?? const <Trip>[];
    final charges =
        ref.watch(chargingSessionsProvider).valueOrNull ??
        const <ChargingSession>[];
    final fuels =
        ref.watch(fuelSessionsProvider).valueOrNull ?? const <FuelSession>[];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon garage'),
        actions: [
          IconButton(
            tooltip: 'Ajouter une voiture',
            onPressed: () => context.push('/vehicles/new'),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: vehicles.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text('Impossible de charger le garage : $error')),
        data: (items) {
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.directions_car_outlined,
              title: 'Votre garage est prêt',
              message:
                  'Ajoutez une voiture pour suivre ses trajets, ses coûts et sa batterie.',
              actionLabel: 'Ajouter une voiture',
              onAction: () => context.push('/vehicles/new'),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
            children: [
              Text(
                'VOTRE PARC',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${items.length} véhicule${items.length == 1 ? '' : 's'} suivi${items.length == 1 ? '' : 's'}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    icon: Icon(Icons.dashboard_customize_outlined),
                    label: Text('Design'),
                  ),
                  ButtonSegment(
                    value: true,
                    icon: Icon(Icons.view_list_rounded),
                    label: Text('Compact'),
                  ),
                ],
                selected: {_compact},
                onSelectionChanged: (value) =>
                    setState(() => _compact = value.first),
              ),
              const SizedBox(height: 14),
              ...items.map(
                (vehicle) => _compact
                    ? _CompactVehicleCard(
                        vehicle: vehicle,
                        onEdit: () => context.push(
                          '/vehicles/${vehicle.id}/edit',
                          extra: vehicle,
                        ),
                        onActions: () => _showActions(context, ref, vehicle),
                      )
                    : _DesignVehicleCard(
                        vehicle: vehicle,
                        tripItems: trips
                            .where((trip) => trip.vehicleId == vehicle.id)
                            .toList(),
                        chargeItems: charges
                            .where((charge) => charge.vehicleId == vehicle.id)
                            .toList(),
                        fuelItems: fuels
                            .where((fuel) => fuel.vehicleId == vehicle.id)
                            .toList(),
                        onEdit: () => context.push(
                          '/vehicles/${vehicle.id}/edit',
                          extra: vehicle,
                        ),
                        onActions: () => _showActions(context, ref, vehicle),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showActions(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
  ) async {
    final repository = ref.read(vehicleRepositoryProvider);
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: false,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .9,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Theme.of(context).dividerColor.withValues(alpha: .55),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .22),
                blurRadius: 28,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: .12),
                      child: Icon(
                        vehicle.energyType == 'electric'
                            ? Icons.bolt_rounded
                            : Icons.directions_car_filled_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vehicle.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            vehicle.archived
                                ? 'Véhicule archivé'
                                : 'Actions du véhicule',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Fermer',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Divider(color: Theme.of(context).dividerColor),
                const SizedBox(height: 6),
                _VehicleContextAction(
                  icon: Icons.edit_outlined,
                  title: 'Modifier',
                  subtitle: 'Détails et préférences d’affichage',
                  onTap: () => Navigator.pop(context, 'edit'),
                ),
                _VehicleContextAction(
                  icon: vehicle.archived
                      ? Icons.unarchive_outlined
                      : Icons.archive_outlined,
                  title: vehicle.archived
                      ? 'Restaurer du garage'
                      : 'Archiver le véhicule',
                  subtitle: vehicle.archived
                      ? 'Le remettre dans vos véhicules actifs'
                      : 'Masquer sans effacer votre historique',
                  onTap: () => Navigator.pop(
                    context,
                    vehicle.archived ? 'restore' : 'archive',
                  ),
                ),
                _VehicleContextAction(
                  icon: Icons.delete_outline_rounded,
                  title: 'Supprimer',
                  subtitle: 'Retirer le véhicule et ses données',
                  destructive: true,
                  onTap: () => Navigator.pop(context, 'delete'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!context.mounted || action == null) return;
    if (action == 'edit') {
      context.push('/vehicles/${vehicle.id}/edit', extra: vehicle);
    }
    if (action == 'archive') {
      await repository.setArchived(vehicle.id, true);
      return;
    }
    if (action == 'restore') {
      await repository.setArchived(vehicle.id, false);
      return;
    }
    if (action == 'delete') {
      if (!context.mounted) return;
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Supprimer ce véhicule ?'),
          content: const Text(
            'Les trajets, recharges et dépenses rattachés seront supprimés.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Supprimer'),
            ),
          ],
        ),
      );
      if (confirm == true) await repository.deleteById(vehicle.id);
    }
  }
}

class _VehicleContextAction extends StatelessWidget {
  const _VehicleContextAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive
        ? Theme.of(context).colorScheme.error
        : Theme.of(context).colorScheme.primary;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color.withValues(alpha: .11),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color, size: 21),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: destructive ? color : null,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right_rounded, color: color),
      onTap: onTap,
    );
  }
}

class _DesignVehicleCard extends ConsumerWidget {
  const _DesignVehicleCard({
    required this.vehicle,
    required this.tripItems,
    required this.chargeItems,
    required this.fuelItems,
    required this.onEdit,
    required this.onActions,
  });
  final Vehicle vehicle;
  final List<Trip> tripItems;
  final List<ChargingSession> chargeItems;
  final List<FuelSession> fuelItems;
  final VoidCallback onEdit, onActions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = '${vehicle.brand} ${vehicle.model}'.trim();
    final image = ref.watch(vehicleImageProvider(query)).valueOrNull;
    final km =
        tripItems.fold<int>(0, (sum, trip) => sum + trip.distanceMeters) / 1000;
    final earnedCents = tripItems.fold<int>(
      0,
      (sum, trip) => sum + trip.reimbursedAmountCents,
    );
    final kwh =
        chargeItems.fold<int>(
          0,
          (sum, charge) => sum + (charge.energyWh ?? 0),
        ) /
        1000;
    final chargeCount = chargeItems.length + fuelItems.length;
    final degradation = vehicle.batteryDegradationPermille == null
        ? null
        : (vehicle.batteryDegradationPermille! / 10).toStringAsFixed(1);
    final title = [
      vehicle.brand,
      vehicle.model,
    ].where((x) => x.trim().isNotEmpty).join(' ').trim();
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF173344), Color(0xFF12222E), Color(0xFF102824)],
        ),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: .13),
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onEdit,
            child: SizedBox(
              height: 252,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: image == null
                        ? const Padding(
                            padding: EdgeInsets.fromLTRB(50, 62, 50, 24),
                            child: _GarageCarFallback(),
                          )
                        : Image.network(
                            image,
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                            errorBuilder: (_, _, _) =>
                                const _GarageCarFallback(),
                          ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: .48),
                            Colors.transparent,
                            const Color(0xE610222C),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    top: 16,
                    right: 56,
                    child: Row(
                      children: [
                        VehicleBrandLogo(brand: _brandName(vehicle), size: 42),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title.isEmpty ? vehicle.name : title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 21,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '${vehicle.year ?? 'Modèle'} · ${vehicle.energyType == 'electric'
                                    ? 'Électrique'
                                    : vehicle.energyType == 'hybrid'
                                    ? 'Hybride'
                                    : 'Thermique'}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 6,
                    top: 4,
                    child: IconButton(
                      onPressed: onActions,
                      icon: const Icon(
                        Icons.more_horiz_rounded,
                        color: Colors.white,
                      ),
                      tooltip: 'Actions véhicule',
                    ),
                  ),
                  Positioned(
                    left: 18,
                    bottom: 14,
                    child: Text(
                      '${NumberFormat('#,##0', 'fr_FR').format(vehicle.currentMileageMeters ~/ 1000)} km au compteur',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (vehicle.archived)
                    const Positioned(
                      right: 16,
                      bottom: 14,
                      child: Chip(label: Text('Archivé')),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final count = constraints.maxWidth < 380 ? 2 : 4;
                final stats = [
                  (
                    'DISTANCE',
                    '${km.toStringAsFixed(0)} km',
                    Icons.route_rounded,
                  ),
                  (
                    'INDEMNITÉS',
                    '${(earnedCents / 100).toStringAsFixed(0)} €',
                    Icons.account_balance_wallet_outlined,
                  ),
                  (
                    'RECHARGÉ',
                    '${kwh.toStringAsFixed(0)} kWh',
                    Icons.bolt_rounded,
                  ),
                  (
                    'ÉNERGIE',
                    '$chargeCount opération${chargeCount == 1 ? '' : 's'}',
                    Icons.ev_station_outlined,
                  ),
                ];
                return Column(
                  children: [
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: count,
                      childAspectRatio: count == 2 ? 2.8 : 1.6,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 8,
                      children: stats
                          .map(
                            (item) => _GarageStat(
                              label: item.$1,
                              value: item.$2,
                              icon: item.$3,
                            ),
                          )
                          .toList(),
                    ),
                    if (degradation != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.battery_alert_outlined, size: 18),
                          const SizedBox(width: 8),
                          const Text('Santé batterie'),
                          const Spacer(),
                          Text(
                            '${(100 - double.parse(degradation)).clamp(0, 100).toStringAsFixed(1)} %',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value:
                              (100 - double.parse(degradation)).clamp(0, 100) /
                              100,
                          minHeight: 7,
                        ),
                      ),
                    ],
                    if (vehicle.energyType == 'electric' ||
                        vehicle.energyType == 'hybrid') ...[
                      const SizedBox(height: 12),
                      _BatteryLevelControl(vehicle: vehicle),
                    ],
                    const SizedBox(height: 12),
                    SwitchListTile.adaptive(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                      title: const Text('Usage professionnel'),
                      subtitle: Text(
                        vehicle.professionalUse
                            ? 'Les indemnités kilométriques sont calculées pour cette voiture.'
                            : 'Activez le calcul des indemnités sur ses trajets professionnels.',
                      ),
                      value: vehicle.professionalUse,
                      onChanged: (enabled) async {
                        await ref
                            .read(vehicleRepositoryProvider)
                            .updateById(
                              vehicle.id,
                              VehiclesCompanion(
                                professionalUse: Value(enabled),
                                updatedAt: Value(DateTime.now()),
                              ),
                            );
                        ref.invalidate(allVehiclesProvider);
                      },
                    ),
                    if (vehicle.energyType == 'electric' ||
                        vehicle.energyType == 'hybrid') ...[
                      const SizedBox(height: 16),
                      _RoutePerformance(
                        vehicle: vehicle,
                        trips: tripItems,
                        units:
                            ref.watch(trackingUnitsProvider).valueOrNull ??
                            const TrackingUnits(),
                        database: ref.read(appDatabaseProvider),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BatteryLevelControl extends ConsumerWidget {
  const _BatteryLevelControl({required this.vehicle});

  final Vehicle vehicle;

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    var value = (vehicle.currentBatteryPermille ?? 800) / 10;
    final selected = await showDialog<double>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Batterie actuelle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${value.round()} %',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Slider(
                value: value,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${value.round()} %',
                onChanged: (next) => setDialogState(() => value = next),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, value),
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
    if (selected == null) return;
    await ref
        .read(vehicleRepositoryProvider)
        .updateById(
          vehicle.id,
          VehiclesCompanion(
            currentBatteryPermille: Value((selected * 10).round()),
            updatedAt: Value(DateTime.now()),
          ),
        );
    ref.invalidate(allVehiclesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final percent = vehicle.currentBatteryPermille == null
        ? null
        : vehicle.currentBatteryPermille! / 10;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _edit(context, ref),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.battery_charging_full_rounded, size: 18),
                const SizedBox(width: 8),
                const Text('Charge actuelle'),
                const Spacer(),
                Text(
                  percent == null ? 'À renseigner' : '${percent.round()} %',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.edit_outlined, size: 16),
              ],
            ),
            const SizedBox(height: 7),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (percent ?? 0) / 100,
                minHeight: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoutePerformance extends StatelessWidget {
  const _RoutePerformance({
    required this.vehicle,
    required this.trips,
    required this.units,
    required this.database,
  });

  final Vehicle vehicle;
  final List<Trip> trips;
  final TrackingUnits units;
  final AppDatabase database;

  static const _labels = {
    'city': 'Ville',
    'road': 'Route',
    'expressway': 'Voie express',
    'highway': 'Autoroute',
  };

  @override
  Widget build(BuildContext context) => FutureBuilder<String?>(
    future: SettingsRepository(
      database,
    ).getJson('vehicle_consumption_${vehicle.id}'),
    builder: (context, snapshot) {
      Map<String, double> profile = const {};
      final raw = snapshot.data;
      if (raw != null) {
        try {
          profile = (jsonDecode(raw) as Map<String, dynamic>).map(
            (key, value) => MapEntry(key, (value as num).toDouble()),
          );
        } catch (_) {}
      }
      final groups = <String, List<Trip>>{};
      for (final trip in trips) {
        groups.putIfAbsent(trip.roadType, () => []).add(trip);
      }
      if (groups.isEmpty) return const SizedBox.shrink();
      final fallback = (vehicle.referenceConsumptionWhPerKm ?? 0) / 10;
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: .72),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Consommation par type de route',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 3),
            Text(
              'Estimations selon vos trajets enregistrés et les consommations configurées.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            ...groups.entries.map((entry) {
              final km =
                  entry.value.fold<int>(
                    0,
                    (total, trip) => total + trip.distanceMeters,
                  ) /
                  1000;
              final consumption = profile[entry.key] ?? fallback;
              final label = _labels[entry.key] ?? entry.key;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$label · ${entry.value.length} trajet${entry.value.length == 1 ? '' : 's'}',
                      ),
                    ),
                    Text(
                      consumption > 0
                          ? '${consumption.toStringAsFixed(1)} kWh/100 km'
                          : 'À configurer',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${units.fromKm(km).toStringAsFixed(0)} ${units.distance}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      );
    },
  );
}

class _GarageStat extends StatelessWidget {
  const _GarageStat({
    required this.label,
    required this.value,
    required this.icon,
  });
  final String label, value;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(9),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .055),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF74DECF)),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 8,
                  letterSpacing: .6,
                  fontWeight: FontWeight.w800,
                  color: Colors.white60,
                ),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _GarageCarFallback extends StatelessWidget {
  const _GarageCarFallback();
  @override
  Widget build(BuildContext context) =>
      const CustomPaint(painter: _GarageCarPainter());
}

class _GarageCarPainter extends CustomPainter {
  const _GarageCarPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 280, size.height / 120);
    final x = (size.width - 270 * scale) / 2;
    final y = (size.height - 110 * scale) / 2;
    final body = Path()
      ..moveTo(x + 10 * scale, y + 75 * scale)
      ..lineTo(x + 32 * scale, y + 62 * scale)
      ..lineTo(x + 70 * scale, y + 55 * scale)
      ..lineTo(x + 95 * scale, y + 28 * scale)
      ..quadraticBezierTo(
        x + 102 * scale,
        y + 18 * scale,
        x + 120 * scale,
        y + 18 * scale,
      )
      ..lineTo(x + 188 * scale, y + 20 * scale)
      ..lineTo(x + 222 * scale, y + 55 * scale)
      ..lineTo(x + 256 * scale, y + 62 * scale)
      ..quadraticBezierTo(
        x + 270 * scale,
        y + 66 * scale,
        x + 266 * scale,
        y + 88 * scale,
      )
      ..lineTo(x + 16 * scale, y + 88 * scale)
      ..close();
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x + 20 * scale, y + 82 * scale, 230 * scale, 11 * scale),
        Radius.circular(6 * scale),
      ),
      Paint()..color = const Color(0xFF73D7C8),
    );
    canvas.drawPath(body, Paint()..color = const Color(0xFF91E0D3));
    canvas.drawPath(
      Path()
        ..moveTo(x + 82 * scale, y + 55 * scale)
        ..lineTo(x + 103 * scale, y + 30 * scale)
        ..lineTo(x + 147 * scale, y + 30 * scale)
        ..lineTo(x + 147 * scale, y + 55 * scale)
        ..close(),
      Paint()..color = const Color(0xFF1A3546),
    );
    canvas.drawPath(
      Path()
        ..moveTo(x + 155 * scale, y + 30 * scale)
        ..lineTo(x + 185 * scale, y + 31 * scale)
        ..lineTo(x + 210 * scale, y + 55 * scale)
        ..close(),
      Paint()..color = const Color(0xFF1A3546),
    );
    for (final wheelX in [x + 68 * scale, x + 210 * scale]) {
      canvas.drawCircle(
        Offset(wheelX, y + 85 * scale),
        18 * scale,
        Paint()..color = const Color(0xFF101923),
      );
      canvas.drawCircle(
        Offset(wheelX, y + 85 * scale),
        9 * scale,
        Paint()..color = const Color(0xFFB4C7C8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GarageCarPainter oldDelegate) => false;
}

class _CompactVehicleCard extends ConsumerWidget {
  const _CompactVehicleCard({
    required this.vehicle,
    required this.onEdit,
    required this.onActions,
  });
  final Vehicle vehicle;
  final VoidCallback onEdit, onActions;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      onTap: onEdit,
      leading: VehicleBrandLogo(brand: _brandName(vehicle), size: 44),
      title: Text(vehicle.name),
      subtitle: Text(
        '${vehicle.brand} ${vehicle.model}${vehicle.archived ? ' · Archivé' : ''}',
      ),
      trailing: IconButton(
        onPressed: onActions,
        tooltip: 'Actions véhicule',
        icon: const Icon(Icons.more_vert_rounded),
      ),
    ),
  );
}

String _brandName(Vehicle vehicle) {
  final brand = vehicle.brand.trim();
  return brand.isNotEmpty
      ? brand
      : vehicle.name.trim().split(RegExp(r'\s+')).first;
}
