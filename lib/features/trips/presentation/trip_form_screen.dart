import 'dart:io';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../mileage/domain/mileage_calculator.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import 'trips_providers.dart';

class TripFormScreen extends ConsumerStatefulWidget {
  const TripFormScreen({super.key, this.trip});

  final Trip? trip;

  @override
  ConsumerState<TripFormScreen> createState() => _TripFormScreenState();
}

class _FormIntro extends StatelessWidget {
  const _FormIntro();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Theme.of(context).colorScheme.primary.withValues(alpha: .14),
          Theme.of(context).colorScheme.surface,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: .22),
      ),
    ),
    child: Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.route_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CARNET DE DÉPLACEMENT',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Déclarer un trajet',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Distance, véhicule et indemnités réunis.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _FormHeading extends StatelessWidget {
  const _FormHeading(this.title, this.subtitle);
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 3),
      Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}

class _TripFormScreenState extends ConsumerState<TripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _departure;
  late final TextEditingController _destination;
  late final TextEditingController _distance;
  late final TextEditingController _rate;
  late final TextEditingController _reimbursed;
  late DateTime _date;
  late String _vehicleId;
  late String _tripType;
  List<double>? _departurePoint;
  List<double>? _destinationPoint;
  bool _routing = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final trip = widget.trip;
    _departure = TextEditingController(text: trip?.departure);
    _destination = TextEditingController(text: trip?.destination);
    _distance = TextEditingController(
      text: trip == null ? '' : (trip.distanceMeters / 1000).toStringAsFixed(1),
    );
    _rate = TextEditingController(text: '');
    _reimbursed = TextEditingController(
      text: trip == null
          ? ''
          : (trip.reimbursedAmountCents / 100).toStringAsFixed(2),
    );
    _date = trip?.tripDate ?? DateTime.now();
    _vehicleId = trip?.vehicleId ?? '';
    _tripType = trip?.tripType ?? 'professional';
  }

  @override
  void dispose() {
    _departure.dispose();
    _destination.dispose();
    _distance.dispose();
    _rate.dispose();
    _reimbursed.dispose();
    super.dispose();
  }

  double _parseDouble(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.')) ?? 0;

  Future<void> _searchPlace(TextEditingController field, bool departure) async {
    final query = field.text.trim();
    if (query.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Saisissez au moins 3 caractères pour rechercher un lieu.',
          ),
        ),
      );
      return;
    }
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 8);
      final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
        'q': query,
        'format': 'jsonv2',
        'limit': '5',
        'countrycodes': 'fr',
      });
      final request = await client.getUrl(uri);
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 (route search)',
      );
      final response = await request.close();
      final rows =
          jsonDecode(await response.transform(utf8.decoder).join()) as List;
      client.close(force: true);
      if (!mounted) return;
      if (rows.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Aucun lieu trouvé. Vérifiez le nom ou saisissez la distance.',
            ),
          ),
        );
        return;
      }
      final selected = await showModalBottomSheet<Map<String, dynamic>>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(12),
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Choisir un lieu',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ...rows.map(
                (row) => ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(
                    '${row['name'] ?? row['display_name']}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${row['display_name']}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () =>
                      Navigator.pop(context, row as Map<String, dynamic>),
                ),
              ),
            ],
          ),
        ),
      );
      if (selected == null || !mounted) return;
      field.text = '${selected['name'] ?? selected['display_name']}';
      final point = [
        double.parse('${selected['lon']}'),
        double.parse('${selected['lat']}'),
      ];
      setState(() {
        if (departure) {
          _departurePoint = point;
        } else {
          _destinationPoint = point;
        }
      });
      await _calculateRoute();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Recherche cartographique indisponible. Vous pouvez saisir la distance manuellement.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _calculateRoute() async {
    final start = _departurePoint;
    final end = _destinationPoint;
    if (start == null || end == null) return;
    setState(() => _routing = true);
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https(
        'router.project-osrm.org',
        '/route/v1/driving/${start[0]},${start[1]};${end[0]},${end[1]}',
        {'overview': 'false'},
      );
      final response = await (await client.getUrl(uri)).close();
      final payload =
          jsonDecode(await response.transform(utf8.decoder).join())
              as Map<String, dynamic>;
      final routes = payload['routes'] as List? ?? const [];
      if (routes.isNotEmpty && mounted) {
        _distance.text = (((routes.first as Map)['distance'] as num) / 1000)
            .toStringAsFixed(1);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Calcul de l’itinéraire impossible. Entrez la distance manuellement.',
            ),
          ),
        );
      }
    } finally {
      client.close(force: true);
      if (mounted) setState(() => _routing = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_vehicleId.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Sélectionnez un véhicule')));
      return;
    }

    setState(() => _saving = true);
    final distanceKm = _parseDouble(_distance.text);
    final distanceMeters = (distanceKm * 1000).round();
    final rateEurosPerKm = _parseDouble(_rate.text);
    final reimbursedEuros = _parseDouble(_reimbursed.text);

    final result = const MileageCalculator().calculate(
      MileageCalculationInput(
        distanceMeters: distanceMeters,
        kind: MileageScaleKind.manual,
        rateMicroEurosPerKm: (rateEurosPerKm * 1000000).round(),
      ),
    );

    final snapshot = jsonEncode({
      'scaleType': 'manual',
      'distanceMeters': distanceMeters,
      'rateMicroEurosPerKm': (rateEurosPerKm * 1000000).round(),
      'calculatedAt': DateTime.now().toIso8601String(),
    });

    final repository = ref.read(tripRepositoryProvider);
    if (widget.trip == null) {
      await repository.insert(
        TripsCompanion.insert(
          id: 'trip-${DateTime.now().microsecondsSinceEpoch}',
          vehicleId: _vehicleId,
          tripDate: _date,
          departure: Value(
            _departure.text.trim().isEmpty ? null : _departure.text.trim(),
          ),
          destination: Value(
            _destination.text.trim().isEmpty ? null : _destination.text.trim(),
          ),
          distanceMeters: distanceMeters,
          tripType: Value(_tripType),
          mileageAmountCents: Value(result.amountCents),
          reimbursedAmountCents: Value((reimbursedEuros * 100).round()),
          scaleSnapshotJson: Value(snapshot),
        ),
      );
    } else {
      await repository.updateById(
        widget.trip!.id,
        TripsCompanion(
          tripDate: Value(_date),
          departure: Value(
            _departure.text.trim().isEmpty ? null : _departure.text.trim(),
          ),
          destination: Value(
            _destination.text.trim().isEmpty ? null : _destination.text.trim(),
          ),
          distanceMeters: Value(distanceMeters),
          tripType: Value(_tripType),
          mileageAmountCents: Value(result.amountCents),
          reimbursedAmountCents: Value((reimbursedEuros * 100).round()),
          scaleSnapshotJson: Value(snapshot),
        ),
      );
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(activeVehiclesProvider);
    final selectedVehicle = vehicles.valueOrNull
        ?.where((vehicle) => vehicle.id == _vehicleId)
        .firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.trip == null ? 'Nouveau trajet' : 'Modifier le trajet',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            const _FormIntro(),
            const SizedBox(height: 20),
            const _FormHeading(
              'Informations du trajet',
              'Date, véhicule et motif',
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (date != null) setState(() => _date = date);
              },
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(
                '${_date.day.toString().padLeft(2, '0')}/${_date.month.toString().padLeft(2, '0')}/${_date.year}',
              ),
            ),
            const SizedBox(height: 12),
            vehicles.when(
              loading: () => const LinearProgressIndicator(),
              error: (error, stack) =>
                  Text('Impossible de charger les véhicules: $error'),
              data: (items) => DropdownButtonFormField<String>(
                initialValue: _vehicleId.isEmpty ? null : _vehicleId,
                decoration: const InputDecoration(labelText: 'Véhicule'),
                items: items
                    .map(
                      (vehicle) => DropdownMenuItem(
                        value: vehicle.id,
                        child: Text(vehicle.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _vehicleId = value ?? ''),
              ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'professional',
                  label: Text('Professionnel'),
                ),
                ButtonSegment(value: 'personal', label: Text('Personnel')),
                ButtonSegment(value: 'other', label: Text('Autre')),
              ],
              selected: {_tripType},
              onSelectionChanged: (values) =>
                  setState(() => _tripType = values.first),
            ),
            const SizedBox(height: 22),
            const _FormHeading(
              'Itinéraire',
              'Recherchez les lieux ou indiquez la distance',
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 12),
            TextFormField(
              controller: _departure,
              decoration: InputDecoration(
                labelText: 'Départ',
                suffixIcon: IconButton(
                  tooltip: 'Rechercher sur la carte',
                  icon: const Icon(Icons.map_outlined),
                  onPressed: () => _searchPlace(_departure, true),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const _FormHeading(
              'Indemnités',
              'Montant calculé et remboursement reçu',
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _destination,
              decoration: InputDecoration(
                labelText: 'Destination',
                suffixIcon: IconButton(
                  tooltip: 'Rechercher sur la carte',
                  icon: const Icon(Icons.map_outlined),
                  onPressed: () => _searchPlace(_destination, false),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _distance,
              decoration: InputDecoration(
                labelText: 'Distance aller (km)',
                helperText: _routing
                    ? 'Calcul de l’itinéraire…'
                    : 'Distance calculée depuis les lieux choisis ou saisie manuellement.',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {}),
              validator: (value) => _parseDouble(value ?? '') <= 0
                  ? 'Distance positive obligatoire'
                  : null,
            ),
            if (selectedVehicle?.energyType == 'electric' &&
                selectedVehicle?.referenceConsumptionWhPerKm != null &&
                selectedVehicle!.referenceConsumptionWhPerKm! > 0) ...[
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Builder(
                    builder: (context) {
                      final km = _parseDouble(_distance.text);
                      final whPerKm =
                          selectedVehicle.referenceConsumptionWhPerKm!;
                      final estimatedKwh = km * whPerKm / 1000;
                      final effectiveWltpKm =
                          (selectedVehicle.wltpRangeMeters ?? 0) /
                          1000 *
                          (1000 -
                              (selectedVehicle.batteryDegradationPermille ??
                                  0)) /
                          1000;
                      final availableKwh =
                          (selectedVehicle.batteryUsableWh ?? 0) /
                          1000 *
                          (1000 -
                              (selectedVehicle.batteryDegradationPermille ??
                                  0)) /
                          1000;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.bolt_rounded),
                              const SizedBox(width: 8),
                              Text(
                                'Estimation de consommation',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${estimatedKwh.toStringAsFixed(1)} kWh pour ${km.toStringAsFixed(1)} km · $whPerKm Wh/km',
                          ),
                          if (effectiveWltpKm > 0)
                            Text(
                              'Autonomie WLTP corrigée de la dégradation : ${effectiveWltpKm.round()} km',
                            ),
                          if (km > 0 &&
                              availableKwh > 0 &&
                              estimatedKwh > availableKwh)
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Text(
                                'Cette distance dépasse l’énergie estimée disponible dans la batterie.',
                                style: TextStyle(color: Colors.orange),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _rate,
              decoration: const InputDecoration(
                labelText: 'Tarif manuel (€/km)',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) =>
                  _parseDouble(value ?? '') < 0 ? 'Tarif invalide' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _reimbursed,
              decoration: const InputDecoration(
                labelText: 'IK réellement remboursées (€)',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.check),
              label: Text(
                widget.trip == null ? 'Enregistrer le trajet' : 'Mettre à jour',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
