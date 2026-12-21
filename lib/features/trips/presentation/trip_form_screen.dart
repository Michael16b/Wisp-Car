import 'dart:io';
import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../mileage/domain/mileage_calculator.dart';
import '../../mileage/domain/french_mileage_scale.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import 'trips_providers.dart';

class TripFormScreen extends ConsumerStatefulWidget {
  const TripFormScreen({super.key, this.trip});

  final Trip? trip;

  @override
  ConsumerState<TripFormScreen> createState() => _TripFormScreenState();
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
  List<Map<String, dynamic>> _departureSuggestions = const [];
  List<Map<String, dynamic>> _destinationSuggestions = const [];
  Timer? _departureSearchTimer;
  Timer? _destinationSearchTimer;
  bool _routing = false;
  bool _saving = false;
  bool _professionalUse = false;
  Map<String, dynamic> _mileagePreferences = const {};
  TrackingUnits _units = const TrackingUnits();
  Map<String, double> _consumptionProfile = const {};
  String _roadType = 'road';
  bool _addReturnTrip = false;
  DateTime? _returnDate;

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
    _roadType = trip?.roadType ?? 'road';
    _loadMileagePreferences();
    _loadUnits();
    if (_vehicleId.isNotEmpty) _loadConsumptionProfile(_vehicleId);
  }

  Future<void> _loadMileagePreferences() async {
    final json = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('mileage_preferences');
    if (!mounted) return;
    if (json != null) {
      try {
        _mileagePreferences = jsonDecode(json) as Map<String, dynamic>;
        _professionalUse = _mileagePreferences['professionalUse'] == true;
      } catch (_) {}
    }
    if (!_professionalUse && widget.trip == null) _tripType = 'personal';
    setState(() {});
  }

  Future<void> _loadUnits() async {
    _units = await TrackingUnits.load(ref.read(appDatabaseProvider));
    if (!mounted) return;
    if (widget.trip != null) {
      _distance.text = _units
          .fromKm(widget.trip!.distanceMeters / 1000)
          .toStringAsFixed(1);
    }
    setState(() {});
  }

  Future<void> _loadConsumptionProfile(String vehicleId) async {
    final json = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('vehicle_consumption_$vehicleId');
    if (!mounted || vehicleId != _vehicleId || json == null) return;
    try {
      final values = jsonDecode(json) as Map<String, dynamic>;
      setState(() {
        _consumptionProfile = values.map(
          (key, value) => MapEntry(key, (value as num).toDouble()),
        );
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _departure.dispose();
    _destination.dispose();
    _distance.dispose();
    _rate.dispose();
    _reimbursed.dispose();
    _departureSearchTimer?.cancel();
    _destinationSearchTimer?.cancel();
    super.dispose();
  }

  double _parseDouble(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.')) ?? 0;

  void _schedulePlaceSuggestions(String value, bool departure) {
    final oldTimer = departure
        ? _departureSearchTimer
        : _destinationSearchTimer;
    oldTimer?.cancel();
    final query = value.trim();
    if (query.length < 3) {
      setState(() {
        if (departure) {
          _departureSuggestions = const [];
        } else {
          _destinationSuggestions = const [];
        }
      });
      return;
    }
    final timer = Timer(const Duration(milliseconds: 450), () {
      _loadPlaceSuggestions(query, departure);
    });
    if (departure) {
      _departureSearchTimer = timer;
    } else {
      _destinationSearchTimer = timer;
    }
  }

  Future<void> _loadPlaceSuggestions(String query, bool departure) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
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
      if (response.statusCode != 200) return;
      final rows =
          jsonDecode(await response.transform(utf8.decoder).join()) as List;
      if (!mounted) return;
      final controller = departure ? _departure : _destination;
      if (controller.text.trim() != query) return;
      setState(() {
        final suggestions = rows.cast<Map<String, dynamic>>().toList();
        if (departure) {
          _departureSuggestions = suggestions;
        } else {
          _destinationSuggestions = suggestions;
        }
      });
    } catch (_) {
      // Manual distance remains available when the map search is offline.
    } finally {
      client.close(force: true);
    }
  }

  Widget _placeSuggestions(bool departure) {
    final suggestions = departure
        ? _departureSuggestions
        : _destinationSuggestions;
    if (suggestions.isEmpty) return const SizedBox.shrink();
    final field = departure ? _departure : _destination;
    return Card(
      margin: const EdgeInsets.only(top: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: suggestions
            .map(
              (row) => ListTile(
                dense: true,
                leading: const Icon(Icons.location_on_outlined),
                title: Text(
                  '${row['name'] ?? row['display_name']}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  '${row['display_name']}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => _selectPlace(row, field, departure),
              ),
            )
            .toList(),
      ),
    );
  }

  Future<void> _selectPlace(
    Map<String, dynamic> selected,
    TextEditingController field,
    bool departure,
  ) async {
    field.text = '${selected['name'] ?? selected['display_name']}';
    final point = [
      double.parse('${selected['lon']}'),
      double.parse('${selected['lat']}'),
    ];
    setState(() {
      if (departure) {
        _departureSuggestions = const [];
        _departurePoint = point;
      } else {
        _destinationSuggestions = const [];
        _destinationPoint = point;
      }
    });
    await _calculateRoute();
  }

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
      await _selectPlace(selected, field, departure);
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
        _distance.text = _units
            .fromKm(((routes.first as Map)['distance'] as num) / 1000)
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
    final distanceKm = _units.toKm(_parseDouble(_distance.text));
    final distanceMeters = (distanceKm * 1000).round();
    final rateEurosPerKm = _parseDouble(_rate.text);
    final reimbursedEuros = _parseDouble(_reimbursed.text);
    final settings = SettingsRepository(ref.read(appDatabaseProvider));
    final preferencesJson = await settings.getJson('mileage_preferences');
    Map<String, dynamic> preferences = _mileagePreferences;
    if (preferencesJson != null) {
      try {
        preferences = jsonDecode(preferencesJson) as Map<String, dynamic>;
      } catch (_) {}
    }
    final scale = (preferences['scale'] as String?) ?? 'fiscal';
    final resetEachYear = preferences['resetEachFiscalYear'] as bool? ?? true;
    final previousYear = (preferences['previousAnnualKmYear'] as num?)?.toInt();
    final savedPreviousAnnualKm =
        (preferences['previousAnnualKm'] as num?)?.toInt() ?? 0;
    final previousAnnualKm =
        resetEachYear && previousYear != null && previousYear != _date.year
        ? 0
        : savedPreviousAnnualKm;
    final electricUplift = preferences['electricUplift'] as bool? ?? true;
    final companyRate =
        (preferences['companyRateEuroPerKm'] as num?)?.toDouble() ?? .6;
    final yearlyTrips = await ref.read(tripRepositoryProvider).watchAll().first;
    final priorRecordedKm = yearlyTrips
        .where(
          (trip) =>
              (!resetEachYear || trip.tripDate.year == _date.year) &&
              !trip.tripDate.isAfter(_date) &&
              trip.tripType == 'professional' &&
              trip.id != widget.trip?.id,
        )
        .fold<int>(0, (sum, trip) => sum + trip.distanceMeters ~/ 1000);
    final yearToDateKm = previousAnnualKm + priorRecordedKm;
    final chosenVehicle = (await ref.read(vehicleRepositoryProvider).getAll())
        .where((vehicle) => vehicle.id == _vehicleId)
        .firstOrNull;
    final isManualRate = _rate.text.trim().isNotEmpty;
    final vehicleProfessionalUse = chosenVehicle?.professionalUse ?? false;
    final mileageCents = !vehicleProfessionalUse && _tripType == 'professional'
        ? 0
        : isManualRate
        ? const MileageCalculator()
              .calculate(
                MileageCalculationInput(
                  distanceMeters: distanceMeters,
                  kind: MileageScaleKind.manual,
                  rateMicroEurosPerKm: (rateEurosPerKm * 1000000).round(),
                ),
              )
              .amountCents
        : scale == 'company'
        ? (distanceKm * companyRate * 100).round()
        : scale == 'custom'
        ? _customMileageAmountCents(
            preferences['customTiers'] as List? ?? const [],
            yearToDateKm,
            distanceKm.round(),
          )
        : FrenchMileageScale.reimbursementCents(
            yearToDateKm: yearToDateKm,
            tripKm: distanceKm.round(),
            fiscalPower: chosenVehicle?.fiscalPower ?? 5,
            energyType: chosenVehicle?.energyType ?? 'thermal',
            electricUpliftEnabled: electricUplift,
          );

    final snapshot = jsonEncode({
      'scaleType': isManualRate ? 'manual' : scale,
      'distanceMeters': distanceMeters,
      'rateMicroEurosPerKm':
          (isManualRate ? rateEurosPerKm : companyRate) * 1000000,
      'yearToDateKmBeforeTrip': yearToDateKm,
      'annualReset': resetEachYear,
      'electricUplift': electricUplift,
      'professionalUse': vehicleProfessionalUse,
      'calculatedAt': DateTime.now().toIso8601String(),
    });
    final returnYearToDateKm =
        resetEachYear && (_returnDate ?? _date).year != _date.year
        ? 0
        : yearToDateKm + distanceKm.round();
    final returnMileageCents =
        !vehicleProfessionalUse && _tripType == 'professional'
        ? 0
        : scale == 'company'
        ? (distanceKm * companyRate * 100).round()
        : scale == 'custom'
        ? _customMileageAmountCents(
            preferences['customTiers'] as List? ?? const [],
            returnYearToDateKm,
            distanceKm.round(),
          )
        : FrenchMileageScale.reimbursementCents(
            yearToDateKm: returnYearToDateKm,
            tripKm: distanceKm.round(),
            fiscalPower: chosenVehicle?.fiscalPower ?? 5,
            energyType: chosenVehicle?.energyType ?? 'thermal',
            electricUpliftEnabled: electricUplift,
          );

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
          roadType: Value(_roadType),
          mileageAmountCents: Value(mileageCents),
          reimbursedAmountCents: Value((reimbursedEuros * 100).round()),
          scaleSnapshotJson: Value(snapshot),
        ),
      );
    } else {
      await repository.updateById(
        widget.trip!.id,
        TripsCompanion(
          vehicleId: Value(_vehicleId),
          tripDate: Value(_date),
          departure: Value(
            _departure.text.trim().isEmpty ? null : _departure.text.trim(),
          ),
          destination: Value(
            _destination.text.trim().isEmpty ? null : _destination.text.trim(),
          ),
          distanceMeters: Value(distanceMeters),
          tripType: Value(_tripType),
          roadType: Value(_roadType),
          mileageAmountCents: Value(mileageCents),
          reimbursedAmountCents: Value((reimbursedEuros * 100).round()),
          scaleSnapshotJson: Value(snapshot),
        ),
      );
    }

    if (widget.trip == null &&
        _addReturnTrip &&
        _departure.text.trim().isNotEmpty &&
        _destination.text.trim().isNotEmpty) {
      await repository.insert(
        TripsCompanion.insert(
          id: 'trip-${DateTime.now().microsecondsSinceEpoch}-return',
          vehicleId: _vehicleId,
          tripDate: _returnDate ?? _date,
          departure: Value(_destination.text.trim()),
          destination: Value(_departure.text.trim()),
          distanceMeters: distanceMeters,
          tripType: Value(_tripType),
          roadType: Value(_roadType),
          mileageAmountCents: Value(returnMileageCents),
          scaleSnapshotJson: Value(snapshot),
        ),
      );
    }

    if (mounted) context.pop();
  }

  int _customMileageAmountCents(
    List<dynamic> rawTiers,
    int startKm,
    int tripKm,
  ) {
    final tiers = <MileageBracket>[];
    var lowerKm = 0;
    for (final raw in rawTiers.whereType<Map>()) {
      final rate = (raw['rateEuroPerKm'] as num?)?.toDouble() ?? 0;
      final upper = (raw['upperKm'] as num?)?.toInt();
      if (rate < 0 || (upper != null && upper <= lowerKm)) continue;
      tiers.add(
        MileageBracket(
          lowerMeters: lowerKm * 1000,
          upperMeters: upper == null ? null : upper * 1000,
          rateMicroEurosPerKm: (rate * 1000000).round(),
        ),
      );
      if (upper == null) break;
      lowerKm = upper;
    }
    if (tiers.isEmpty) return 0;
    return const MileageCalculator().calculateProgressiveMileageCents(
      brackets: tiers,
      previousAnnualMeters: startKm.clamp(0, 1000000) * 1000,
      tripMeters: tripKm.clamp(0, 1000000) * 1000,
    );
  }

  String _roadTypeLabel(String roadType) => switch (roadType) {
    'city' => 'ville',
    'expressway' => 'voie express',
    'highway' => 'autoroute',
    _ => 'route',
  };

  String _tripAllowancePreview(Vehicle? vehicle, List<Trip> allTrips) {
    final km = _units.toKm(_parseDouble(_distance.text));
    if (_tripType != 'professional') {
      return 'Aucune indemnité pour ce type de trajet.';
    }
    if (vehicle?.professionalUse != true) {
      return 'Usage professionnel désactivé pour ce véhicule dans le garage.';
    }
    if (_parseDouble(_distance.text) <= 0) {
      return 'Saisissez la distance pour calculer votre indemnité.';
    }
    final resetEachYear =
        _mileagePreferences['resetEachFiscalYear'] as bool? ?? true;
    final preferenceYear = (_mileagePreferences['previousAnnualKmYear'] as num?)
        ?.toInt();
    final previousManualKm =
        resetEachYear && preferenceYear != null && preferenceYear != _date.year
        ? 0
        : (_mileagePreferences['previousAnnualKm'] as num?)?.toInt() ?? 0;
    final previousRecordedKm = allTrips
        .where(
          (trip) =>
              trip.id != widget.trip?.id &&
              trip.tripType == 'professional' &&
              trip.tripDate.year == _date.year &&
              !trip.tripDate.isAfter(_date),
        )
        .fold<int>(0, (total, trip) => total + trip.distanceMeters ~/ 1000);
    final yearToDateKm = previousManualKm + previousRecordedKm;
    final scale = _mileagePreferences['scale'] as String? ?? 'fiscal';
    final companyRate =
        (_mileagePreferences['companyRateEuroPerKm'] as num?)?.toDouble() ?? .6;
    final cents = scale == 'company'
        ? (km * companyRate * 100).round()
        : scale == 'custom'
        ? _customMileageAmountCents(
            _mileagePreferences['customTiers'] as List? ?? const [],
            yearToDateKm,
            km.round(),
          )
        : FrenchMileageScale.reimbursementCents(
            yearToDateKm: yearToDateKm,
            tripKm: km.round(),
            fiscalPower: vehicle?.fiscalPower ?? 5,
            energyType: vehicle?.energyType ?? 'thermal',
            electricUpliftEnabled:
                _mileagePreferences['electricUplift'] as bool? ?? true,
          );
    return 'Environ ${(cents / 100).toStringAsFixed(2)} € · $scale · cumul avant trajet : $yearToDateKm km.';
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(activeVehiclesProvider);
    final allVehicles = ref.watch(allVehiclesProvider);
    final allTrips = ref.watch(tripsProvider).valueOrNull ?? const <Trip>[];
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
          padding: const EdgeInsets.all(16),
          children: [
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
              data: (items) {
                final uniqueById = <String, Vehicle>{};
                for (final item in items) {
                  uniqueById.putIfAbsent(item.id, () => item);
                }
                final selectable = uniqueById.values.toList();
                if (_vehicleId.isNotEmpty &&
                    !uniqueById.containsKey(_vehicleId) &&
                    selectable.isEmpty &&
                    allVehicles.isLoading) {
                  return const LinearProgressIndicator();
                }
                if (_vehicleId.isNotEmpty &&
                    !uniqueById.containsKey(_vehicleId)) {
                  final archived = allVehicles.valueOrNull
                      ?.where((item) => item.id == _vehicleId)
                      .firstOrNull;
                  if (archived != null) selectable.add(archived);
                }
                if (_vehicleId.isNotEmpty &&
                    !selectable.any((item) => item.id == _vehicleId) &&
                    allVehicles.hasValue) {
                  _vehicleId = selectable.isNotEmpty ? selectable.first.id : '';
                }
                if (_vehicleId.isEmpty && selectable.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted && _vehicleId.isEmpty) {
                      setState(() => _vehicleId = selectable.first.id);
                      _loadConsumptionProfile(selectable.first.id);
                    }
                  });
                }
                return DropdownButtonFormField<String>(
                  initialValue: _vehicleId.isEmpty ? null : _vehicleId,
                  decoration: const InputDecoration(labelText: 'Véhicule'),
                  items: selectable
                      .map(
                        (vehicle) => DropdownMenuItem(
                          value: vehicle.id,
                          child: Text(vehicle.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _vehicleId = value ?? '';
                      _consumptionProfile = const {};
                    });
                    if (value != null) _loadConsumptionProfile(value);
                  },
                );
              },
            ),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: [
                if (selectedVehicle?.professionalUse == true ||
                    widget.trip?.tripType == 'professional')
                  const ButtonSegment(
                    value: 'professional',
                    label: Text('Professionnel'),
                  ),
                const ButtonSegment(
                  value: 'personal',
                  label: Text('Personnel'),
                ),
                const ButtonSegment(value: 'other', label: Text('Autre')),
              ],
              selected: {_tripType},
              onSelectionChanged: (values) =>
                  setState(() => _tripType = values.first),
            ),
            if (_tripType == 'professional' &&
                selectedVehicle != null &&
                !selectedVehicle.professionalUse)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text(
                  'Activez « Usage professionnel » dans le garage pour calculer les indemnités de cette voiture.',
                ),
              ),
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
              onChanged: (value) => _schedulePlaceSuggestions(value, true),
            ),
            _placeSuggestions(true),
            const SizedBox(height: 12),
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
              onChanged: (value) => _schedulePlaceSuggestions(value, false),
            ),
            _placeSuggestions(false),
            const SizedBox(height: 12),
            TextFormField(
              controller: _distance,
              decoration: InputDecoration(
                labelText: 'Distance aller (${_units.distance})',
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
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: const ValueKey('trip-road-type'),
              initialValue: _roadType,
              decoration: const InputDecoration(
                labelText: 'Type de route pour la consommation',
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
              onChanged: (value) => setState(() => _roadType = value ?? 'road'),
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
                      final km = _units.toKm(_parseDouble(_distance.text));
                      final profileKwhPer100Km = _consumptionProfile[_roadType];
                      final whPerKm = profileKwhPer100Km == null
                          ? selectedVehicle.referenceConsumptionWhPerKm!
                          : (profileKwhPer100Km * 10).round();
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
                            '${_units.fromKwh(estimatedKwh).toStringAsFixed(1)} ${_units.energy} pour ${_units.fromKm(km).toStringAsFixed(1)} ${_units.distance} · ${(whPerKm / 10).toStringAsFixed(1)} kWh/100 km (${_roadTypeLabel(_roadType)})',
                          ),
                          if (effectiveWltpKm > 0)
                            Text(
                              'Autonomie WLTP corrigée de la dégradation : ${_units.fromKm(effectiveWltpKm).round()} ${_units.distance}',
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
            SwitchListTile.adaptive(
              key: const ValueKey('trip-add-return'),
              contentPadding: EdgeInsets.zero,
              title: const Text('Ajouter aussi le trajet retour'),
              subtitle: const Text(
                'Crée un second trajet avec les lieux inversés.',
              ),
              value: _addReturnTrip,
              onChanged: (value) => setState(() {
                _addReturnTrip = value;
                _returnDate ??= _date;
              }),
            ),
            if (_addReturnTrip)
              OutlinedButton.icon(
                key: const ValueKey('trip-return-date'),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _returnDate ?? _date,
                    firstDate: _date,
                    lastDate: DateTime(_date.year + 2),
                    helpText: 'Date du trajet retour',
                  );
                  if (picked != null) setState(() => _returnDate = picked);
                },
                icon: const Icon(Icons.event_outlined),
                label: Text(
                  'Retour le ${(_returnDate ?? _date).day.toString().padLeft(2, '0')}/${(_returnDate ?? _date).month.toString().padLeft(2, '0')}/${(_returnDate ?? _date).year}',
                ),
              ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.payments_outlined),
                title: const Text('Indemnité kilométrique estimée'),
                subtitle: Text(
                  _tripAllowancePreview(selectedVehicle, allTrips),
                ),
              ),
            ),
            TextFormField(
              controller: _reimbursed,
              decoration: const InputDecoration(
                labelText: 'Montant remboursé réellement (€) · facultatif',
                helperText:
                    'À renseigner une fois le remboursement reçu. Le gain prévisionnel est calculé automatiquement.',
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
