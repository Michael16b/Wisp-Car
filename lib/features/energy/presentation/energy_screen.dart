import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/widgets/empty_state.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import 'energy_providers.dart';

class EnergyScreen extends ConsumerWidget {
  const EnergyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charging = ref.watch(chargingSessionsProvider);
    final fuel = ref.watch(fuelSessionsProvider);
    final vehicles = ref.watch(activeVehiclesProvider);
    final trips = ref.watch(tripsProvider).valueOrNull ?? const <Trip>[];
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
                      : 'Recharge · ${(x.energyWh! / 1000).toStringAsFixed(1)} kWh',
                  x.amountPaidCents ?? x.estimatedAmountCents ?? 0,
                  Icons.bolt_rounded,
                ),
              ),
              ...fuels.map(
                (x) => _EnergyEntry(
                  x.sessionDate,
                  x.vehicleId,
                  'Plein · ${(x.quantityMl / 1000).toStringAsFixed(1)} L',
                  x.totalPaidCents,
                  Icons.local_gas_station_rounded,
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
                              '${car?.name ?? 'Véhicule'} · ${entry.date.day.toString().padLeft(2, '0')}/${entry.date.month.toString().padLeft(2, '0')}/${entry.date.year}',
                            ),
                            trailing: Text(
                              '${(entry.cents / 100).toStringAsFixed(2)} €',
                            ),
                          ),
                        );
                      }),
                    const SizedBox(height: 20),
                    Text(
                      'Trajets récents',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    if (trips.isEmpty)
                      const Card(
                        child: ListTile(
                          leading: Icon(Icons.route_outlined),
                          title: Text('Aucun trajet enregistré'),
                          subtitle: Text(
                            'Ajoutez un déplacement pour calculer distance et indemnités.',
                          ),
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
                              '${trip.tripDate.day}/${trip.tripDate.month}/${trip.tripDate.year} · ${(trip.distanceMeters / 1000).toStringAsFixed(1)} km',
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
    this.icon,
  );
  final DateTime date;
  final String vehicleId, title;
  final int cents;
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
  final _mileage = TextEditingController();
  String _vehicle = '';
  bool _electric = true;
  bool _saving = false;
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
    _mileage.dispose();
    super.dispose();
  }

  double _number(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.')) ?? 0;
  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final now = DateTime.now();
    final qty = _number(_quantity.text);
    final paid = (_number(_amount.text) * 100).round();
    final id = 'energy-${now.microsecondsSinceEpoch}';
    if (_electric) {
      await widget.ref
          .read(chargingRepositoryProvider)
          .insert(
            ChargingSessionsCompanion.insert(
              id: id,
              vehicleId: _vehicle,
              sessionDate: now,
              energyWh: Value((qty * 1000).round()),
              amountPaidCents: Value(paid),
            ),
          );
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
              mileageMeters: (_number(_mileage.text) * 1000).round(),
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
                labelText: _electric ? 'Énergie (kWh)' : 'Quantité (litres)',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) => _number(v ?? '') > 0
                  ? null
                  : 'Saisissez une quantité positive',
            ),
            if (!_electric) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _mileage,
                decoration: const InputDecoration(
                  labelText: 'Kilométrage (km)',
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
              validator: (v) =>
                  _number(v ?? '') >= 0 ? null : 'Montant invalide',
            ),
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
