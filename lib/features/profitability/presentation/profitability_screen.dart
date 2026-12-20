import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';

import '../../loyalty/presentation/loyalty_providers.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';

class ProfitabilityScreen extends ConsumerWidget {
  const ProfitabilityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);
    final charges = ref.watch(chargingSessionsProvider);
    final fuels = ref.watch(fuelSessionsProvider);
    final loyalty = ref.watch(loyaltyTransactionsProvider);
    final expenses = ref.watch(vehicleExpensesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Fidélité & rentabilité')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ProfitabilitySection(
            trips: trips,
            charges: charges,
            fuels: fuels,
            loyalty: loyalty,
            expenses: expenses,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _showExpenseDialog(context, ref),
            icon: const Icon(Icons.receipt_long_outlined),
            label: const Text('Ajouter une dépense véhicule'),
          ),
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: () => _showLoyaltyDialog(context, ref),
            icon: const Icon(Icons.card_giftcard_outlined),
            label: const Text('Ajouter une transaction fidélité'),
          ),
        ],
      ),
    );
  }

  Future<void> _showExpenseDialog(BuildContext context, WidgetRef ref) async {
    final cars = ref.read(activeVehiclesProvider).valueOrNull ?? const [];
    if (cars.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ajoutez un véhicule avant une dépense.')),
      );
      return;
    }
    final amountController = TextEditingController();
    final descriptionController = TextEditingController();
    final mileageController = TextEditingController();
    var vehicleId = cars.first.id;
    var expenseType = 'lease';
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Dépense véhicule'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: vehicleId,
                decoration: const InputDecoration(labelText: 'Véhicule'),
                items: cars
                    .map(
                      (car) => DropdownMenuItem(
                        value: car.id,
                        child: Text(car.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setDialogState(() => vehicleId = value);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: expenseType,
                decoration: const InputDecoration(labelText: 'Type de dépense'),
                items: const [
                  DropdownMenuItem(
                    value: 'lease',
                    child: Text('Mensualité de leasing'),
                  ),
                  DropdownMenuItem(
                    value: 'mileage_penalty',
                    child: Text('Pénalité kilométrique'),
                  ),
                  DropdownMenuItem(
                    value: 'other',
                    child: Text('Autre dépense'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setDialogState(() => expenseType = value);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amountController,
                decoration: InputDecoration(
                  labelText: expenseType == 'lease'
                      ? 'Mensualité payée (€)'
                      : 'Montant payé (€)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              if (expenseType == 'mileage_penalty') ...[
                const SizedBox(height: 10),
                TextField(
                  controller: mileageController,
                  decoration: const InputDecoration(
                    labelText: 'Kilométrage au déclenchement (facultatif)',
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: expenseType == 'lease'
                      ? 'Contrat / période'
                      : 'Description',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () async {
                final amountCents =
                    ((double.tryParse(
                                  amountController.text.replaceAll(',', '.'),
                                ) ??
                                0) *
                            100)
                        .round();
                if (amountCents <= 0) return;
                await ref
                    .read(loyaltyRepositoryProvider)
                    .insertExpense(
                      VehicleExpensesCompanion.insert(
                        id: 'expense-${DateTime.now().microsecondsSinceEpoch}',
                        vehicleId: vehicleId,
                        expenseType: expenseType,
                        amountCents: amountCents,
                        expenseDate: DateTime.now(),
                        mileageMeters: mileageController.text.trim().isEmpty
                            ? const Value.absent()
                            : Value(
                                ((double.tryParse(
                                              mileageController.text.trim(),
                                            ) ??
                                            0) *
                                        1000)
                                    .round(),
                              ),
                        description: Value(descriptionController.text.trim()),
                      ),
                    );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
    amountController.dispose();
    descriptionController.dispose();
    mileageController.dispose();
  }

  Future<void> _showLoyaltyDialog(BuildContext context, WidgetRef ref) async {
    final amountController = TextEditingController();
    String operation = 'gain';
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Transaction fidélité'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'gain', label: Text('Gain')),
                  ButtonSegment(value: 'used', label: Text('Utilisation')),
                  ButtonSegment(value: 'expired', label: Text('Expiration')),
                ],
                selected: {operation},
                onSelectionChanged: (values) =>
                    setState(() => operation = values.first),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountController,
                decoration: const InputDecoration(labelText: 'Montant (€)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () async {
                final amountMicroUnits =
                    ((double.tryParse(
                                  amountController.text.replaceAll(',', '.'),
                                ) ??
                                0) *
                            1000000)
                        .round();
                if (amountMicroUnits <= 0) return;

                final programs = await ref
                    .read(loyaltyRepositoryProvider)
                    .watchPrograms()
                    .first;
                String programId;
                if (programs.isEmpty) {
                  programId =
                      'program-${DateTime.now().microsecondsSinceEpoch}';
                  await ref
                      .read(loyaltyRepositoryProvider)
                      .insertProgram(
                        LoyaltyProgramsCompanion.insert(
                          id: programId,
                          name: 'Programme manuel',
                          effectiveFrom: DateTime.now(),
                        ),
                      );
                } else {
                  programId = programs.first.id;
                }

                await ref
                    .read(loyaltyRepositoryProvider)
                    .insertTransaction(
                      LoyaltyTransactionsCompanion.insert(
                        id: 'loyalty-${DateTime.now().microsecondsSinceEpoch}',
                        programId: programId,
                        transactionType: operation,
                        amountMicroUnits: amountMicroUnits,
                        transactionDate: DateTime.now(),
                      ),
                    );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfitabilitySection extends StatelessWidget {
  const _ProfitabilitySection({
    required this.trips,
    required this.charges,
    required this.fuels,
    required this.loyalty,
    required this.expenses,
  });

  final AsyncValue<List<dynamic>> trips;
  final AsyncValue<List<dynamic>> charges;
  final AsyncValue<List<dynamic>> fuels;
  final AsyncValue<List<dynamic>> loyalty;
  final AsyncValue<List<dynamic>> expenses;

  @override
  Widget build(BuildContext context) {
    if (trips.isLoading ||
        charges.isLoading ||
        fuels.isLoading ||
        loyalty.isLoading ||
        expenses.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final tripItems = trips.valueOrNull ?? const <dynamic>[];
    final chargeItems = charges.valueOrNull ?? const <dynamic>[];
    final fuelItems = fuels.valueOrNull ?? const <dynamic>[];
    final loyaltyItems = loyalty.valueOrNull ?? const <dynamic>[];
    final expenseItems = expenses.valueOrNull ?? const <dynamic>[];

    final reimbursedIkCents = tripItems.fold<int>(
      0,
      (sum, trip) => sum + (trip.reimbursedAmountCents as int),
    );
    final paidEnergyCents =
        chargeItems.fold<int>(
          0,
          (sum, charge) => sum + ((charge.amountPaidCents as int?) ?? 0),
        ) +
        fuelItems.fold<int>(
          0,
          (sum, fuel) => sum + (fuel.totalPaidCents as int),
        );
    final loyaltyEarnedCents = loyaltyItems.fold<int>(0, (sum, item) {
      return item.transactionType == 'gain'
          ? sum + ((item.amountMicroUnits as int) ~/ 10000)
          : sum;
    });
    final loyaltyUsedCents = loyaltyItems.fold<int>(0, (sum, item) {
      return item.transactionType == 'used'
          ? sum + ((item.amountMicroUnits as int) ~/ 10000)
          : sum;
    });
    final directCostsCents =
        paidEnergyCents +
        expenseItems.fold<int>(
          0,
          (sum, expense) => sum + (expense.amountCents as int),
        );

    final cashFlowCents = reimbursedIkCents - paidEnergyCents;
    final netEconomicCents =
        reimbursedIkCents -
        paidEnergyCents +
        loyaltyEarnedCents -
        loyaltyUsedCents;
    final completeEconomicCents = reimbursedIkCents - directCostsCents;

    return Column(
      children: [
        _Metric(
          title: 'Trésorerie',
          valueCents: cashFlowCents,
          color: const Color(0xFF36D399),
        ),
        const SizedBox(height: 10),
        _Metric(
          title: 'Économique nette',
          valueCents: netEconomicCents,
          color: const Color(0xFF55C8E8),
        ),
        const SizedBox(height: 10),
        _Metric(
          title: 'Économique complète',
          valueCents: completeEconomicCents,
          color: const Color(0xFFFBBF24),
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.title,
    required this.valueCents,
    required this.color,
  });

  final String title;
  final int valueCents;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final sign = valueCents < 0 ? '-' : '+';
    return Card(
      child: ListTile(
        leading: Container(width: 8, height: 44, color: color),
        title: Text(title),
        trailing: Text(
          '$sign ${(valueCents.abs() / 100).toStringAsFixed(2)} €',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
