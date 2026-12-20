import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);
    final charges = ref.watch(chargingSessionsProvider);
    final fuels = ref.watch(fuelSessionsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: trips.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Chargement impossible : $e')),
        data: (tripItems) => charges.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Chargement impossible : $e')),
          data: (chargeItems) => fuels.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Chargement impossible : $e')),
            data: (fuelItems) {
              final now = DateTime.now();
              final start = DateTime(now.year, now.month);
              final monthTrips = tripItems
                  .where((x) => !x.tripDate.isBefore(start))
                  .toList();
              final monthCharges = chargeItems
                  .where((x) => !x.sessionDate.isBefore(start))
                  .toList();
              final monthFuels = fuelItems
                  .where((x) => !x.sessionDate.isBefore(start))
                  .toList();
              final km =
                  monthTrips.fold<int>(0, (s, x) => s + x.distanceMeters) /
                  1000;
              final euros =
                  [
                    ...monthCharges.map(
                      (x) => x.amountPaidCents ?? x.estimatedAmountCents ?? 0,
                    ),
                    ...monthFuels.map((x) => x.totalPaidCents),
                  ].fold<int>(0, (a, b) => a + b) /
                  100;
              final kwh =
                  monthCharges.fold<int>(0, (s, x) => s + (x.energyWh ?? 0)) /
                  1000;
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'Ce mois-ci',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${monthTrips.length} trajets · ${monthCharges.length + monthFuels.length} opérations énergie',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  _MetricCard(
                    icon: Icons.route_rounded,
                    title: 'Distance parcourue',
                    value: '${km.toStringAsFixed(1)} km',
                    detail: '${monthTrips.length} trajets enregistrés',
                  ),
                  _MetricCard(
                    icon: Icons.euro_rounded,
                    title: 'Énergie payée',
                    value: '${euros.toStringAsFixed(2)} €',
                    detail:
                        '${monthCharges.length} recharges · ${monthFuels.length} pleins',
                  ),
                  _MetricCard(
                    icon: Icons.bolt_rounded,
                    title: 'Électricité chargée',
                    value: '${kwh.toStringAsFixed(1)} kWh',
                    detail: 'D’après les recharges saisies',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Activité récente',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  if (tripItems.isEmpty &&
                      chargeItems.isEmpty &&
                      fuelItems.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Les indicateurs apparaîtront ici après vos premiers trajets, recharges ou pleins.',
                        ),
                      ),
                    )
                  else
                    ...tripItems
                        .take(5)
                        .map(
                          (trip) => Card(
                            child: ListTile(
                              leading: const Icon(Icons.route),
                              title: Text(
                                [trip.departure, trip.destination]
                                        .whereType<String>()
                                        .where((s) => s.isNotEmpty)
                                        .join(' → ')
                                        .isEmpty
                                    ? 'Trajet'
                                    : [trip.departure, trip.destination]
                                          .whereType<String>()
                                          .where((s) => s.isNotEmpty)
                                          .join(' → '),
                              ),
                              subtitle: Text(
                                '${trip.tripDate.day}/${trip.tripDate.month}/${trip.tripDate.year}',
                              ),
                              trailing: Text(
                                '${(trip.distanceMeters / 1000).toStringAsFixed(1)} km',
                              ),
                            ),
                          ),
                        ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.detail,
  });
  final IconData icon;
  final String title, value, detail;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          CircleAvatar(child: Icon(icon)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                Text(value, style: Theme.of(context).textTheme.headlineSmall),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
