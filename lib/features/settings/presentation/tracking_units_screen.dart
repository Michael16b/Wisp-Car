import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../../../core/preferences/tracking_units.dart';

class TrackingUnitsScreen extends ConsumerStatefulWidget {
  const TrackingUnitsScreen({super.key});
  @override
  ConsumerState<TrackingUnitsScreen> createState() =>
      _TrackingUnitsScreenState();
}

class _TrackingUnitsScreenState extends ConsumerState<TrackingUnitsScreen> {
  String _distance = 'km', _energy = 'kWh', _volume = 'L';
  bool _loaded = false;
  @override
  Widget build(BuildContext context) {
    final loaded = ref.watch(trackingUnitsProvider);
    if (!_loaded && loaded.hasValue) {
      _distance = loaded.value!.distance;
      _energy = loaded.value!.energy;
      _volume = loaded.value!.volume;
      _loaded = true;
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Unités de suivi')),
      body: loaded.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Choisissez les unités utilisées dans les saisies et les rapports.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 18),
                _unitPicker(
                  'Distances',
                  Icons.route_rounded,
                  _distance,
                  const {'km': 'Kilomètres (km)', 'mi': 'Miles (mi)'},
                  (value) => _distance = value,
                ),
                const SizedBox(height: 12),
                _unitPicker('Énergie', Icons.bolt_rounded, _energy, const {
                  'kWh': 'Kilowattheures (kWh)',
                  'Wh': 'Wattheures (Wh)',
                }, (value) => _energy = value),
                const SizedBox(height: 12),
                _unitPicker(
                  'Carburant',
                  Icons.local_gas_station_rounded,
                  _volume,
                  const {'L': 'Litres (L)', 'gal': 'Gallons US (gal)'},
                  (value) => _volume = value,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () async {
                    await SettingsRepository(
                      ref.read(appDatabaseProvider),
                    ).setJson(
                      'tracking_units',
                      jsonEncode({
                        'distance': _distance,
                        'energy': _energy,
                        'volume': _volume,
                      }),
                    );
                    ref.invalidate(trackingUnitsProvider);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Unités enregistrées')),
                      );
                    }
                  },
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Enregistrer les unités'),
                ),
              ],
            ),
    );
  }

  Widget _unitPicker(
    String title,
    IconData icon,
    String value,
    Map<String, String> options,
    void Function(String) update,
  ) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        decoration: InputDecoration(labelText: title, prefixIcon: Icon(icon)),
        items: options.entries
            .map(
              (entry) =>
                  DropdownMenuItem(value: entry.key, child: Text(entry.value)),
            )
            .toList(),
        onChanged: (next) {
          if (next != null) setState(() => update(next));
        },
      ),
    ),
  );
}
