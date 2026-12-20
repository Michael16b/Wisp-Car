import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:go_router/go_router.dart';

import '../../../app/theme/theme_provider.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../features/vehicles/presentation/vehicles_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String themeMode = 'Système';
  bool compactValues = false;
  bool showEstimatedValues = true;
  bool notifications = true;
  bool experimentalVehicles = false;

  @override
  void initState() {
    super.initState();
    _loadExperimental();
  }

  Future<void> _loadExperimental() async {
    final json = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('experimental_manual_vehicles');
    if (!mounted || json == null) return;
    try {
      setState(
        () => experimentalVehicles =
            (jsonDecode(json) as Map<String, dynamic>)['enabled'] == true,
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SettingsSection(
            title: 'Apparence',
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Thème'),
                    const SizedBox(height: 10),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'Système', label: Text('Système')),
                        ButtonSegment(value: 'Clair', label: Text('Clair')),
                        ButtonSegment(value: 'Sombre', label: Text('Sombre')),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (values) {
                        final mode = values.first;
                        setState(() => themeMode = mode);
                        ref
                            .read(themeModeProvider.notifier)
                            .state = mode == 'Sombre'
                            ? ThemeMode.dark
                            : mode == 'Clair'
                            ? ThemeMode.light
                            : ThemeMode.system;
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text('Affichage de la voiture'),
                    const SizedBox(height: 8),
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
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: compactValues,
                      title: const Text('Valeurs compactes'),
                      subtitle: const Text('Affichage court des montants'),
                      onChanged: (value) =>
                          setState(() => compactValues = value),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SettingsSection(
            title: 'Calculs & affichage',
            children: [
              SwitchListTile(
                value: showEstimatedValues,
                title: const Text('Afficher les estimations'),
                subtitle: const Text(
                  'Distinguer le facturé, l’estimé et l’économie nette',
                ),
                onChanged: (value) =>
                    setState(() => showEstimatedValues = value),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(Icons.euro_outlined),
                title: Text('Devise'),
                subtitle: Text('EUR • €'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.straighten_outlined),
                title: Text('Unités'),
                subtitle: Text('Kilomètres • litres • kWh'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.calculate_outlined),
                title: Text('Arrondis financiers'),
                subtitle: Text('Centimes • demi-centime supérieur'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SettingsSection(
            title: 'Modèles 3D',
            children: [
              ListTile(
                leading: const Icon(Icons.view_in_ar_outlined),
                title: const Text('Compte Sketchfab'),
                subtitle: const Text(
                  'Connexion OAuth dans l’application pour accéder à votre compte.',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/settings/sketchfab'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SettingsSection(
            title: 'Expérimental',
            children: [
              SwitchListTile(
                value: experimentalVehicles,
                title: const Text('Configuration manuelle des véhicules'),
                subtitle: const Text(
                  'Autorise la création d’un véhicule sans sélection du catalogue.',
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
                ListTile(
                  leading: const Icon(Icons.science_outlined),
                  title: const Text('Créer un véhicule manuellement'),
                  subtitle: const Text(
                    'Saisie des caractéristiques techniques',
                  ),
                  onTap: () => context.push('/vehicles/new?mode=manual'),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          _SettingsSection(
            title: 'Données locales',
            children: [
              ListTile(
                leading: const Icon(Icons.directions_car_outlined),
                title: const Text('Véhicules'),
                subtitle: const Text('Ajouter, modifier ou archiver'),
                onTap: () => context.push('/vehicles'),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(Icons.rule_outlined),
                title: Text('Barèmes IK'),
                subtitle: Text('Fiscal, entreprise ou manuel'),
                trailing: Icon(Icons.chevron_right),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.savings_outlined),
                title: const Text('Fidélité & rentabilité'),
                subtitle: const Text('Cagnottes, dépenses et indicateurs'),
                onTap: () => context.push('/profitability'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: const Text('Sauvegarde'),
                subtitle: const Text('Export, import et restauration'),
                onTap: () => context.push('/backup'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SettingsSection(
            title: 'Notifications & confidentialité',
            children: [
              SwitchListTile(
                value: notifications,
                title: const Text('Rappels'),
                subtitle: const Text('Relevés, échéances et validations'),
                onChanged: (value) => setState(() => notifications = value),
              ),
              const ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Données personnelles'),
                subtitle: Text('Stockées uniquement sur cet appareil'),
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
  Widget build(BuildContext context) => Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        ...children,
      ],
    ),
  );
}
