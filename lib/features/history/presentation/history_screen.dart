import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../trips/presentation/trips_providers.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../loyalty/presentation/loyalty_providers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);
    final charges = ref.watch(chargingSessionsProvider);
    final fuels = ref.watch(fuelSessionsProvider);
    final loyalty = ref.watch(loyaltyTransactionsProvider);
    final expenses = ref.watch(vehicleExpensesProvider);

    if (trips.isLoading ||
        charges.isLoading ||
        fuels.isLoading ||
        loyalty.isLoading ||
        expenses.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final entries = <_HistoryEntry>[];

    for (final trip in trips.valueOrNull ?? const []) {
      entries.add(
        _HistoryEntry(
          date: trip.tripDate,
          type: 'Trajet',
          title: [
            trip.departure,
            trip.destination,
          ].where((value) => value != null && value!.isNotEmpty).join(' → '),
          amount:
              '${(trip.reimbursedAmountCents / 100).toStringAsFixed(2)} € remboursés',
          icon: Icons.route_outlined,
        ),
      );
    }
    for (final charge in charges.valueOrNull ?? const []) {
      entries.add(
        _HistoryEntry(
          date: charge.sessionDate,
          type: 'Recharge',
          title:
              '${(charge.energyWh != null ? charge.energyWh! / 1000 : 0).toStringAsFixed(1)} kWh',
          amount:
              '${((charge.amountPaidCents ?? charge.estimatedAmountCents ?? 0) / 100).toStringAsFixed(2)} €',
          icon: Icons.bolt_outlined,
        ),
      );
    }
    for (final fuel in fuels.valueOrNull ?? const []) {
      entries.add(
        _HistoryEntry(
          date: fuel.sessionDate,
          type: 'Plein',
          title:
              '${(fuel.quantityMl / 1000).toStringAsFixed(1)} L ${fuel.fuelType}',
          amount: '${(fuel.totalPaidCents / 100).toStringAsFixed(2)} €',
          icon: Icons.local_gas_station_outlined,
        ),
      );
    }
    for (final transaction in loyalty.valueOrNull ?? const []) {
      entries.add(
        _HistoryEntry(
          date: transaction.transactionDate,
          type: 'Fidélité',
          title: transaction.transactionType,
          amount:
              '${(transaction.amountMicroUnits / 10000).toStringAsFixed(2)} €',
          icon: Icons.card_giftcard_outlined,
        ),
      );
    }
    for (final expense in expenses.valueOrNull ?? const []) {
      entries.add(
        _HistoryEntry(
          date: expense.expenseDate,
          type: 'Dépense',
          title: expense.description ?? expense.expenseType,
          amount: '${(expense.amountCents / 100).toStringAsFixed(2)} €',
          icon: Icons.receipt_long_outlined,
        ),
      );
    }

    entries.sort((left, right) => right.date.compareTo(left.date));

    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: entries.isEmpty
          ? const Center(child: Text('Aucune opération enregistrée'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  leading: Icon(entry.icon),
                  title: Text(entry.title.isEmpty ? entry.type : entry.title),
                  subtitle: Text(
                    '${entry.type} • ${entry.date.day.toString().padLeft(2, '0')}/${entry.date.month.toString().padLeft(2, '0')}/${entry.date.year}',
                  ),
                  trailing: Text(
                    entry.amount,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (sheetContext) => Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.type,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(entry.title),
                          const SizedBox(height: 8),
                          Text(entry.amount),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _HistoryEntry {
  const _HistoryEntry({
    required this.date,
    required this.type,
    required this.title,
    required this.amount,
    required this.icon,
  });

  final DateTime date;
  final String type;
  final String title;
  final String amount;
  final IconData icon;
}
