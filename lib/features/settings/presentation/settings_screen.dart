import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: Icon(Icons.palette_outlined),
            title: Text('Thème'),
            subtitle: Text('Mode système, clair ou sombre'),
          ),
          ListTile(
            leading: const Icon(Icons.directions_car_outlined),
            title: const Text('Véhicules'),
            subtitle: const Text('Gestion des véhicules'),
            onTap: () => context.push('/vehicles'),
          ),
          ListTile(
            leading: const Icon(Icons.savings_outlined),
            title: const Text('Fidélité & rentabilité'),
            subtitle: const Text('Cagnottes, dépenses et indicateurs'),
            onTap: () => context.push('/profitability'),
          ),
          ListTile(
            leading: Icon(Icons.calculate_outlined),
            title: Text('Barèmes IK'),
            subtitle: Text('Fiscal, entreprise ou manuel'),
          ),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: const Text('Sauvegarde'),
            subtitle: const Text('Export, import et restauration'),
            onTap: () => context.push('/backup'),
          ),
        ],
      ),
    );
  }
}
