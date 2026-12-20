import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../domain/backup_service.dart';

class BackupScreen extends ConsumerWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backup = BackupService(ref.watch(appDatabaseProvider));

    return Scaffold(
      appBar: AppBar(title: const Text('Sauvegarde')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            onPressed: () async {
              final file = await backup.saveJsonBackup();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Sauvegarde créée: ${file.path}')),
                );
              }
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Créer une sauvegarde JSON'),
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () => _confirmImport(context, backup),
            icon: const Icon(Icons.restore_outlined),
            label: const Text('Restaurer depuis JSON'),
          ),
          const SizedBox(height: 24),
          Text('Exports CSV', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async =>
                _exportCsv(context, 'Trajets', () => backup.exportTripsCsv()),
            icon: const Icon(Icons.route_outlined),
            label: const Text('Déplacements'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async => _exportCsv(
              context,
              'Dépenses',
              () => backup.exportExpensesCsv(),
            ),
            icon: const Icon(Icons.receipt_long_outlined),
            label: const Text('Dépenses'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async => _exportCsv(
              context,
              'Fidélité',
              () => backup.exportLoyaltyCsv(),
            ),
            icon: const Icon(Icons.card_giftcard_outlined),
            label: const Text('Fidélité'),
          ),
        ],
      ),
    );
  }

  Future<void> _exportCsv(
    BuildContext context,
    String name,
    Future<dynamic> Function() action,
  ) async {
    final file = await action();
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$name exporté: ${file.path}')));
    }
  }

  Future<void> _confirmImport(
    BuildContext context,
    BackupService backup,
  ) async {
    final controller = TextEditingController();
    final pasted = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Contenu de sauvegarde JSON'),
        content: SizedBox(
          width: 420,
          child: TextField(
            controller: controller,
            minLines: 8,
            maxLines: 12,
            decoration: const InputDecoration(
              hintText: '{"format":"wisp-car-backup",...}',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: const Text('Vérifier'),
          ),
        ],
      ),
    );
    if (pasted == null || pasted.trim().isEmpty) return;

    try {
      backup.validateBackup(pasted);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
      return;
    }

    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remplacer les données locales ?'),
        content: const Text(
          'La restauration supprimera les données actuelles après vérification du fichier.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Restaurer'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await backup.restoreBackup(pasted);
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Sauvegarde restaurée')));
    }
  }
}
