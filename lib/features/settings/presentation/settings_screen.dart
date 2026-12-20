import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.palette_outlined),
            title: Text('Thème'),
            subtitle: Text('Mode système, clair ou sombre'),
          ),
          ListTile(
            leading: Icon(Icons.directions_car_outlined),
            title: Text('Véhicules'),
            subtitle: Text('Gestion des véhicules'),
          ),
          ListTile(
            leading: Icon(Icons.calculate_outlined),
            title: Text('Barèmes IK'),
            subtitle: Text('Fiscal, entreprise ou manuel'),
          ),
          ListTile(
            leading: Icon(Icons.backup_outlined),
            title: Text('Sauvegarde'),
            subtitle: Text('Export, import et restauration'),
          ),
        ],
      ),
    );
  }
}
