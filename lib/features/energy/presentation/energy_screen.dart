import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../../loyalty/presentation/loyalty_providers.dart';
import '../domain/station_loyalty_calculator.dart';
import '../data/open_charge_map_service.dart';
import 'energy_providers.dart';

const _stationConnectorTypes = [
  'Type 2',
  'CCS Combo 2',
  'CHAdeMO',
  'Type 1',
  'Prise domestique',
  'NACS / Tesla',
];

const _defaultLoyaltyCardNames = [
  'TotalEnergies',
  'Carrefour',
  'E.Leclerc',
  'Auchan',
  'Intermarché',
  'Shell',
  'Super U',
];

class EnergyScreen extends ConsumerWidget {
  const EnergyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charging = ref.watch(chargingSessionsProvider);
    final fuel = ref.watch(fuelSessionsProvider);
    final vehicles = ref.watch(activeVehiclesProvider);
    final currentCars = vehicles.valueOrNull ?? const <Vehicle>[];
    final trips = ref.watch(tripsProvider).valueOrNull ?? const <Trip>[];
    final units =
        ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits();
    return Scaffold(
      appBar: AppBar(title: const Text('Trajets & énergie')),
      body: charging.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Chargement impossible : $e')),
        data: (charges) => fuel.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Chargement impossible : $e')),
          data: (fuels) {
            final entries = <_EnergyEntry>[
              ...charges.map(
                (x) => _EnergyEntry(
                  id: x.id,
                  isFuel: false,
                  date: x.sessionDate,
                  vehicleId: x.vehicleId,
                  title: x.energyWh == null
                      ? 'Recharge'
                      : 'Recharge · ${units.fromKwh(x.energyWh! / 1000).toStringAsFixed(1)} ${units.energy}',
                  cents: x.amountPaidCents ?? x.estimatedAmountCents ?? 0,
                  icon: Icons.bolt_rounded,
                  loyaltyCents: x.loyaltyValueCents,
                ),
              ),
              ...fuels.map(
                (x) => _EnergyEntry(
                  id: x.id,
                  isFuel: true,
                  date: x.sessionDate,
                  vehicleId: x.vehicleId,
                  title:
                      'Plein · ${units.fromLitres(x.quantityMl / 1000).toStringAsFixed(1)} ${units.volume}',
                  cents: x.totalPaidCents,
                  icon: Icons.local_gas_station_rounded,
                  loyaltyCents: 0,
                ),
              ),
            ]..sort((a, b) => b.date.compareTo(a.date));
            return vehicles.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('Chargement impossible : $e')),
              data: (cars) {
                final cost = entries.fold<int>(0, (s, x) => s + x.cents);
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            const Icon(Icons.bolt_rounded, size: 32),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Énergie enregistrée',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${(cost / 100).toStringAsFixed(2)} € · ${entries.length} opérations',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Recharges & pleins',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (entries.isEmpty)
                      EmptyState(
                        icon: Icons.ev_station_outlined,
                        title: 'Aucune recharge ou plein',
                        message:
                            'Enregistrez une opération pour suivre les coûts et l’autonomie réelle.',
                      )
                    else
                      ...entries.map((entry) {
                        final car = cars
                            .where((v) => v.id == entry.vehicleId)
                            .firstOrNull;
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Icon(entry.icon)),
                            title: Text(entry.title),
                            subtitle: Text(
                              '${car?.name ?? 'Véhicule'} · ${entry.date.day.toString().padLeft(2, '0')}/${entry.date.month.toString().padLeft(2, '0')}/${entry.date.year}\nPayé ${(entry.cents / 100).toStringAsFixed(2)} € · coût net ${((entry.cents - entry.loyaltyCents).clamp(0, 1 << 60) / 100).toStringAsFixed(2)} €${entry.loyaltyCents > 0 ? ' · +${(entry.loyaltyCents / 100).toStringAsFixed(2)} € fidélité' : ''}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: PopupMenuButton<String>(
                              tooltip: 'Actions sur cette opération',
                              onSelected: (action) async {
                                if (action != 'delete') return;
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text(
                                      'Supprimer cette opération ?',
                                    ),
                                    content: const Text(
                                      'Cette recharge ou ce plein sera retiré des statistiques.',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text('Annuler'),
                                      ),
                                      FilledButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text('Supprimer'),
                                      ),
                                    ],
                                  ),
                                );
                                if (confirmed != true) return;
                                if (entry.isFuel) {
                                  await ref
                                      .read(fuelSessionRepositoryProvider)
                                      .deleteById(entry.id);
                                } else {
                                  await ref
                                      .read(chargingRepositoryProvider)
                                      .deleteById(entry.id);
                                  await ref
                                      .read(loyaltyRepositoryProvider)
                                      .deleteTransactionsForSource(
                                        'charging',
                                        entry.id,
                                      );
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'amount',
                                  enabled: false,
                                  child: Row(
                                    children: [
                                      const Icon(Icons.payments_outlined),
                                      const SizedBox(width: 12),
                                      const Expanded(
                                        child: Text('Montant payé'),
                                      ),
                                      Text(
                                        '${(entry.cents / 100).toStringAsFixed(2)} €',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelLarge,
                                      ),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete_outline_rounded),
                                      SizedBox(width: 12),
                                      Text('Supprimer'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    const SizedBox(height: 20),
                    if (trips.isNotEmpty) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Vos déplacements',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          Text(
                            '${trips.length} trajet${trips.length == 1 ? '' : 's'}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (trips.isEmpty)
                      Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.route_rounded),
                          ),
                          title: const Text(
                            'Commencez votre carnet de trajets',
                          ),
                          subtitle: const Text(
                            'Chaque déplacement calcule vos indemnités et son coût énergétique.',
                          ),
                          trailing: const Icon(Icons.arrow_forward_rounded),
                          onTap: () => context.push('/trips/new'),
                        ),
                      )
                    else
                      ...trips.take(12).map((trip) {
                        final labels = [trip.departure, trip.destination]
                            .whereType<String>()
                            .where((s) => s.isNotEmpty)
                            .toList();
                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.route_rounded),
                            ),
                            title: Text(
                              labels.isEmpty
                                  ? 'Déplacement'
                                  : labels.join(' → '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '${trip.tripDate.day}/${trip.tripDate.month}/${trip.tripDate.year} · ${units.fromKm(trip.distanceMeters / 1000).toStringAsFixed(1)} ${units.distance}',
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (action) async {
                                if (action == 'edit') {
                                  context.push(
                                    '/trips/${trip.id}/edit',
                                    extra: trip,
                                  );
                                }
                                if (action == 'delete') {
                                  final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text(
                                        'Supprimer ce trajet ?',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: const Text('Annuler'),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: const Text('Supprimer'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirmed == true) {
                                    await ref
                                        .read(tripRepositoryProvider)
                                        .deleteById(trip.id);
                                  }
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit_outlined),
                                      SizedBox(width: 12),
                                      Text('Modifier'),
                                    ],
                                  ),
                                ),
                                PopupMenuDivider(),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete_outline_rounded),
                                      SizedBox(width: 12),
                                      Text('Supprimer'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                  ],
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: _EnergyActionDial(
        onEnergy: currentCars.isEmpty
            ? null
            : () => _showAdd(context, ref, currentCars),
        onTrip: () => context.push('/trips/new'),
      ),
    );
  }

  Future<void> _showAdd(
    BuildContext context,
    WidgetRef ref,
    List<Vehicle> cars,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _EnergyForm(cars: cars, ref: ref),
    );
  }
}

class _EnergyActionDial extends StatefulWidget {
  const _EnergyActionDial({required this.onEnergy, required this.onTrip});

  final VoidCallback? onEnergy;
  final VoidCallback onTrip;

  @override
  State<_EnergyActionDial> createState() => _EnergyActionDialState();
}

class _EnergyActionDialState extends State<_EnergyActionDial> {
  bool _expanded = false;

  void _select(VoidCallback? action) {
    setState(() => _expanded = false);
    action?.call();
  }

  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: const Duration(milliseconds: 220),
    curve: Curves.easeOutCubic,
    alignment: Alignment.bottomRight,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_expanded) ...[
          AnimatedSlide(
            duration: const Duration(milliseconds: 180),
            offset: _expanded ? Offset.zero : const Offset(0, .35),
            child: FilledButton.tonalIcon(
              key: const ValueKey('add-energy-button'),
              onPressed: () => _select(widget.onEnergy),
              icon: const Icon(Icons.bolt_rounded),
              label: const Text('Recharge ou plein'),
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSlide(
            duration: const Duration(milliseconds: 220),
            offset: _expanded ? Offset.zero : const Offset(0, .35),
            child: FilledButton.tonalIcon(
              key: const ValueKey('new-trip-button'),
              onPressed: () => _select(widget.onTrip),
              icon: const Icon(Icons.route_rounded),
              label: const Text('Nouveau trajet'),
            ),
          ),
          const SizedBox(height: 8),
        ],
        FloatingActionButton.extended(
          key: const ValueKey('add-actions-menu'),
          heroTag: 'add-actions-menu',
          onPressed: () => setState(() => _expanded = !_expanded),
          icon: AnimatedRotation(
            turns: _expanded ? .125 : 0,
            duration: const Duration(milliseconds: 180),
            child: Icon(_expanded ? Icons.close_rounded : Icons.add_rounded),
          ),
          label: Text(_expanded ? 'Fermer' : 'Ajouter'),
        ),
      ],
    ),
  );
}

class _EnergyEntry {
  const _EnergyEntry({
    required this.id,
    required this.isFuel,
    required this.date,
    required this.vehicleId,
    required this.title,
    required this.cents,
    required this.icon,
    required this.loyaltyCents,
  });
  final String id;
  final bool isFuel;
  final DateTime date;
  final String vehicleId, title;
  final int cents;
  final int loyaltyCents;
  final IconData icon;
}

class _EnergyForm extends StatefulWidget {
  const _EnergyForm({required this.cars, required this.ref});
  final List<Vehicle> cars;
  final WidgetRef ref;
  @override
  State<_EnergyForm> createState() => _EnergyFormState();
}

class _EnergyFormState extends State<_EnergyForm> {
  final _form = GlobalKey<FormState>();
  final _quantity = TextEditingController();
  final _amount = TextEditingController();
  final _loyalty = TextEditingController();
  final _batteryPercent = TextEditingController();
  final _mileage = TextEditingController();
  String _vehicle = '';
  String? _stationId;
  String? _loyaltyProgramId;
  int _profileIndex = 0;
  bool _electric = true;
  bool _applyLoyalty = false;
  bool _loyaltyWasEdited = false;
  bool _saving = false;
  bool _priceWasEdited = false;
  @override
  void initState() {
    super.initState();
    _vehicle = widget.cars.first.id;
    _electric = widget.cars.first.energyType == 'electric';
  }

  @override
  void dispose() {
    _quantity.dispose();
    _amount.dispose();
    _loyalty.dispose();
    _batteryPercent.dispose();
    _mileage.dispose();
    super.dispose();
  }

  double _number(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.')) ?? 0;

  double _quantityValue(TrackingUnits units) => _electric
      ? units.toKwh(_number(_quantity.text))
      : units.toLitres(_number(_quantity.text));

  List<LoyaltyProgram> get _loyaltyPrograms =>
      widget.ref.watch(loyaltyProgramsProvider).valueOrNull ??
      const <LoyaltyProgram>[];

  _StationRules _rules(Station? station) => _StationRules.read(station?.notes);

  Future<void> _selectStation(Station station) async {
    final rules = _rules(station);
    setState(() {
      _stationId = station.id;
      _profileIndex = 0;
      _loyaltyProgramId = rules.programId;
      _applyLoyalty = rules.programId != null && rules.loyaltyEuroPerKwh > 0;
      _loyaltyWasEdited = false;
      _priceWasEdited = false;
      final price = rules.profiles.isNotEmpty
          ? rules.profiles.first.priceEuroPerKwh
          : rules.priceEuroPerKwh;
      if (_electric && _quantity.text.isNotEmpty && price > 0) {
        final units =
            widget.ref.read(trackingUnitsProvider).valueOrNull ??
            const TrackingUnits();
        _amount.text = (_quantityValue(units) * price).toStringAsFixed(2);
        _priceWasEdited = false;
      }
    });
    _refreshAutomaticLoyalty(station);
  }

  double _automaticLoyaltyValue(Station? station, double chargedKwh) {
    final rules = _rules(station);
    if (station == null || rules.loyaltyEuroPerKwh <= 0) return 0;
    final now = DateTime.now();
    final sessions =
        widget.ref.read(chargingSessionsProvider).valueOrNull ??
        const <ChargingSession>[];
    final todayKwh = sessions
        .where(
          (item) =>
              item.stationId == station.id &&
              item.sessionDate.year == now.year &&
              item.sessionDate.month == now.month &&
              item.sessionDate.day == now.day,
        )
        .fold<double>(0, (sum, item) => sum + (item.energyWh ?? 0) / 1000);
    return StationLoyaltyCalculator.rewardEuro(
      chargedKwh: chargedKwh,
      alreadyChargedTodayKwh: todayKwh,
      euroPerKwh: rules.loyaltyEuroPerKwh,
      dailyCapKwh: rules.dailyCapKwh,
      validUntil: rules.validUntil,
      now: now,
    );
  }

  void _refreshAutomaticLoyalty([Station? station]) {
    if (!_electric || !_applyLoyalty || _loyaltyWasEdited) return;
    final selectedStation =
        station ??
        (widget.ref.read(stationsProvider).valueOrNull ?? const <Station>[])
            .where((item) => item.id == _stationId)
            .firstOrNull;
    final units =
        widget.ref.read(trackingUnitsProvider).valueOrNull ??
        const TrackingUnits();
    final amount = _automaticLoyaltyValue(
      selectedStation,
      _quantityValue(units),
    );
    _loyalty.text = amount > 0 ? amount.toStringAsFixed(2) : '';
  }

  Future<void> _chooseStation(List<Station> stations) async {
    final stationItems = [...stations];
    final sessions =
        widget.ref.read(chargingSessionsProvider).valueOrNull ??
        const <ChargingSession>[];
    final programs = await widget.ref
        .read(loyaltyRepositoryProvider)
        .watchPrograms()
        .first;
    if (!mounted) return;
    final recentIds = <String>[];
    for (final session in sessions) {
      final id = session.stationId;
      if (id != null && !recentIds.contains(id)) recentIds.add(id);
    }
    final favoriteOverrides = <String, bool>{};
    final query = TextEditingController();
    List<OpenChargeMapStation> remoteStations = const [];
    bool searchingRemote = false;
    String? remoteError;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final filtered = stationItems
              .where(
                (station) =>
                    station.name.toLowerCase().contains(
                      query.text.toLowerCase(),
                    ) ||
                    (station.address ?? '').toLowerCase().contains(
                      query.text.toLowerCase(),
                    ),
              )
              .toList();
          filtered.sort((a, b) {
            final ar = _rules(a);
            final br = _rules(b);
            final aFavorite = favoriteOverrides[a.id] ?? ar.favorite;
            final bFavorite = favoriteOverrides[b.id] ?? br.favorite;
            final aGroup = aFavorite
                ? 0
                : recentIds.contains(a.id)
                ? 1
                : 2;
            final bGroup = bFavorite
                ? 0
                : recentIds.contains(b.id)
                ? 1
                : 2;
            if (aGroup != bGroup) return aGroup.compareTo(bGroup);
            if (aGroup == 1) {
              return recentIds.indexOf(a.id).compareTo(recentIds.indexOf(b.id));
            }
            return a.name.compareTo(b.name);
          });
          return AlertDialog(
            title: const Text('Choisir une borne'),
            content: SizedBox(
              width: 460,
              height: 440,
              child: Column(
                children: [
                  TextField(
                    controller: query,
                    decoration: const InputDecoration(
                      labelText: 'Rechercher une borne',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: searchingRemote || query.text.trim().length < 2
                          ? null
                          : () async {
                              final key = await _openChargeMapKey(
                                dialogContext,
                              );
                              if (key == null) return;
                              setDialogState(() {
                                searchingRemote = true;
                                remoteError = null;
                                remoteStations = const [];
                              });
                              try {
                                final found = await const OpenChargeMapService()
                                    .search(query.text.trim(), key);
                                if (dialogContext.mounted) {
                                  setDialogState(() => remoteStations = found);
                                }
                              } catch (_) {
                                if (dialogContext.mounted) {
                                  setDialogState(
                                    () => remoteError =
                                        'Recherche indisponible. Vérifiez la clé Open Charge Map et réessayez.',
                                  );
                                }
                              } finally {
                                if (dialogContext.mounted) {
                                  setDialogState(() => searchingRemote = false);
                                }
                              }
                            },
                      icon: searchingRemote
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.public_rounded),
                      label: const Text('Rechercher aussi sur Open Charge Map'),
                    ),
                  ),
                  if (remoteError != null)
                    Text(
                      remoteError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      children: [
                        if (filtered.isEmpty)
                          const ListTile(
                            title: Text('Aucune borne enregistrée'),
                          ),
                        ...filtered.map((station) {
                          final rules = _rules(station);
                          final favorite =
                              favoriteOverrides[station.id] ?? rules.favorite;
                          final recent = recentIds.contains(station.id);
                          return ListTile(
                            leading: Icon(
                              favorite
                                  ? Icons.star_rounded
                                  : recent
                                  ? Icons.history_rounded
                                  : Icons.ev_station_rounded,
                              color: favorite ? const Color(0xFFFFB84D) : null,
                            ),
                            title: Text(station.name),
                            subtitle: Text(
                              [
                                station.address,
                                station.stationType,
                                if (rules.priceEuroPerKwh > 0)
                                  '${rules.priceEuroPerKwh.toStringAsFixed(2)} €/kWh',
                                if (rules.loyaltyEuroPerKwh > 0)
                                  '+${rules.loyaltyEuroPerKwh.toStringAsFixed(2)} €/kWh',
                              ].whereType<String>().join(' · '),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: favorite
                                      ? 'Retirer des favoris'
                                      : 'Ajouter aux favoris',
                                  icon: Icon(
                                    favorite ? Icons.star : Icons.star_border,
                                  ),
                                  onPressed: () async {
                                    final nextFavorite = !favorite;
                                    await _setStationFavorite(
                                      station,
                                      nextFavorite,
                                    );
                                    favoriteOverrides[station.id] =
                                        nextFavorite;
                                    setDialogState(() {});
                                  },
                                ),
                                IconButton(
                                  key: ValueKey('edit-station-${station.id}'),
                                  tooltip: 'Modifier la borne',
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: () async {
                                    final updated = await _createStation(
                                      context,
                                      programs,
                                      station: station,
                                    );
                                    if (updated == null ||
                                        !dialogContext.mounted) {
                                      return;
                                    }
                                    final index = stationItems.indexWhere(
                                      (item) => item.id == updated.id,
                                    );
                                    if (index >= 0) {
                                      setDialogState(
                                        () => stationItems[index] = updated,
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                            onTap: () {
                              _selectStation(station);
                              Navigator.pop(dialogContext);
                            },
                          );
                        }),
                        if (remoteStations.isNotEmpty)
                          const ListTile(
                            title: Text('Bornes Open Charge Map'),
                            subtitle: Text(
                              'Tarifs indicatifs fournis par la communauté, à confirmer auprès de l’opérateur.',
                            ),
                          ),
                        ...remoteStations.map(
                          (remote) => ListTile(
                            leading: const Icon(Icons.public_rounded),
                            title: Text(remote.name),
                            subtitle: Text(
                              [
                                    remote.address,
                                    if (remote.powerKw != null)
                                      'Jusqu’à ${remote.powerKw!.toStringAsFixed(0)} kW',
                                    if (remote.usageCost != null)
                                      remote.usageCost,
                                  ]
                                  .whereType<String>()
                                  .where((part) => part.isNotEmpty)
                                  .join(' · '),
                            ),
                            onTap: () async {
                              final station = await _importRemoteStation(
                                remote,
                              );
                              await _selectStation(station);
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final station = await _createStation(context, programs);
                      if (station != null && dialogContext.mounted) {
                        await _selectStation(station);
                        if (dialogContext.mounted) Navigator.pop(dialogContext);
                      }
                    },
                    icon: const Icon(Icons.add_location_alt_outlined),
                    label: const Text('Ajouter une borne'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 250));
    query.dispose();
  }

  Future<void> _setStationFavorite(Station station, bool favorite) async {
    final rules = _rules(station).copyWith(favorite: favorite);
    await widget.ref
        .read(stationRepositoryProvider)
        .updateById(
          station.id,
          StationsCompanion(notes: Value(rules.encode())),
        );
  }

  Future<String?> _openChargeMapKey(BuildContext context) async {
    final settings = SettingsRepository(widget.ref.read(appDatabaseProvider));
    Future<String?> readKey() async {
      final saved = await settings.getJson('open_charge_map_api');
      if (saved == null) return null;
      try {
        final key =
            (jsonDecode(saved) as Map<String, dynamic>)['key'] as String?;
        if (key != null && key.trim().isNotEmpty) return key.trim();
      } catch (_) {}
      return null;
    }

    final existing = await readKey();
    if (existing != null || !context.mounted) return existing;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Ajoutez votre clé Open Charge Map dans Réglages · Services connectés.',
        ),
      ),
    );
    await context.push<void>('/settings/apis');
    if (!context.mounted) return null;
    return readKey();
  }

  Future<Station> _importRemoteStation(OpenChargeMapStation remote) async {
    final id = 'station-ocm-${remote.id}';
    final existing =
        (widget.ref.read(stationsProvider).valueOrNull ?? const <Station>[])
            .where((station) => station.id == id)
            .firstOrNull;
    if (existing != null) return existing;
    final usageCost = remote.usageCost ?? '';
    final perKwh = RegExp(
      r'(?:€\s*)?([0-9]+(?:[.,][0-9]+)?)\s*(?:€|eur)?\s*(?:/\s*kwh|per\s*kwh)',
      caseSensitive: false,
    ).firstMatch(usageCost)?.group(1);
    final cost = _number(perKwh ?? '0');
    final rules = _StationRules(
      priceEuroPerKwh: cost,
      profiles: remote.powerOptions
          .map(
            (power) => _StationProfile(powerKw: power, priceEuroPerKwh: cost),
          )
          .toList(),
    );
    final station = Station(
      id: id,
      name: remote.name,
      address: remote.address,
      operatorId: null,
      latitude: remote.latitude,
      longitude: remote.longitude,
      stationType: null,
      energyTypes: 'electric',
      notes: rules.encode(),
      createdAt: DateTime.now(),
    );
    await widget.ref
        .read(stationRepositoryProvider)
        .insert(
          StationsCompanion.insert(
            id: station.id,
            name: station.name,
            address: Value(station.address),
            latitude: Value(station.latitude),
            longitude: Value(station.longitude),
            energyTypes: const Value('electric'),
            notes: Value(station.notes),
          ),
        );
    return station;
  }

  Future<Station?> _createStation(
    BuildContext context,
    List<LoyaltyProgram> programs, {
    Station? station,
  }) async {
    final availablePrograms = [...programs];
    final existingRules = _rules(station);
    final name = TextEditingController(text: station?.name ?? '');
    final address = TextEditingController(text: station?.address ?? '');
    final price = TextEditingController(
      text: existingRules.priceEuroPerKwh > 0
          ? existingRules.priceEuroPerKwh.toStringAsFixed(2)
          : '',
    );
    final loyaltyRate = TextEditingController(
      text: existingRules.loyaltyEuroPerKwh > 0
          ? existingRules.loyaltyEuroPerKwh.toStringAsFixed(2)
          : '',
    );
    final dailyCap = TextEditingController(
      text: existingRules.dailyCapKwh > 0
          ? existingRules.dailyCapKwh.toStringAsFixed(2)
          : '',
    );
    final profiles = existingRules.profiles.isEmpty
        ? <_StationProfileDraft>[_StationProfileDraft()]
        : existingRules.profiles
              .map(
                (profile) => _StationProfileDraft(
                  power: profile.powerKw.toStringAsFixed(1),
                  price: profile.priceEuroPerKwh.toStringAsFixed(2),
                ),
              )
              .toList();
    final connectorTypes = (station?.stationType ?? '')
        .split(', ')
        .where((type) => type.trim().isNotEmpty)
        .toSet();
    String? programId = existingRules.programId;
    DateTime? validUntil = existingRules.validUntil;
    Station? created;
    final availableConnectorTypes = [
      ..._stationConnectorTypes,
      ...connectorTypes.where((type) => !_stationConnectorTypes.contains(type)),
    ];
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => Container(
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .9,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Theme.of(context).dividerColor.withValues(alpha: .5),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: .12),
                    child: Icon(
                      Icons.ev_station_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          station == null
                              ? 'Nouvelle borne'
                              : 'Modifier la borne',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          station == null
                              ? 'Tarifs, puissances et fidélité'
                              : 'Modifiez les prises, tarifs et fidélité.',
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Fermer',
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: name,
                        decoration: const InputDecoration(
                          labelText: 'Nom / réseau de la borne',
                        ),
                      ),
                      TextField(
                        controller: address,
                        decoration: const InputDecoration(
                          labelText: 'Adresse (facultative)',
                        ),
                      ),
                      if (_electric) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Types de prise',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Sélectionnez les connecteurs disponibles.',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          children: availableConnectorTypes
                              .map(
                                (connector) => FilterChip(
                                  key: ValueKey('station-connector-$connector'),
                                  label: Text(connector),
                                  selected: connectorTypes.contains(connector),
                                  onSelected: (selected) => setDialogState(() {
                                    if (selected) {
                                      connectorTypes.add(connector);
                                    } else {
                                      connectorTypes.remove(connector);
                                    }
                                  }),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      if (_electric)
                        TextField(
                          controller: price,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Prix de base (€ / kWh)',
                            helperText:
                                'Tarif confirmé par l’opérateur ou votre facture.',
                          ),
                        ),
                      if (_electric) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Profils de recharge',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const Text(
                          'Indiquez les puissances proposées par cette borne.',
                        ),
                        const SizedBox(height: 8),
                        ...profiles.asMap().entries.map(
                          (entry) => Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: entry.value.power,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  decoration: const InputDecoration(
                                    labelText: 'Puissance (kW)',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: entry.value.price,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  decoration: const InputDecoration(
                                    labelText: 'Prix €/kWh',
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Retirer ce profil',
                                onPressed: profiles.length == 1
                                    ? null
                                    : () => setDialogState(
                                        () => profiles.removeAt(entry.key),
                                      ),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: () => setDialogState(
                              () => profiles.add(_StationProfileDraft()),
                            ),
                            icon: const Icon(Icons.add),
                            label: const Text('Ajouter un profil'),
                          ),
                        ),
                      ],
                      DropdownButtonFormField<String?>(
                        initialValue: programId,
                        decoration: const InputDecoration(
                          labelText: 'Carte de fidélité (facultative)',
                        ),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('Aucune cagnotte'),
                          ),
                          ...availablePrograms.map(
                            (program) => DropdownMenuItem<String?>(
                              value: program.id,
                              child: Text(program.name),
                            ),
                          ),
                          const DropdownMenuItem<String?>(
                            value: '__create_loyalty__',
                            child: Text('＋ Créer une carte ici…'),
                          ),
                        ],
                        onChanged: (value) async {
                          if (value != '__create_loyalty__') {
                            setDialogState(() => programId = value);
                            return;
                          }
                          final createdId = await _createLoyaltyProgram(
                            context,
                          );
                          if (createdId == null) return;
                          final created = await widget.ref
                              .read(loyaltyRepositoryProvider)
                              .watchPrograms()
                              .first;
                          final program = created
                              .where((item) => item.id == createdId)
                              .firstOrNull;
                          if (program != null) {
                            availablePrograms.add(program);
                            setDialogState(() => programId = createdId);
                          }
                        },
                      ),
                      if (programId != null)
                        TextField(
                          controller: loyaltyRate,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Cagnotte (€ / kWh)',
                            helperText: 'Ex. 0,23 € gagnés par kWh.',
                          ),
                        ),
                      if (programId != null)
                        TextField(
                          controller: dailyCap,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Plafond éligible par jour (kWh)',
                            helperText:
                                'Laissez vide pour ne pas appliquer de plafond.',
                          ),
                        ),
                      if (programId != null)
                        OutlinedButton.icon(
                          onPressed: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(
                                const Duration(days: 3650),
                              ),
                            );
                            if (date != null) {
                              setDialogState(() => validUntil = date);
                            }
                          },
                          icon: const Icon(Icons.event_outlined),
                          label: Text(
                            validUntil == null
                                ? 'Promotion sans date de fin'
                                : 'Jusqu’au ${validUntil!.day}/${validUntil!.month}/${validUntil!.year}',
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Annuler'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        if (name.text.trim().isEmpty) return;
                        final rules = _StationRules(
                          favorite: existingRules.favorite,
                          priceEuroPerKwh: _number(price.text),
                          loyaltyEuroPerKwh: _number(loyaltyRate.text),
                          dailyCapKwh: _number(dailyCap.text),
                          validUntil: validUntil,
                          programId: programId,
                          profiles: _electric
                              ? profiles
                                    .map(
                                      (profile) => _StationProfile(
                                        powerKw: _number(profile.power.text),
                                        priceEuroPerKwh: _number(
                                          profile.price.text,
                                        ),
                                      ),
                                    )
                                    .where((profile) => profile.powerKw > 0)
                                    .toList()
                              : const [],
                        );
                        final id =
                            station?.id ??
                            'station-${DateTime.now().microsecondsSinceEpoch}';
                        final stationType = connectorTypes.isEmpty
                            ? null
                            : connectorTypes.join(', ');
                        final stationAddress = address.text.trim().isEmpty
                            ? null
                            : address.text.trim();
                        final repository = widget.ref.read(
                          stationRepositoryProvider,
                        );
                        if (station == null) {
                          await repository.insert(
                            StationsCompanion.insert(
                              id: id,
                              name: name.text.trim(),
                              stationType: Value(stationType),
                              address: Value(stationAddress),
                              notes: Value(rules.encode()),
                            ),
                          );
                        } else {
                          await repository.updateById(
                            id,
                            StationsCompanion(
                              name: Value(name.text.trim()),
                              stationType: Value(stationType),
                              address: Value(stationAddress),
                              notes: Value(rules.encode()),
                            ),
                          );
                        }
                        created = Station(
                          id: id,
                          name: name.text.trim(),
                          address: stationAddress,
                          stationType: stationType,
                          operatorId: station?.operatorId,
                          latitude: station?.latitude,
                          longitude: station?.longitude,
                          energyTypes: station?.energyTypes ?? '',
                          notes: rules.encode(),
                          createdAt: station?.createdAt ?? DateTime.now(),
                        );
                        if (dialogContext.mounted) Navigator.pop(dialogContext);
                      },
                      child: Text(
                        station == null
                            ? 'Enregistrer la borne'
                            : 'Enregistrer les modifications',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    // The modal future can resolve before the bottom-sheet reverse animation
    // has removed its TextFields. Keep their controllers alive until the
    // route's builder is released instead of disposing them on a timer.
    return created;
  }

  Future<String?> _createLoyaltyProgram(
    BuildContext context, {
    String? presetName,
  }) async {
    final name = TextEditingController(text: presetName ?? '');
    String? createdId;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nouvelle carte fidélité'),
        content: TextField(
          controller: name,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nom de la carte ou du réseau',
            hintText: 'Ex. Le Plein',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              final label = name.text.trim();
              if (label.isEmpty) return;
              createdId = 'loyalty-${DateTime.now().microsecondsSinceEpoch}';
              await widget.ref
                  .read(loyaltyRepositoryProvider)
                  .insertProgram(
                    LoyaltyProgramsCompanion.insert(
                      id: createdId!,
                      name: label,
                      effectiveFrom: DateTime.now(),
                    ),
                  );
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Créer la carte'),
          ),
        ],
      ),
    );
    name.dispose();
    return createdId;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final now = DateTime.now();
    final units =
        widget.ref.read(trackingUnitsProvider).valueOrNull ??
        const TrackingUnits();
    final qty = _quantityValue(units);
    final station =
        (widget.ref.read(stationsProvider).valueOrNull ?? const <Station>[])
            .where((item) => item.id == _stationId)
            .firstOrNull;
    final stationRules = _rules(station);
    final selectedProfilePrice = stationRules.profiles.isEmpty
        ? stationRules.priceEuroPerKwh
        : stationRules
              .profiles[_profileIndex.clamp(
                0,
                stationRules.profiles.length - 1,
              )]
              .priceEuroPerKwh;
    final effectiveStationPrice = selectedProfilePrice > 0
        ? selectedProfilePrice
        : stationRules.priceEuroPerKwh;
    final paid = _amount.text.trim().isNotEmpty
        ? (_number(_amount.text) * 100).round()
        : (_electric && effectiveStationPrice > 0
              ? (qty * effectiveStationPrice * 100).round()
              : 0);
    final loyaltyValue = !_applyLoyalty
        ? 0.0
        : _loyaltyWasEdited
        ? _number(_loyalty.text)
        : _automaticLoyaltyValue(station, qty);
    final loyaltyCents = (loyaltyValue * 100).round();
    final batteryEnd = _number(_batteryPercent.text);
    final id = 'energy-${now.microsecondsSinceEpoch}';
    if (_electric) {
      await widget.ref
          .read(chargingRepositoryProvider)
          .insert(
            ChargingSessionsCompanion.insert(
              id: id,
              vehicleId: _vehicle,
              sessionDate: now,
              stationId: Value(_stationId),
              energyWh: Value((qty * 1000).round()),
              amountPaidCents: Value(paid),
              estimatedAmountCents: Value(paid),
              loyaltyValueCents: Value(loyaltyCents),
              batteryEndPermille: batteryEnd <= 0
                  ? const Value.absent()
                  : Value((batteryEnd.clamp(0, 100) * 10).round()),
            ),
          );
      if (batteryEnd > 0) {
        await widget.ref
            .read(vehicleRepositoryProvider)
            .updateById(
              _vehicle,
              VehiclesCompanion(
                currentBatteryPermille: Value(
                  (batteryEnd.clamp(0, 100) * 10).round(),
                ),
                updatedAt: Value(now),
              ),
            );
      }
      if (_applyLoyalty && _loyaltyProgramId != null && loyaltyValue > 0) {
        final program =
            (widget.ref.read(loyaltyProgramsProvider).valueOrNull ??
                    const <LoyaltyProgram>[])
                .where((item) => item.id == _loyaltyProgramId)
                .firstOrNull;
        final amount = program?.currencyType == 'points'
            ? (loyaltyValue *
                      (program?.conversionRateMicroUnitsPerEuro ?? 1000000))
                  .round()
            : (loyaltyValue * 1000000).round();
        await widget.ref
            .read(loyaltyRepositoryProvider)
            .insertTransaction(
              LoyaltyTransactionsCompanion.insert(
                id: 'loyalty-${now.microsecondsSinceEpoch}',
                programId: _loyaltyProgramId!,
                transactionType: 'gain',
                sourceType: const Value('charging'),
                sourceId: Value(id),
                amountMicroUnits: amount,
                valueCents: Value(loyaltyCents),
                transactionDate: now,
              ),
            );
      }
    } else {
      final priceMicros = qty > 0 ? (paid * 10000 / qty).round() : 0;
      await widget.ref
          .read(fuelSessionRepositoryProvider)
          .insert(
            FuelSessionsCompanion.insert(
              id: id,
              vehicleId: _vehicle,
              sessionDate: now,
              fuelType: 'unspecified',
              quantityMl: (qty * 1000).round(),
              unitPriceMicroEurosPerLiter: priceMicros,
              totalPaidCents: paid,
              mileageMeters: (units.toKm(_number(_mileage.text)) * 1000)
                  .round(),
              isCompleteFill: const Value(true),
            ),
          );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      20,
      8,
      20,
      MediaQuery.viewInsetsOf(context).bottom + 24,
    ),
    child: Form(
      key: _form,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _electric ? 'Ajouter une recharge' : 'Ajouter un plein',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (_electric) ...[
              Builder(
                builder: (context) {
                  final stations =
                      widget.ref.watch(stationsProvider).valueOrNull ??
                      const <Station>[];
                  final selected = stations
                      .where((item) => item.id == _stationId)
                      .firstOrNull;
                  final rules = _rules(selected);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _chooseStation(stations),
                        icon: const Icon(Icons.ev_station_rounded),
                        label: Text(
                          selected == null
                              ? 'Choisir une borne'
                              : selected.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (rules.profiles.isNotEmpty)
                        DropdownButtonFormField<int>(
                          key: ValueKey(
                            'station-profile-${selected?.id ?? 'none'}',
                          ),
                          initialValue: _profileIndex.clamp(
                            0,
                            rules.profiles.length - 1,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Puissance de recharge',
                          ),
                          items: rules.profiles
                              .asMap()
                              .entries
                              .map(
                                (entry) => DropdownMenuItem(
                                  value: entry.key,
                                  child: Text(
                                    '${entry.value.powerKw.toStringAsFixed(1)} kW · ${entry.value.priceEuroPerKwh.toStringAsFixed(2)} €/kWh',
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              _profileIndex = value;
                              if (_quantity.text.trim().isNotEmpty) {
                                final units =
                                    widget.ref
                                        .read(trackingUnitsProvider)
                                        .valueOrNull ??
                                    const TrackingUnits();
                                _amount.text =
                                    (_quantityValue(units) *
                                            rules
                                                .profiles[value]
                                                .priceEuroPerKwh)
                                        .toStringAsFixed(2);
                              }
                            });
                          },
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 16),
            if (_electric) ...[
              DropdownButtonFormField<String?>(
                key: ValueKey('charge-loyalty-card-$_loyaltyProgramId'),
                initialValue:
                    _loyaltyProgramId != null &&
                        !_loyaltyPrograms.any(
                          (program) => program.id == _loyaltyProgramId,
                        )
                    ? null
                    : _loyaltyProgramId,
                decoration: const InputDecoration(
                  labelText: 'Carte de fidélité',
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('Aucune carte'),
                  ),
                  ..._loyaltyPrograms.map(
                    (program) => DropdownMenuItem<String?>(
                      value: program.id,
                      child: Text(program.name),
                    ),
                  ),
                  ..._defaultLoyaltyCardNames
                      .where(
                        (name) => !_loyaltyPrograms.any(
                          (program) =>
                              program.name.toLowerCase() == name.toLowerCase(),
                        ),
                      )
                      .map(
                        (name) => DropdownMenuItem<String?>(
                          value: '__create_store__$name',
                          child: Text('＋ Ajouter $name'),
                        ),
                      ),
                  const DropdownMenuItem<String?>(
                    value: '__create_loyalty__',
                    child: Text('＋ Ajouter une autre carte…'),
                  ),
                ],
                onChanged: (value) async {
                  if (value == '__create_loyalty__' ||
                      value?.startsWith('__create_store__') == true) {
                    final presetName = value == '__create_loyalty__'
                        ? null
                        : value!.substring('__create_store__'.length);
                    final createdId = await _createLoyaltyProgram(
                      context,
                      presetName: presetName,
                    );
                    if (createdId == null || !mounted) return;
                    final created = await widget.ref
                        .read(loyaltyRepositoryProvider)
                        .watchPrograms()
                        .first;
                    if (!mounted ||
                        !created.any((program) => program.id == createdId)) {
                      return;
                    }
                    setState(() {
                      _loyaltyProgramId = createdId;
                      _applyLoyalty = true;
                      _loyaltyWasEdited = false;
                    });
                    _refreshAutomaticLoyalty();
                    return;
                  }
                  setState(() {
                    _loyaltyProgramId = value;
                    _applyLoyalty = value != null;
                    _loyaltyWasEdited = false;
                    if (value == null) _loyalty.clear();
                  });
                  if (value != null) _refreshAutomaticLoyalty();
                },
              ),
              const SizedBox(height: 12),
            ],
            _ChargeMotion(
              electric: _electric,
              energyKwh: _electric
                  ? (widget.ref.watch(trackingUnitsProvider).valueOrNull ??
                            const TrackingUnits())
                        .fromKwh(
                          _quantityValue(
                            widget.ref
                                    .watch(trackingUnitsProvider)
                                    .valueOrNull ??
                                const TrackingUnits(),
                          ),
                        )
                  : 0,
              energyUnit:
                  (widget.ref.watch(trackingUnitsProvider).valueOrNull ??
                          const TrackingUnits())
                      .energy,
              batteryPercent: _number(_batteryPercent.text),
              carName: widget.cars.firstWhere((v) => v.id == _vehicle).name,
              carImage: widget.ref
                  .watch(
                    vehicleImageProvider(
                      widget.cars.firstWhere((v) => v.id == _vehicle).name,
                    ),
                  )
                  .valueOrNull,
              stationName:
                  (widget.ref.watch(stationsProvider).valueOrNull ??
                          const <Station>[])
                      .where((station) => station.id == _stationId)
                      .firstOrNull
                      ?.name ??
                  'Borne de recharge',
            ),
            DropdownButtonFormField<String>(
              initialValue: _vehicle,
              decoration: const InputDecoration(labelText: 'Véhicule'),
              items: widget.cars
                  .map(
                    (v) => DropdownMenuItem(value: v.id, child: Text(v.name)),
                  )
                  .toList(),
              onChanged: (id) {
                if (id != null) {
                  setState(() {
                    _vehicle = id;
                    _electric =
                        widget.cars.firstWhere((v) => v.id == id).energyType ==
                        'electric';
                  });
                }
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _quantity,
              decoration: InputDecoration(
                labelText: _electric
                    ? 'Énergie (${(widget.ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits()).energy})'
                    : 'Quantité (${(widget.ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits()).volume})',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) => _number(v ?? '') > 0
                  ? null
                  : 'Saisissez une quantité positive',
              onChanged: (_) {
                final station =
                    (widget.ref.read(stationsProvider).valueOrNull ??
                            const <Station>[])
                        .where((item) => item.id == _stationId)
                        .firstOrNull;
                final rate = _rules(station).priceEuroPerKwh;
                if (!_priceWasEdited && rate > 0 && _electric) {
                  final units =
                      widget.ref.read(trackingUnitsProvider).valueOrNull ??
                      const TrackingUnits();
                  _amount.text = (_quantityValue(units) * rate).toStringAsFixed(
                    2,
                  );
                }
                _refreshAutomaticLoyalty(station);
                setState(() {});
              },
            ),
            if (!_electric) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _mileage,
                decoration: InputDecoration(
                  labelText:
                      'Kilométrage (${(widget.ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits()).distance})',
                ),
                keyboardType: TextInputType.number,
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _amount,
              decoration: const InputDecoration(labelText: 'Montant payé (€)'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => _priceWasEdited = true,
              validator: (v) =>
                  _number(v ?? '') >= 0 ? null : 'Montant invalide',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _loyalty,
              decoration: const InputDecoration(
                labelText: 'Valeur de la cagnotte (€)',
                helperText:
                    'Calculée depuis le barème de la borne. Modifiez-la si le montant crédité diffère.',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {
                _loyaltyWasEdited = true;
              }),
            ),
            if (_electric && _loyaltyProgramId != null) ...[
              CheckboxListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _stationId == null
                      ? 'Enregistrer la cagnotte sur cette carte'
                      : 'Ajouter la cagnotte de cette borne',
                ),
                subtitle: Text(
                  _stationId == null
                      ? 'Saisissez la valeur créditée pour enregistrer le mouvement sur cette carte.'
                      : _applyLoyalty
                      ? 'Le barème de fidélité sera calculé automatiquement.'
                      : 'Cette recharge ne rapporte pas de cagnotte.',
                ),
                value: _applyLoyalty,
                onChanged: _loyaltyProgramId == null
                    ? null
                    : (value) {
                        setState(() => _applyLoyalty = value ?? false);
                        if (_applyLoyalty) {
                          _refreshAutomaticLoyalty();
                        } else if (!_loyaltyWasEdited) {
                          _loyalty.clear();
                        }
                      },
              ),
            ],
            if (_electric) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _batteryPercent,
                decoration: const InputDecoration(
                  labelText: 'Batterie après recharge (%)',
                  helperText:
                      'Facultatif · améliore l’estimation de l’autonomie.',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Enregistrement…' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ChargeMotion extends StatefulWidget {
  const _ChargeMotion({
    required this.electric,
    required this.energyKwh,
    required this.energyUnit,
    required this.batteryPercent,
    required this.carName,
    required this.carImage,
    required this.stationName,
  });
  final bool electric;
  final double energyKwh;
  final String energyUnit;
  final double batteryPercent;
  final String carName;
  final String? carImage;
  final String stationName;
  @override
  State<_ChargeMotion> createState() => _ChargeMotionState();
}

class _ChargeMotionState extends State<_ChargeMotion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat();
  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    return Container(
      height: widget.electric ? 132 : 84,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: .55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: .18)),
      ),
      child: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: _motion,
              builder: (context, _) => Stack(
                alignment: Alignment.center,
                children: [
                  if (widget.electric)
                    Positioned(
                      left: 64,
                      right: 48,
                      top: 41,
                      height: 28,
                      child: CustomPaint(
                        painter: _ChargingCablePainter(
                          accent: accent,
                          progress: _motion.value,
                        ),
                      ),
                    ),
                  Positioned(
                    left: 0,
                    top: 15,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 74,
                          height: 44,
                          child: widget.carImage == null
                              ? Icon(
                                  Icons.directions_car_filled_rounded,
                                  size: 38,
                                  color: accent,
                                )
                              : Image.network(
                                  widget.carImage!,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, _, _) => Icon(
                                    Icons.directions_car_filled_rounded,
                                    size: 38,
                                    color: accent,
                                  ),
                                ),
                        ),
                        Text(
                          widget.carName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 17,
                    child: Icon(
                      widget.electric
                          ? Icons.ev_station_rounded
                          : Icons.local_gas_station_rounded,
                      size: 42,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  if (widget.electric)
                    Positioned(
                      top: 0,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.battery_charging_full_rounded,
                            size: 17,
                            color: accent,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            widget.batteryPercent > 0
                                ? '${widget.batteryPercent.round()} %'
                                : '${widget.energyKwh.toStringAsFixed(1)} ${widget.energyUnit}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          Text(
            widget.electric
                ? 'L’énergie circule dans le câble vers ${widget.stationName}'
                : 'Le plein est ajouté au suivi du véhicule',
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChargingCablePainter extends CustomPainter {
  const _ChargingCablePainter({required this.accent, required this.progress});
  final Color accent;
  final double progress;
  @override
  void paint(Canvas canvas, Size size) {
    final start = Offset(0, size.height * .55);
    final end = Offset(size.width, size.height * .55);
    final cable = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        size.width * .25,
        -size.height * .6,
        size.width * .7,
        size.height * 1.5,
        end.dx,
        end.dy,
      );
    canvas.drawPath(
      cable,
      Paint()
        ..color = accent.withValues(alpha: .45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    for (var index = 0; index < 3; index++) {
      final t = (progress + index / 3) % 1;
      final metric = cable.computeMetrics().first;
      final position = metric.getTangentForOffset(metric.length * t)?.position;
      if (position != null) {
        canvas.drawCircle(
          position,
          3.8,
          Paint()
            ..color = accent
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_ChargingCablePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.accent != accent;
}

class _StationRules {
  const _StationRules({
    this.favorite = false,
    this.priceEuroPerKwh = 0,
    this.loyaltyEuroPerKwh = 0,
    this.dailyCapKwh = 0,
    this.validUntil,
    this.programId,
    this.profiles = const [],
  });
  final bool favorite;
  final double priceEuroPerKwh, loyaltyEuroPerKwh, dailyCapKwh;
  final DateTime? validUntil;
  final String? programId;
  final List<_StationProfile> profiles;
  factory _StationRules.read(String? raw) {
    if (raw == null || raw.isEmpty) return const _StationRules();
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      return _StationRules(
        favorite: data['favorite'] as bool? ?? false,
        priceEuroPerKwh: (data['priceEuroPerKwh'] as num?)?.toDouble() ?? 0,
        loyaltyEuroPerKwh: (data['loyaltyEuroPerKwh'] as num?)?.toDouble() ?? 0,
        dailyCapKwh: (data['dailyCapKwh'] as num?)?.toDouble() ?? 0,
        validUntil: data['validUntil'] == null
            ? null
            : DateTime.tryParse(data['validUntil'] as String),
        programId: data['programId'] as String?,
        profiles: (data['profiles'] as List? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(_StationProfile.fromJson)
            .toList(),
      );
    } catch (_) {
      return const _StationRules();
    }
  }
  _StationRules copyWith({bool? favorite}) => _StationRules(
    favorite: favorite ?? this.favorite,
    priceEuroPerKwh: priceEuroPerKwh,
    loyaltyEuroPerKwh: loyaltyEuroPerKwh,
    dailyCapKwh: dailyCapKwh,
    validUntil: validUntil,
    programId: programId,
    profiles: profiles,
  );
  String encode() => jsonEncode({
    'favorite': favorite,
    'priceEuroPerKwh': priceEuroPerKwh,
    'loyaltyEuroPerKwh': loyaltyEuroPerKwh,
    'dailyCapKwh': dailyCapKwh,
    'validUntil': validUntil?.toIso8601String(),
    'programId': programId,
    'profiles': profiles.map((profile) => profile.toJson()).toList(),
  });
}

class _StationProfile {
  const _StationProfile({required this.powerKw, required this.priceEuroPerKwh});
  final double powerKw;
  final double priceEuroPerKwh;
  factory _StationProfile.fromJson(Map<String, dynamic> json) =>
      _StationProfile(
        powerKw: (json['powerKw'] as num?)?.toDouble() ?? 0,
        priceEuroPerKwh: (json['priceEuroPerKwh'] as num?)?.toDouble() ?? 0,
      );
  Map<String, dynamic> toJson() => {
    'powerKw': powerKw,
    'priceEuroPerKwh': priceEuroPerKwh,
  };
}

class _StationProfileDraft {
  _StationProfileDraft({String power = '7.4', String price = ''})
    : power = TextEditingController(text: power),
      price = TextEditingController(text: price);

  final TextEditingController power;
  final TextEditingController price;
}
