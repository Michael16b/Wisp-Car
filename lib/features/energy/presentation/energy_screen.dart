import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../../loyalty/presentation/loyalty_providers.dart';
import '../domain/station_loyalty_calculator.dart';
import 'energy_providers.dart';

class EnergyScreen extends ConsumerWidget {
  const EnergyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charging = ref.watch(chargingSessionsProvider);
    final fuel = ref.watch(fuelSessionsProvider);
    final vehicles = ref.watch(activeVehiclesProvider);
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
                  x.sessionDate,
                  x.vehicleId,
                  x.energyWh == null
                      ? 'Recharge'
                      : 'Recharge · ${units.fromKwh(x.energyWh! / 1000).toStringAsFixed(1)} ${units.energy}',
                  x.amountPaidCents ?? x.estimatedAmountCents ?? 0,
                  Icons.bolt_rounded,
                  loyaltyCents: x.loyaltyValueCents,
                ),
              ),
              ...fuels.map(
                (x) => _EnergyEntry(
                  x.sessionDate,
                  x.vehicleId,
                  'Plein · ${units.fromLitres(x.quantityMl / 1000).toStringAsFixed(1)} ${units.volume}',
                  x.totalPaidCents,
                  Icons.local_gas_station_rounded,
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
                        FilledButton.tonalIcon(
                          onPressed: cars.isEmpty
                              ? null
                              : () => _showAdd(context, ref, cars),
                          icon: const Icon(Icons.add),
                          label: const Text('Ajouter'),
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
                              '${car?.name ?? 'Véhicule'} · ${entry.date.day.toString().padLeft(2, '0')}/${entry.date.month.toString().padLeft(2, '0')}/${entry.date.year}${entry.loyaltyCents > 0 ? ' · +${(entry.loyaltyCents / 100).toStringAsFixed(2)} € cagnotte' : ''}',
                            ),
                            trailing: Text(
                              '${(entry.cents / 100).toStringAsFixed(2)} €',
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
                                  child: Text('Modifier'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Supprimer'),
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/trips/new'),
        icon: const Icon(Icons.route),
        label: const Text('Nouveau trajet'),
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

class _EnergyEntry {
  const _EnergyEntry(
    this.date,
    this.vehicleId,
    this.title,
    this.cents,
    this.icon, {
    required this.loyaltyCents,
  });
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
  bool _electric = true;
  bool _applyLoyalty = false;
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

  _StationRules _rules(Station? station) => _StationRules.read(station?.notes);

  Future<void> _selectStation(Station station) async {
    final rules = _rules(station);
    setState(() {
      _stationId = station.id;
      _loyaltyProgramId = rules.programId;
      _applyLoyalty = rules.programId != null && rules.loyaltyEuroPerKwh > 0;
      _priceWasEdited = false;
      if (_electric && _quantity.text.isNotEmpty && rules.priceEuroPerKwh > 0) {
        final units =
            widget.ref.read(trackingUnitsProvider).valueOrNull ??
            const TrackingUnits();
        _amount.text = (_quantityValue(units) * rules.priceEuroPerKwh)
            .toStringAsFixed(2);
        _priceWasEdited = false;
      }
    });
  }

  Future<void> _chooseStation(List<Station> stations) async {
    final sessions =
        widget.ref.read(chargingSessionsProvider).valueOrNull ??
        const <ChargingSession>[];
    final programs =
        widget.ref.read(loyaltyProgramsProvider).valueOrNull ??
        const <LoyaltyProgram>[];
    final recentIds = <String>[];
    for (final session in sessions) {
      final id = session.stationId;
      if (id != null && !recentIds.contains(id)) recentIds.add(id);
    }
    final favoriteOverrides = <String, bool>{};
    final query = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final filtered = stations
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
                                if (rules.priceEuroPerKwh > 0)
                                  '${rules.priceEuroPerKwh.toStringAsFixed(2)} €/kWh',
                                if (rules.loyaltyEuroPerKwh > 0)
                                  '+${rules.loyaltyEuroPerKwh.toStringAsFixed(2)} €/kWh',
                              ].whereType<String>().join(' · '),
                            ),
                            trailing: IconButton(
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
                                favoriteOverrides[station.id] = nextFavorite;
                                setDialogState(() {});
                              },
                            ),
                            onTap: () {
                              _selectStation(station);
                              Navigator.pop(dialogContext);
                            },
                          );
                        }),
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

  Future<Station?> _createStation(
    BuildContext context,
    List<LoyaltyProgram> programs,
  ) async {
    final name = TextEditingController();
    final address = TextEditingController();
    final price = TextEditingController();
    final loyaltyRate = TextEditingController();
    final dailyCap = TextEditingController();
    String? programId;
    DateTime? validUntil;
    Station? created;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Nouvelle borne'),
          content: SingleChildScrollView(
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
                if (programs.isNotEmpty)
                  DropdownButtonFormField<String?>(
                    initialValue: programId,
                    decoration: const InputDecoration(
                      labelText: 'Carte de fidélité associée',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('Aucune cagnotte'),
                      ),
                      ...programs.map(
                        (program) => DropdownMenuItem<String?>(
                          value: program.id,
                          child: Text(program.name),
                        ),
                      ),
                    ],
                    onChanged: (value) =>
                        setDialogState(() => programId = value),
                  ),
                if (programs.isNotEmpty)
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
                if (programs.isNotEmpty)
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
                if (programs.isNotEmpty)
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
                      if (date != null) setDialogState(() => validUntil = date);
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
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () async {
                if (name.text.trim().isEmpty) return;
                final rules = _StationRules(
                  favorite: false,
                  priceEuroPerKwh: _number(price.text),
                  loyaltyEuroPerKwh: _number(loyaltyRate.text),
                  dailyCapKwh: _number(dailyCap.text),
                  validUntil: validUntil,
                  programId: programId,
                );
                final id = 'station-${DateTime.now().microsecondsSinceEpoch}';
                await widget.ref
                    .read(stationRepositoryProvider)
                    .insert(
                      StationsCompanion.insert(
                        id: id,
                        name: name.text.trim(),
                        address: Value(
                          address.text.trim().isEmpty
                              ? null
                              : address.text.trim(),
                        ),
                        notes: Value(rules.encode()),
                      ),
                    );
                created = Station(
                  id: id,
                  name: name.text.trim(),
                  address: address.text.trim().isEmpty
                      ? null
                      : address.text.trim(),
                  operatorId: null,
                  latitude: null,
                  longitude: null,
                  stationType: null,
                  energyTypes: '',
                  notes: rules.encode(),
                  createdAt: DateTime.now(),
                );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Enregistrer la borne'),
            ),
          ],
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 250));
    name.dispose();
    address.dispose();
    price.dispose();
    loyaltyRate.dispose();
    dailyCap.dispose();
    return created;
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
    final paid = _amount.text.trim().isNotEmpty
        ? (_number(_amount.text) * 100).round()
        : (_electric && stationRules.priceEuroPerKwh > 0
              ? (qty * stationRules.priceEuroPerKwh * 100).round()
              : 0);
    var loyaltyValue = _stationId != null && !_applyLoyalty
        ? 0.0
        : _number(_loyalty.text);
    if (_electric &&
        _applyLoyalty &&
        _loyalty.text.trim().isEmpty &&
        stationRules.loyaltyEuroPerKwh > 0) {
      final sessions =
          widget.ref.read(chargingSessionsProvider).valueOrNull ??
          const <ChargingSession>[];
      final todayKwh = sessions
          .where(
            (item) =>
                item.stationId == _stationId &&
                item.sessionDate.year == now.year &&
                item.sessionDate.month == now.month &&
                item.sessionDate.day == now.day,
          )
          .fold<double>(0, (sum, item) => sum + (item.energyWh ?? 0) / 1000);
      loyaltyValue = StationLoyaltyCalculator.rewardEuro(
        chargedKwh: qty,
        alreadyChargedTodayKwh: todayKwh,
        euroPerKwh: stationRules.loyaltyEuroPerKwh,
        dailyCapKwh: stationRules.dailyCapKwh,
        validUntil: stationRules.validUntil,
        now: now,
      );
    }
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
                  return OutlinedButton.icon(
                    onPressed: () => _chooseStation(stations),
                    icon: const Icon(Icons.ev_station_rounded),
                    label: Text(
                      selected == null ? 'Choisir une borne' : selected.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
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
            const SizedBox(height: 16),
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
                labelText: 'Valeur de la cagnotte gagnée (€)',
                helperText:
                    'Facultatif · indiquez la valeur réellement créditée.',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
            if (_electric && _stationId != null) ...[
              CheckboxListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Ajouter la cagnotte de cette borne'),
                subtitle: Text(
                  _loyaltyProgramId == null
                      ? 'Aucune carte fidélité configurée pour cette borne.'
                      : _applyLoyalty
                      ? 'Le barème de fidélité sera calculé automatiquement.'
                      : 'Cette recharge ne rapporte pas de cagnotte.',
                ),
                value: _applyLoyalty,
                onChanged: _loyaltyProgramId == null
                    ? null
                    : (value) => setState(() => _applyLoyalty = value ?? false),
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
  });
  final bool favorite;
  final double priceEuroPerKwh, loyaltyEuroPerKwh, dailyCapKwh;
  final DateTime? validUntil;
  final String? programId;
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
  );
  String encode() => jsonEncode({
    'favorite': favorite,
    'priceEuroPerKwh': priceEuroPerKwh,
    'loyaltyEuroPerKwh': loyaltyEuroPerKwh,
    'dailyCapKwh': dailyCapKwh,
    'validUntil': validUntil?.toIso8601String(),
    'programId': programId,
  });
}
