import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';

class MileageSettingsScreen extends ConsumerStatefulWidget {
  const MileageSettingsScreen({super.key});
  @override
  ConsumerState<MileageSettingsScreen> createState() =>
      _MileageSettingsScreenState();
}

class _MileageSettingsScreenState extends ConsumerState<MileageSettingsScreen> {
  final _previousKm = TextEditingController();
  final _companyRate = TextEditingController(text: '0,60');
  String _scale = 'fiscal';
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final json = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('mileage_preferences');
    if (!mounted) return;
    if (json != null) {
      try {
        final values = jsonDecode(json) as Map<String, dynamic>;
        _scale = (values['scale'] as String?) ?? 'fiscal';
        _previousKm.text = '${values['previousAnnualKm'] ?? 0}';
        _companyRate.text = '${values['companyRateEuroPerKm'] ?? .6}'
            .replaceAll('.', ',');
      } catch (_) {}
    }
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _previousKm.dispose();
    _companyRate.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await SettingsRepository(ref.read(appDatabaseProvider)).setJson(
      'mileage_preferences',
      jsonEncode({
        'scale': _scale,
        'previousAnnualKm': int.tryParse(_previousKm.text.trim()) ?? 0,
        'companyRateEuroPerKm':
            double.tryParse(_companyRate.text.replaceAll(',', '.')) ?? .6,
        'source': 'fiscal-2026',
      }),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Barème kilométrique enregistré')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Barème kilométrique')),
    body: _loading
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: .14),
                      Theme.of(context).colorScheme.surface,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.account_balance_outlined, size: 28),
                    const SizedBox(height: 12),
                    Text(
                      'Vos indemnités, calculées juste',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Le cumul annuel détermine le palier appliqué à chaque trajet.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Mode de calcul',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'fiscal',
                    icon: Icon(Icons.verified_outlined),
                    label: Text('Barème fiscal'),
                  ),
                  ButtonSegment(
                    value: 'company',
                    icon: Icon(Icons.business_outlined),
                    label: Text('Entreprise'),
                  ),
                ],
                selected: {_scale},
                onSelectionChanged: (value) =>
                    setState(() => _scale = value.first),
              ),
              if (_scale == 'company') ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _companyRate,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Taux convenu avec l’entreprise (€/km)',
                  ),
                ),
              ],
              const SizedBox(height: 18),
              TextFormField(
                controller: _previousKm,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText:
                      'Cumul professionnel déjà parcouru cette année (km)',
                  helperText:
                      'Saisissez les kilomètres réalisés avant de commencer avec Wisp Car.',
                  prefixIcon: Icon(Icons.history_rounded),
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline_rounded),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _scale == 'fiscal'
                              ? 'Barème officiel 2026 : taux selon la puissance fiscale et le cumul annuel. Le calcul du véhicule électrique applique la majoration de 20 %.'
                              : 'Votre taux entreprise s’applique à chaque trajet. Le cumul annuel reste suivi pour faciliter vos justificatifs.',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check_rounded),
                label: const Text('Enregistrer le barème'),
              ),
            ],
          ),
  );
}
