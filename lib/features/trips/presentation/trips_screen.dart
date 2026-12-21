import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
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
            tooltip: 'Ajouter un trajet',
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: trips.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text('Chargement impossible : $error')),
        data: (items) => items.isEmpty
            ? EmptyState(
                icon: Icons.route_outlined,
                title: 'Aucun trajet',
                message:
                    'Enregistrez votre premier déplacement pour suivre distance et indemnités.',
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) => _TripCard(trip: items[index]),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/trips/new'),
        icon: const Icon(Icons.add_road_rounded),
        label: const Text('Nouveau trajet'),
      ),
    );
  }
}

class _TripCard extends ConsumerWidget {
  const _TripCard({required this.trip});
  final Trip trip;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = _isFavorite(trip.notes);
    final route = [
      trip.departure,
      trip.destination,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' → ');
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.route_rounded)),
        title: Text(
          route.isEmpty ? 'Déplacement' : route,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${trip.tripDate.day}/${trip.tripDate.month}/${trip.tripDate.year} · ${(trip.distanceMeters / 1000).toStringAsFixed(1)} km · ${trip.tripType == 'professional' ? 'Professionnel' : 'Personnel'}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              key: ValueKey('trip-favorite-${trip.id}'),
              tooltip: isFavorite ? 'Retirer des favoris' : 'Mettre en favori',
              onPressed: () async {
                final old = _notesObject(trip.notes);
                final database = ref.read(appDatabaseProvider);
                await (database.update(
                  database.trips,
                )..where((row) => row.id.equals(trip.id))).write(
                  TripsCompanion(
                    notes: Value(jsonEncode({...old, 'favorite': !isFavorite})),
                  ),
                );
              },
              icon: Icon(
                isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                color: isFavorite ? Colors.amber : null,
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (action) async {
                if (action == 'edit') {
                  context.push('/trips/${trip.id}/edit', extra: trip);
                }
                if (action == 'delete') {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Supprimer ce trajet ?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Annuler'),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Supprimer'),
                        ),
                      ],
                    ),
                  );
                  if (ok == true) {
                    await ref.read(tripRepositoryProvider).deleteById(trip.id);
                  }
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit_outlined),
                      SizedBox(width: 12),
                      Text('Modifier'),
                    ],
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline_rounded),
                      SizedBox(width: 12),
                      Text('Supprimer'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Map<String, dynamic> _notesObject(String? value) {
  if (value == null || value.isEmpty) return const {};
  try {
    final decoded = jsonDecode(value);
    if (decoded is Map<String, dynamic>) return decoded;
  } catch (_) {}
  return {'text': value};
}

bool _isFavorite(String? value) => _notesObject(value)['favorite'] == true;
