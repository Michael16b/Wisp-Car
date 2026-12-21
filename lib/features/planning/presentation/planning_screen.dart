import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../data/planning_repository.dart';
import '../domain/planning_entry.dart';
import '../domain/planning_forecast.dart';

class PlanningScreen extends ConsumerStatefulWidget {
  const PlanningScreen({super.key});

  @override
  ConsumerState<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends ConsumerState<PlanningScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selectedDay = DateUtils.dateOnly(DateTime.now());
  List<PlannedTrip> _planned = const [];
  List<GarageStop> _stops = const [];
  Map<String, dynamic> _mileagePreferences = const {};
  Map<String, Map<String, double>> _consumptionProfiles = const {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPlan();
  }

  Future<void> _loadPlan() async {
    final repository = ref.read(planningRepositoryProvider);
    final planned = await repository.plannedTrips();
    final stops = await repository.garageStops();
    final settings = SettingsRepository(ref.read(appDatabaseProvider));
    final mileageJson = await settings.getJson('mileage_preferences');
    final mileage = _decodeMap(mileageJson);
    final vehicles = await ref.read(vehicleRepositoryProvider).getAll();
    final profiles = <String, Map<String, double>>{};
    for (final vehicle in vehicles) {
      profiles[vehicle.id] = _decodeMap(
        await settings.getJson('vehicle_consumption_${vehicle.id}'),
      ).map((key, value) => MapEntry(key, (value as num).toDouble()));
    }
    if (!mounted) return;
    setState(() {
      _planned = planned;
      _stops = stops;
      _mileagePreferences = mileage;
      _consumptionProfiles = profiles;
      _loading = false;
    });
  }

  Map<String, dynamic> _decodeMap(String? value) {
    if (value == null) return const {};
    try {
      return Map<String, dynamic>.from(jsonDecode(value) as Map);
    } on Object {
      return const {};
    }
  }

  Future<void> _addTrip(List<Vehicle> vehicles) async {
    if (vehicles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ajoutez un véhicule avant de planifier.'),
        ),
      );
      return;
    }
    final trip = await showModalBottomSheet<PlannedTrip>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _PlannedTripSheet(
        vehicles: vehicles,
        initialDate: _selectedDay,
        consumptionProfiles: _consumptionProfiles,
      ),
    );
    if (trip == null) return;
    final occurrences = expandPlannedTripRecurrence(trip);
    final next = [..._planned, ...occurrences]
      ..sort((a, b) => a.date.compareTo(b.date));
    await ref.read(planningRepositoryProvider).savePlannedTrips(next);
    setState(() {
      _planned = next;
      _month = DateTime(trip.date.year, trip.date.month);
      _selectedDay = DateUtils.dateOnly(trip.date);
    });
  }

  Future<void> _addGarageStop(List<Vehicle> vehicles) async {
    if (vehicles.isEmpty) return;
    final stop = await showModalBottomSheet<GarageStop>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) =>
          _GarageStopSheet(vehicles: vehicles, initialDate: _selectedDay),
    );
    if (stop == null) return;
    final next = [..._stops, stop]..sort((a, b) => a.start.compareTo(b.start));
    await ref.read(planningRepositoryProvider).saveGarageStops(next);
    setState(() {
      _stops = next;
      _month = DateTime(stop.start.year, stop.start.month);
      _selectedDay = DateUtils.dateOnly(stop.start);
    });
  }

  Future<void> _deleteTrip(PlannedTrip trip) async {
    final next = _planned.where((item) => item.id != trip.id).toList();
    await ref.read(planningRepositoryProvider).savePlannedTrips(next);
    setState(() => _planned = next);
  }

  Future<void> _deleteStop(GarageStop stop) async {
    final next = _stops.where((item) => item.id != stop.id).toList();
    await ref.read(planningRepositoryProvider).saveGarageStops(next);
    setState(() => _stops = next);
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(activeVehiclesProvider).valueOrNull ?? const [];
    final completed = ref.watch(tripsProvider).valueOrNull ?? const <Trip>[];
    final charges =
        ref.watch(chargingSessionsProvider).valueOrNull ??
        const <ChargingSession>[];
    final fuels =
        ref.watch(fuelSessionsProvider).valueOrNull ?? const <FuelSession>[];
    final powerPrices = <String, double>{};
    for (final car in vehicles) {
      final items = charges
          .where(
            (session) =>
                session.vehicleId == car.id && (session.energyWh ?? 0) > 0,
          )
          .toList();
      final wattHours = items.fold<int>(
        0,
        (sum, item) => sum + (item.energyWh ?? 0),
      );
      final paidCents = items.fold<int>(
        0,
        (sum, item) =>
            sum + (item.amountPaidCents ?? item.estimatedAmountCents ?? 0),
      );
      powerPrices[car.id] = wattHours == 0 ? .25 : paidCents * 10 / wattHours;
    }
    final fuelPrices = <String, double>{};
    for (final car in vehicles) {
      final items = fuels
          .where(
            (session) => session.vehicleId == car.id && session.quantityMl > 0,
          )
          .toList();
      final quantityMl = items.fold<int>(
        0,
        (sum, item) => sum + item.quantityMl,
      );
      final paidCents = items.fold<int>(
        0,
        (sum, item) => sum + item.totalPaidCents,
      );
      fuelPrices[car.id] = quantityMl == 0
          ? 1.8
          : paidCents / 100 / (quantityMl / 1000);
    }
    final forecast = const PlanningForecastCalculator().calculate(
      month: _month,
      plannedTrips: _planned,
      garageStops: _stops,
      vehicles: vehicles,
      completedTrips: completed,
      mileagePreferences: _mileagePreferences,
      electricityPricePerKwh: powerPrices,
      fuelPricePerLiter: fuelPrices,
      consumptionProfiles: _consumptionProfiles,
    );
    final monthTrips = _planned
        .where(
          (trip) =>
              trip.date.year == _month.year && trip.date.month == _month.month,
        )
        .toList();
    final dayTrips = monthTrips
        .where((trip) => DateUtils.isSameDay(trip.date, _selectedDay))
        .toList();
    final dayStops = _stops
        .where(
          (stop) =>
              stop.start.isBefore(
                DateTime(
                  _selectedDay.year,
                  _selectedDay.month,
                  _selectedDay.day + 1,
                ),
              ) &&
              !stop.end.isBefore(DateUtils.dateOnly(_selectedDay)),
        )
        .toList();
    final cars = {for (final vehicle in vehicles) vehicle.id: vehicle};
    final estimates = {
      for (final estimate in forecast.estimates) estimate.trip.id: estimate,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planning'),
        actions: [
          IconButton(
            tooltip: 'Planifier un trajet',
            onPressed: () => _addTrip(vehicles),
            icon: const Icon(Icons.add_road_rounded),
          ),
          IconButton(
            tooltip: 'Planifier un passage au garage',
            onPressed: () => _addGarageStop(vehicles),
            icon: const Icon(Icons.car_repair_rounded),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                _forecastSummary(forecast),
                const SizedBox(height: 16),
                _calendar(monthTrips),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        DateFormat('EEEE d MMMM', 'fr_FR').format(_selectedDay),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Ajouter un trajet',
                      onPressed: () => _addTrip(vehicles),
                      icon: const Icon(Icons.add_rounded),
                    ),
                  ],
                ),
                if (dayStops.isNotEmpty)
                  ...dayStops.map(
                    (stop) => _garageCard(stop, cars[stop.vehicleId]),
                  ),
                if (dayTrips.isEmpty && dayStops.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        'Rien de planifié ce jour. Ajoutez un trajet ou un rendez-vous au garage.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ...dayTrips.map((trip) {
                  final estimate = estimates[trip.id];
                  final car = cars[trip.vehicleId];
                  final unavailable = _stops.any(
                    (stop) =>
                        stop.vehicleId == trip.vehicleId &&
                        stop.includes(trip.date),
                  );
                  return _tripCard(
                    trip,
                    car,
                    estimate?.ikCents ?? 0,
                    estimate?.energyCostCents ?? 0,
                    unavailable,
                  );
                }),
                const SizedBox(height: 12),
                _garageSection(cars),
                const SizedBox(height: 12),
                _forecastMethodNote(),
              ],
            ),
    );
  }

  Widget _forecastSummary(PlanningForecast forecast) {
    final monthName = DateFormat('MMMM yyyy', 'fr_FR').format(_month);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary.withValues(alpha: .16),
                Theme.of(context).colorScheme.surfaceContainerHighest,
              ],
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PRÉVISION · ${monthName.toUpperCase()}'),
              const SizedBox(height: 12),
              Text(
                '${_money(forecast.netCents)} estimés nets',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'IK calculées moins les coûts prévus sur les trajets planifiés.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 650 ? 4 : 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1.55,
          children: [
            _metric('IK prévues', forecast.totalIkCents, Icons.route_rounded),
            _metric('Énergie', forecast.energyCents, Icons.bolt_rounded),
            _metric(
              'LOA / LLD',
              forecast.leaseCents,
              Icons.receipt_long_rounded,
            ),
            _metric(
              'Pénalité estimée',
              forecast.penaltyCents,
              Icons.warning_amber_rounded,
            ),
            _metric('Garage', forecast.garageCents, Icons.car_repair_rounded),
          ],
        ),
        if (forecast.unavailableTrips > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              '${forecast.unavailableTrips} trajet(s) au garage ignoré(s) dans les prévisions.',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }

  Widget _metric(String label, int cents, IconData icon) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const Spacer(),
          Text(
            _money(cents),
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    ),
  );

  Widget _calendar(List<PlannedTrip> monthTrips) {
    final first = DateTime(_month.year, _month.month);
    final offset = (first.weekday + 6) % 7;
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final count = ((offset + daysInMonth + 6) ~/ 7) * 7;
    final tripsByDay = <int, int>{};
    final stopsByDay = <int, int>{};
    for (final trip in monthTrips) {
      tripsByDay.update(trip.date.day, (value) => value + 1, ifAbsent: () => 1);
    }
    for (final stop in _stops) {
      for (var day = 1; day <= daysInMonth; day++) {
        if (stop.includes(DateTime(_month.year, _month.month, day))) {
          stopsByDay.update(day, (value) => value + 1, ifAbsent: () => 1);
        }
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Mois précédent',
                  onPressed: () => _changeMonth(-1),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Expanded(
                  child: Text(
                    DateFormat('MMMM yyyy', 'fr_FR').format(_month),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Mois suivant',
                  onPressed: () => _changeMonth(1),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
            Row(
              children: const ['L', 'M', 'M', 'J', 'V', 'S', 'D']
                  .map(
                    (day) => Expanded(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            day,
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: count,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 3,
                crossAxisSpacing: 3,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final day = index - offset + 1;
                if (day < 1 || day > daysInMonth) {
                  return const SizedBox.shrink();
                }
                final date = DateTime(_month.year, _month.month, day);
                final selected = DateUtils.isSameDay(date, _selectedDay);
                final tripCount = tripsByDay[day] ?? 0;
                final stopCount = stopsByDay[day] ?? 0;
                return Semantics(
                  button: true,
                  label:
                      '${date.day}, $tripCount trajet(s), $stopCount rendez-vous garage',
                  child: InkWell(
                    key: ValueKey('planning-day-$day'),
                    borderRadius: BorderRadius.circular(13),
                    onTap: () => setState(() => _selectedDay = date),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      decoration: BoxDecoration(
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('$day'),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (tripCount > 0)
                                _dot(
                                  selected
                                      ? Colors.white
                                      : Theme.of(context).colorScheme.tertiary,
                                ),
                              if (stopCount > 0) ...[
                                if (tripCount > 0) const SizedBox(width: 3),
                                _dot(
                                  selected
                                      ? Colors.white70
                                      : Theme.of(context).colorScheme.error,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _legend(Theme.of(context).colorScheme.tertiary, 'Trajet'),
                const SizedBox(width: 18),
                _legend(Theme.of(context).colorScheme.error, 'Garage'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color color) => Container(
    width: 5,
    height: 5,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );

  Widget _legend(Color color, String label) => Row(
    children: [
      _dot(color),
      const SizedBox(width: 5),
      Text(label, style: Theme.of(context).textTheme.labelSmall),
    ],
  );

  void _changeMonth(int amount) => setState(() {
    _month = DateTime(_month.year, _month.month + amount);
    _selectedDay = DateTime(_month.year, _month.month, 1);
  });

  Widget _tripCard(
    PlannedTrip trip,
    Vehicle? vehicle,
    int ikCents,
    int energyCents,
    bool unavailable,
  ) {
    final label = trip.departure.isEmpty && trip.destination.isEmpty
        ? '${(trip.distanceMeters / 1000).toStringAsFixed(0)} km'
        : '${trip.departure.isEmpty ? 'Départ' : trip.departure} → ${trip.destination.isEmpty ? 'Arrivée' : trip.destination}';
    return Card(
      key: ValueKey('planned-trip-${trip.id}'),
      child: ListTile(
        leading: Icon(
          unavailable ? Icons.car_repair_rounded : Icons.route_rounded,
          color: unavailable ? Theme.of(context).colorScheme.error : null,
        ),
        title: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${vehicle?.name ?? 'Véhicule'} · ${trip.professional ? 'Pro' : 'Perso'}${trip.recurrence == 'none' ? '' : ' · ${_recurrenceLabel(trip.recurrence)}'} · IK ${_money(ikCents)} · énergie ${_money(energyCents)}${unavailable ? '\nIndisponible : garage planifié' : ''}',
        ),
        isThreeLine: unavailable,
        trailing: IconButton(
          tooltip: 'Supprimer le trajet planifié',
          onPressed: () => _deleteTrip(trip),
          icon: const Icon(Icons.delete_outline_rounded),
        ),
      ),
    );
  }

  String _recurrenceLabel(String recurrence) => switch (recurrence) {
    'daily' => 'Quotidien',
    'weekly' => 'Hebdomadaire',
    'monthly' => 'Mensuel',
    _ => '',
  };

  Widget _garageCard(GarageStop stop, Vehicle? vehicle) => Card(
    color: Theme.of(context).colorScheme.errorContainer.withValues(alpha: .45),
    child: ListTile(
      leading: const Icon(Icons.car_repair_rounded),
      title: Text(stop.reason),
      subtitle: Text(
        '${vehicle?.name ?? 'Véhicule'} · ${DateFormat('d MMM', 'fr_FR').format(stop.start)} — ${DateFormat('d MMM', 'fr_FR').format(stop.end)} · ${_money(stop.estimatedCostCents)} · trajets suspendus',
      ),
      trailing: IconButton(
        tooltip: 'Supprimer l’immobilisation',
        onPressed: () => _deleteStop(stop),
        icon: const Icon(Icons.delete_outline_rounded),
      ),
    ),
  );

  Widget _garageSection(Map<String, Vehicle> cars) {
    final upcoming =
        _stops
            .where(
              (stop) =>
                  !stop.end.isBefore(DateUtils.dateOnly(DateTime.now())) &&
                  !stop.includes(_selectedDay),
            )
            .toList()
          ..sort((a, b) => a.start.compareTo(b.start));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Garage et indisponibilités',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: 'Ajouter une immobilisation',
                  onPressed: () => _addGarageStop(cars.values.toList()),
                  icon: const Icon(Icons.add_circle_outline_rounded),
                ),
              ],
            ),
            if (upcoming.isEmpty)
              const Text('Aucun arrêt au garage planifié.')
            else
              ...upcoming.map(
                (stop) => _garageCard(stop, cars[stop.vehicleId]),
              ),
          ],
        ),
      ),
    );
  }

  Widget _forecastMethodNote() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 6),
    child: Text(
      'Les IK suivent votre barème et votre cumul annuel. L’énergie utilise votre consommation véhicule et vos derniers tarifs enregistrés (ou une estimation de référence si aucun tarif n’existe). Le loyer s’arrête à la date de fin LOA/LLD; le coût garage saisi est compté le mois du rendez-vous.',
      style: Theme.of(context).textTheme.bodySmall,
    ),
  );

  String _money(int cents) => '${(cents / 100).toStringAsFixed(2)} €';
}

class _PlannedTripSheet extends StatefulWidget {
  const _PlannedTripSheet({
    required this.vehicles,
    required this.initialDate,
    required this.consumptionProfiles,
  });

  final List<Vehicle> vehicles;
  final DateTime initialDate;
  final Map<String, Map<String, double>> consumptionProfiles;

  @override
  State<_PlannedTripSheet> createState() => _PlannedTripSheetState();
}

class _PlannedTripSheetState extends State<_PlannedTripSheet> {
  final _distance = TextEditingController();
  final _departure = TextEditingController();
  final _destination = TextEditingController();
  late DateTime _date = widget.initialDate;
  late DateTime _repeatUntil = DateTime(
    widget.initialDate.year,
    widget.initialDate.month + 2,
    widget.initialDate.day,
  );
  late String _vehicleId = widget.vehicles.first.id;
  String _roadType = 'road';
  String _recurrence = 'none';
  bool _professional = true;
  double _fuelConsumption = 7;

  @override
  void dispose() {
    _distance.dispose();
    _departure.dispose();
    _destination.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = widget.vehicles.firstWhere((item) => item.id == _vehicleId);
    final electric = vehicle.energyType == 'electric';
    final km = double.tryParse(_distance.text.replaceAll(',', '.')) ?? 0;
    final consumption = electric
        ? (widget.consumptionProfiles[_vehicleId]?[_roadType] ??
              ((vehicle.referenceConsumptionWhPerKm ?? 160) / 10))
        : _fuelConsumption;
    final estimate = electric
        ? km * consumption / 100 * .25
        : km * consumption / 100 * 1.8;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        18,
        18,
        MediaQuery.viewInsetsOf(context).bottom + 18,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Planifier un trajet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(DateTime.now().year - 1),
                  lastDate: DateTime(DateTime.now().year + 10),
                );
                if (date != null) {
                  setState(() {
                    _date = date;
                    if (_repeatUntil.isBefore(date)) {
                      _repeatUntil = DateTime(
                        date.year,
                        date.month + 2,
                        date.day,
                      );
                    }
                  });
                }
              },
              icon: const Icon(Icons.calendar_month_rounded),
              label: Text(
                DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(_date),
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              key: const ValueKey('planned-trip-recurrence'),
              initialValue: _recurrence,
              decoration: const InputDecoration(
                labelText: 'Répétition',
                prefixIcon: Icon(Icons.repeat_rounded),
              ),
              items: const [
                DropdownMenuItem(value: 'none', child: Text('Aucune')),
                DropdownMenuItem(value: 'daily', child: Text('Chaque jour')),
                DropdownMenuItem(
                  value: 'weekly',
                  child: Text('Chaque semaine'),
                ),
                DropdownMenuItem(value: 'monthly', child: Text('Chaque mois')),
              ],
              onChanged: (value) =>
                  setState(() => _recurrence = value ?? 'none'),
            ),
            if (_recurrence != 'none') ...[
              const SizedBox(height: 6),
              OutlinedButton.icon(
                key: const ValueKey('planned-trip-repeat-until'),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _repeatUntil.isBefore(_date)
                        ? _date
                        : _repeatUntil,
                    firstDate: _date,
                    lastDate: DateTime(_date.year + 5),
                  );
                  if (picked != null) {
                    setState(() => _repeatUntil = picked);
                  }
                },
                icon: const Icon(Icons.event_repeat_rounded),
                label: Text(
                  'Répéter jusqu’au ${DateFormat('d MMM yyyy', 'fr_FR').format(_repeatUntil)}',
                ),
              ),
              Text(
                'Les occurrences apparaîtront dans le calendrier et les prévisions.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _vehicleId,
              decoration: const InputDecoration(labelText: 'Véhicule'),
              items: widget.vehicles
                  .map(
                    (car) =>
                        DropdownMenuItem(value: car.id, child: Text(car.name)),
                  )
                  .toList(),
              onChanged: (value) =>
                  setState(() => _vehicleId = value ?? _vehicleId),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Professionnel')),
                ButtonSegment(value: false, label: Text('Personnel')),
              ],
              selected: {_professional},
              onSelectionChanged: (value) =>
                  setState(() => _professional = value.first),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _departure,
              decoration: const InputDecoration(
                labelText: 'Départ (facultatif)',
              ),
            ),
            TextField(
              controller: _destination,
              decoration: const InputDecoration(
                labelText: 'Destination (facultatif)',
              ),
            ),
            TextField(
              key: const ValueKey('planned-trip-distance'),
              controller: _distance,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Distance (km)'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            if (electric)
              DropdownButtonFormField<String>(
                initialValue: _roadType,
                decoration: const InputDecoration(
                  labelText: 'Profil de consommation',
                ),
                items: const [
                  DropdownMenuItem(value: 'city', child: Text('Ville')),
                  DropdownMenuItem(value: 'road', child: Text('Route')),
                  DropdownMenuItem(
                    value: 'expressway',
                    child: Text('Voie express'),
                  ),
                  DropdownMenuItem(value: 'highway', child: Text('Autoroute')),
                ],
                onChanged: (value) =>
                    setState(() => _roadType = value ?? 'road'),
              )
            else
              TextFormField(
                initialValue: '7',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Consommation prévue (L/100 km)',
                ),
                onChanged: (value) => setState(
                  () => _fuelConsumption =
                      double.tryParse(value.replaceAll(',', '.')) ?? 7,
                ),
              ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.bolt_rounded),
                title: Text(
                  'Énergie estimée : ${estimate.toStringAsFixed(2)} €',
                ),
                subtitle: const Text(
                  'Le coût final sera recalculé avec les tarifs récents du véhicule.',
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const ValueKey('save-planned-trip'),
                onPressed: km <= 0
                    ? null
                    : () => Navigator.pop(
                        context,
                        PlannedTrip(
                          id: 'planned-${DateTime.now().microsecondsSinceEpoch}',
                          vehicleId: _vehicleId,
                          date: _date,
                          distanceMeters: (km * 1000).round(),
                          professional: _professional,
                          departure: _departure.text.trim(),
                          destination: _destination.text.trim(),
                          roadType: _roadType,
                          fuelConsumptionLPer100Km: _fuelConsumption,
                          recurrence: _recurrence,
                          recurrenceUntil: _recurrence == 'none'
                              ? null
                              : _repeatUntil,
                        ),
                      ),
                icon: const Icon(Icons.event_available_rounded),
                label: const Text('Ajouter au calendrier'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GarageStopSheet extends StatefulWidget {
  const _GarageStopSheet({required this.vehicles, required this.initialDate});
  final List<Vehicle> vehicles;
  final DateTime initialDate;

  @override
  State<_GarageStopSheet> createState() => _GarageStopSheetState();
}

class _GarageStopSheetState extends State<_GarageStopSheet> {
  final _reason = TextEditingController(text: 'Rendez-vous au garage');
  final _cost = TextEditingController();
  late DateTime _start = widget.initialDate;
  late DateTime _end = widget.initialDate;
  late String _vehicleId = widget.vehicles.first.id;

  @override
  void dispose() {
    _reason.dispose();
    _cost.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool start) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: start ? _start : _end,
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 10),
    );
    if (selected == null) return;
    setState(() {
      if (start) {
        _start = selected;
        if (_end.isBefore(_start)) _end = _start;
      } else {
        _end = selected.isBefore(_start) ? _start : selected;
      }
    });
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      18,
      18,
      18,
      MediaQuery.viewInsetsOf(context).bottom + 18,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Indisponibilité du véhicule',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: _vehicleId,
          decoration: const InputDecoration(labelText: 'Véhicule'),
          items: widget.vehicles
              .map(
                (car) => DropdownMenuItem(value: car.id, child: Text(car.name)),
              )
              .toList(),
          onChanged: (value) =>
              setState(() => _vehicleId = value ?? _vehicleId),
        ),
        TextField(
          controller: _reason,
          decoration: const InputDecoration(labelText: 'Motif'),
        ),
        TextField(
          controller: _cost,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Coût estimé (€)',
            helperText: 'Facultatif · compté dans les dépenses du mois.',
          ),
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pickDate(true),
                child: Text(
                  'Du ${DateFormat('d MMM', 'fr_FR').format(_start)}',
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pickDate(false),
                child: Text('Au ${DateFormat('d MMM', 'fr_FR').format(_end)}'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            key: const ValueKey('save-garage-stop'),
            onPressed: () => Navigator.pop(
              context,
              GarageStop(
                id: 'garage-${DateTime.now().microsecondsSinceEpoch}',
                vehicleId: _vehicleId,
                start: _start,
                end: _end,
                reason: _reason.text.trim().isEmpty
                    ? 'Garage'
                    : _reason.text.trim(),
                estimatedCostCents:
                    ((double.tryParse(_cost.text.replaceAll(',', '.')) ?? 0) *
                            100)
                        .round(),
              ),
            ),
            child: const Text('Bloquer cette période'),
          ),
        ),
      ],
    ),
  );
}
