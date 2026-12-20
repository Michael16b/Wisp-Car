import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/widgets/empty_state.dart';
import 'vehicles_providers.dart';

class VehiclesScreen extends ConsumerWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(allVehiclesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Véhicules'),
        actions: [
          IconButton(
            tooltip: 'Ajouter un véhicule',
            onPressed: () => context.push('/vehicles/new'),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: vehicles.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Impossible de charger les véhicules: $error')),
        data: (items) {
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.directions_car_outlined,
              title: 'Aucun véhicule configuré',
              message:
                  'Ajoutez votre véhicule électrique, thermique ou hybride.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) =>
                _VehicleTile(vehicle: items[index]),
          );
        },
      ),
    );
  }
}

class _VehicleTile extends ConsumerWidget {
  const _VehicleTile({required this.vehicle});

  final Vehicle vehicle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isElectric = vehicle.energyType == 'electric';

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isElectric ? Icons.ev_station : Icons.local_gas_station,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(vehicle.name),
        subtitle: Text(
          [
            if (vehicle.brand.isNotEmpty) vehicle.brand,
            if (vehicle.model.isNotEmpty) vehicle.model,
            if (vehicle.archived) 'Archivé',
          ].join(' • '),
        ),
        trailing: PopupMenuButton<String>(
          tooltip: 'Actions',
          onSelected: (value) async {
            final repository = ref.read(vehicleRepositoryProvider);
            if (value == 'edit') {
              context.push('/vehicles/${vehicle.id}/edit', extra: vehicle);
            } else if (value == 'archive') {
              await repository.setArchived(vehicle.id, true);
            } else if (value == 'restore') {
              await repository.setArchived(vehicle.id, false);
            } else if (value == 'delete') {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Supprimer ce véhicule ?'),
                  content: const Text(
                    'Cette action supprimera aussi les données liées au véhicule.',
                  ),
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
                await repository.deleteById(vehicle.id);
              }
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('Modifier')),
            PopupMenuItem(
              value: vehicle.archived ? 'restore' : 'archive',
              child: Text(vehicle.archived ? 'Restaurer' : 'Archiver'),
            ),
            const PopupMenuItem(value: 'delete', child: Text('Supprimer')),
          ],
        ),
      ),
    );
  }
}
