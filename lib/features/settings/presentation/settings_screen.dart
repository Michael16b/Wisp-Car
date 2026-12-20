import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/theme_provider.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../vehicles/presentation/vehicles_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool experimentalVehicles = false;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      _loadSettings();
    }
  }

  Future<void> _loadSettings() async {
    final repository = SettingsRepository(ref.read(appDatabaseProvider));
    final values = await Future.wait([
      repository.getJson('experimental_manual_vehicles'),
      repository.getJson('theme_mode'),
    ]);
    if (!mounted) return;
    try {
      final manual = values[0] == null
          ? false
          : (jsonDecode(values[0]!) as Map<String, dynamic>)['enabled'] == true;
      final theme = values[1] == null
          ? ThemeMode.dark
          : ThemeMode.values.firstWhere(
              (mode) =>
                  mode.name ==
                  (jsonDecode(values[1]!) as Map<String, dynamic>)['mode'],
              orElse: () => ThemeMode.dark,
            );
      setState(() => experimentalVehicles = manual);
      ref.read(themeModeProvider.notifier).state = theme;
    } catch (_) {
      // Invalid settings are ignored; defaults remain usable.
    }
  }

  Future<void> _setTheme(String value) async {
    final mode = switch (value) {
      'Clair' => ThemeMode.light,
      'Sombre' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    ref.read(themeModeProvider.notifier).state = mode;
    await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).setJson('theme_mode', jsonEncode({'mode': mode.name}));
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(themeModeProvider);
    final selectedTheme = switch (theme) {
      ThemeMode.light => 'Clair',
      ThemeMode.dark => 'Sombre',
      ThemeMode.system => 'Système',
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _SettingsSection(
            title: 'Personnalisation',
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Thème',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'Système', label: Text('Système')),
                        ButtonSegment(value: 'Clair', label: Text('Clair')),
                        ButtonSegment(value: 'Sombre', label: Text('Sombre')),
                      ],
                      selected: {selectedTheme},
                      onSelectionChanged: (values) => _setTheme(values.first),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Votre voiture',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(
                          value: false,
                          icon: Icon(Icons.image_outlined),
                          label: Text('2D'),
                        ),
                        ButtonSegment(
                          value: true,
                          icon: Icon(Icons.view_in_ar_outlined),
                          label: Text('Animée'),
                        ),
                      ],
                      selected: {ref.watch(vehicleVisual3dProvider)},
                      onSelectionChanged: (values) async {
                        final enabled = values.first;
                        ref.read(vehicleVisual3dProvider.notifier).state =
                            enabled;
                        await SettingsRepository(
                          ref.read(appDatabaseProvider),
                        ).setJson(
                          'vehicle_visual_3d',
                          jsonEncode({'enabled': enabled}),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _SettingsSection(
            title: 'Véhicules & modèles',
            children: [
              _ActionTile(
                icon: Icons.directions_car_outlined,
                title: 'Mes véhicules',
                subtitle: 'Ajouter, modifier ou archiver un véhicule',
                onTap: () => context.push('/vehicles'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.view_in_ar_outlined,
                title: 'Compte Sketchfab',
                subtitle: 'Connecter un compte pour les modèles 3D',
                onTap: () => context.push('/settings/sketchfab'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _SettingsSection(
            title: 'Données & calculs',
            children: [
              ListTile(
                leading: const Icon(Icons.euro_outlined),
                title: const Text('Devise et unités'),
                subtitle: const Text('Euro · kilomètres · litres · kWh'),
                trailing: const Icon(Icons.info_outline_rounded),
                onTap: () => showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Unités de suivi'),
                    content: const Text(
                      'Wisp Car utilise actuellement l’euro, le kilomètre, le litre et le kilowattheure. Les montants et distances sont enregistrés avec ces unités dans vos rapports.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('Compris'),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.route_outlined,
                title: 'Barème kilométrique',
                subtitle: 'Configurer le taux lors de la saisie d’un trajet',
                onTap: () => context.push('/settings/mileage'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.card_membership_outlined,
                title: 'Cartes de fidélité',
                subtitle: 'Enseignes, points, euros et cagnottes',
                onTap: () => context.push('/loyalty/cards'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.savings_outlined,
                title: 'Rentabilité & dépenses',
                subtitle: 'Bilan, dépenses et remboursements',
                onTap: () => context.push('/profitability'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.backup_outlined,
                title: 'Sauvegarde',
                subtitle: 'Exporter, importer ou restaurer vos données',
                onTap: () => context.push('/backup'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _SettingsSection(
            title: 'Fonctions expérimentales',
            children: [
              SwitchListTile(
                value: experimentalVehicles,
                title: const Text('Créer un véhicule manuellement'),
                subtitle: const Text(
                  'Débloque la saisie technique sans catalogue',
                ),
                onChanged: (value) async {
                  setState(() => experimentalVehicles = value);
                  await SettingsRepository(
                    ref.read(appDatabaseProvider),
                  ).setJson(
                    'experimental_manual_vehicles',
                    jsonEncode({'enabled': value}),
                  );
                },
              ),
              if (experimentalVehicles) ...[
                const Divider(height: 1),
                _ActionTile(
                  icon: Icons.science_outlined,
                  title: 'Configurer un véhicule',
                  subtitle: 'Saisie manuelle des caractéristiques',
                  onTap: () => context.push('/vehicles/new?mode=manual'),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          _SettingsSection(
            title: 'Confidentialité',
            children: const [
              ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Données stockées sur cet appareil'),
                subtitle: Text(
                  'Wisp Car ne synchronise pas vos données personnelles.',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8),
        child: Text(
          title.toUpperCase(),
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
      Card(child: Column(children: children)),
    ],
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}
