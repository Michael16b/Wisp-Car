import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/widgets/empty_state.dart';
import 'trips_providers.dart';

class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trajets'),
        actions: [
          IconButton(
            onPressed: () => context.push('/trips/new'),
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter un trajet',
          ),
        ],
      ),
      body: trips.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Impossible de charger les trajets: $error')),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyState(
              icon: Icons.route_outlined,
              title: 'Aucun trajet enregistré',
              message:
                  'Votre historique professionnel et personnel apparaîtra ici.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) => _TripTile(trip: items[index]),
          );
        },
      ),
    );
  }
}

class _TripTile extends ConsumerWidget {
  const _TripTile({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final departure = trip.departure?.trim();
    final destination = trip.destination?.trim();
    final route = [
      if (departure != null && departure.isNotEmpty) departure,
      if (destination != null && destination.isNotEmpty) destination,
    ].join(' → ');

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        leading: const Icon(Icons.route_outlined),
        title: Text(route.isEmpty ? 'Trajet sans itinéraire' : route),
        subtitle: Text(
          '${(trip.distanceMeters / 1000).toStringAsFixed(1)} km • ${(trip.mileageAmountCents / 100).toStringAsFixed(2)} € IK',
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'edit') {
              context.push('/trips/${trip.id}/edit', extra: trip);
            } else {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Supprimer ce trajet ?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Annuler'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Supprimer'),
                    ),
                  ],
                ),
              );
              if (confirmed == true) {
                await ref.read(tripRepositoryProvider).deleteById(trip.id);
              }
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Modifier')),
            PopupMenuItem(value: 'delete', child: Text('Supprimer')),
          ],
        ),
      ),
    );
  }
}
