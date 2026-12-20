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
            const SizedBox(height: 12),
            TextFormField(
              controller: _departure,
              decoration: const InputDecoration(labelText: 'Départ'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _destination,
              decoration: const InputDecoration(labelText: 'Destination'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _distance,
              decoration: const InputDecoration(
                labelText: 'Distance aller (km)',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) => _parseDouble(value ?? '') <= 0
                  ? 'Distance positive obligatoire'
                  : null,
            ),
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
