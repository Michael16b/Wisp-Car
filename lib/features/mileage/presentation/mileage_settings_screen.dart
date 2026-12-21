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
  final List<_MileageTierDraft> _tiers = [
    _MileageTierDraft(limit: '5000', rate: '0,60'),
    _MileageTierDraft(limit: '20000', rate: '0,45'),
    _MileageTierDraft(limit: '', rate: '0,30'),
  ];
  String _scale = 'fiscal';
  bool _professionalUse = false;
  bool _resetEachFiscalYear = true;
  bool _electricUplift = true;
  bool _deductLeaseFromNet = true;
  int _leaseDeductionPercent = 100;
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
        _professionalUse = values['professionalUse'] as bool? ?? false;
        _previousKm.text = '${values['previousAnnualKm'] ?? 0}';
        _companyRate.text = '${values['companyRateEuroPerKm'] ?? .6}'
            .replaceAll('.', ',');
        final savedTiers = values['customTiers'] as List?;
        if (savedTiers != null && savedTiers.isNotEmpty) {
          for (final tier in _tiers) {
            tier.dispose();
          }
          _tiers
            ..clear()
            ..addAll(
              savedTiers.whereType<Map>().map(
                (tier) => _MileageTierDraft(
                  limit: '${tier['upperKm'] ?? ''}',
                  rate: '${tier['rateEuroPerKm'] ?? 0.6}'.replaceAll('.', ','),
                ),
              ),
            );
        }
        _resetEachFiscalYear = values['resetEachFiscalYear'] as bool? ?? true;
        _electricUplift = values['electricUplift'] as bool? ?? true;
        _deductLeaseFromNet = values['deductLeaseFromNet'] as bool? ?? true;
        _leaseDeductionPercent =
            (values['leaseDeductionPercent'] as num?)?.toInt() ?? 100;
        final savedYear = (values['previousAnnualKmYear'] as num?)?.toInt();
        if (_resetEachFiscalYear &&
            savedYear != null &&
            savedYear != DateTime.now().year) {
          _previousKm.text = '0';
        }
      } catch (_) {}
    }
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _previousKm.dispose();
    _companyRate.dispose();
    for (final tier in _tiers) {
      tier.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await SettingsRepository(ref.read(appDatabaseProvider)).setJson(
      'mileage_preferences',
      jsonEncode({
        'scale': _scale,
        'professionalUse': _professionalUse,
        'previousAnnualKm': int.tryParse(_previousKm.text.trim()) ?? 0,
        'previousAnnualKmYear': DateTime.now().year,
        'resetEachFiscalYear': _resetEachFiscalYear,
        'electricUplift': _electricUplift,
        'deductLeaseFromNet': _deductLeaseFromNet,
        'leaseDeductionPercent': _leaseDeductionPercent,
        'companyRateEuroPerKm':
            double.tryParse(_companyRate.text.replaceAll(',', '.')) ?? .6,
        'customTiers': _tiers
            .map(
              (tier) => {
                'upperKm': int.tryParse(tier.limit.text.trim()),
                'rateEuroPerKm':
                    double.tryParse(tier.rate.text.replaceAll(',', '.')) ?? 0,
              },
            )
            .toList(),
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
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Usage professionnel'),
                subtitle: const Text(
                  'Utilisez-vous votre voiture pour vos trajets professionnels ?',
                ),
                value: _professionalUse,
                onChanged: (value) => setState(() => _professionalUse = value),
              ),
              if (_professionalUse) ...[
                const SizedBox(height: 14),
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
                    ButtonSegment(
                      value: 'custom',
                      icon: Icon(Icons.tune_rounded),
                      label: Text('Personnalisé'),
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
                if (_scale == 'custom') ...[
                  const SizedBox(height: 12),
                  Text(
                    'Tranches progressives',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Text(
                    'Chaque taux s’applique uniquement aux kilomètres de sa tranche. Laissez la dernière limite vide pour la rendre sans plafond.',
                  ),
                  const SizedBox(height: 8),
                  ..._tiers.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: entry.value.limit,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: entry.key == _tiers.length - 1
                                    ? 'Jusqu’à km · vide = sans limite'
                                    : 'Limite de tranche (km)',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 120,
                            child: TextFormField(
                              controller: entry.value.rate,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                labelText: '€/km',
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Supprimer la tranche',
                            onPressed: _tiers.length <= 1
                                ? null
                                : () => setState(() {
                                    _tiers.removeAt(entry.key).dispose();
                                  }),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        setState(() => _tiers.add(_MileageTierDraft())),
                    icon: const Icon(Icons.add),
                    label: const Text('Ajouter une tranche'),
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
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Réinitialiser le cumul chaque année'),
                  subtitle: const Text(
                    'Le cumul du nouveau millésime repart de zéro, puis ajoute les kilomètres saisis et enregistrés cette année.',
                  ),
                  value: _resetEachFiscalYear,
                  onChanged: (value) =>
                      setState(() => _resetEachFiscalYear = value),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Majoration électrique de 20 %'),
                  subtitle: const Text(
                    'À désactiver si elle ne s’applique pas à votre indemnisation.',
                  ),
                  value: _electricUplift,
                  onChanged: (value) => setState(() => _electricUplift = value),
                ),
                const Divider(height: 24),
                SwitchListTile.adaptive(
                  key: const ValueKey('deduct-lease-from-net'),
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Déduire le loyer des IK nettes'),
                  subtitle: const Text(
                    'Cette option s’applique aux véhicules marqués en usage professionnel. Les loyers des véhicules personnels restent des dépenses sans réduire les IK.',
                  ),
                  value: _deductLeaseFromNet,
                  onChanged: (value) =>
                      setState(() => _deductLeaseFromNet = value),
                ),
                if (_deductLeaseFromNet) ...[
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Part du loyer prise en compte'),
                    subtitle: Text(
                      '$_leaseDeductionPercent % du loyer mensuel',
                    ),
                  ),
                  Slider(
                    key: const ValueKey('lease-deduction-percent'),
                    value: _leaseDeductionPercent.toDouble(),
                    min: 0,
                    max: 100,
                    divisions: 20,
                    label: '$_leaseDeductionPercent %',
                    onChanged: (value) =>
                        setState(() => _leaseDeductionPercent = value.round()),
                  ),
                  const Text(
                    'La part restante du loyer reste visible dans les dépenses, mais ne réduit pas le net des indemnités.',
                  ),
                ],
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
                                : _scale == 'company'
                                ? 'Votre taux entreprise s’applique à chaque trajet. Le cumul annuel reste suivi pour faciliter vos justificatifs.'
                                : 'Vos tranches s’appliquent progressivement au cumul annuel de kilomètres professionnels.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_scale == 'fiscal') ...[
                  const SizedBox(height: 10),
                  Card(
                    child: ExpansionTile(
                      key: const ValueKey('fiscal-2026-details'),
                      leading: const Icon(Icons.table_chart_outlined),
                      title: const Text('Détail du barème fiscal 2026'),
                      subtitle: const Text(
                        'Formule appliquée au cumul annuel selon les CV du véhicule',
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        const Text(
                          'La tranche dépend du total de kilomètres professionnels de l’année. La distance d’un trajet est multipliée par le taux correspondant ; entre 5 001 et 20 000 km, un montant fixe s’ajoute.',
                        ),
                        const SizedBox(height: 12),
                        const _FiscalRateTable(),
                        const SizedBox(height: 10),
                        const Text(
                          'Pour un véhicule électrique, activez la majoration de 20 % ci-dessus si elle s’applique à votre situation.',
                        ),
                      ],
                    ),
                  ),
                ],
              ],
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

class _MileageTierDraft {
  _MileageTierDraft({String limit = '', String rate = '0,60'})
    : limit = TextEditingController(text: limit),
      rate = TextEditingController(text: rate);
  final TextEditingController limit;
  final TextEditingController rate;
  void dispose() {
    limit.dispose();
    rate.dispose();
  }
}

class _FiscalRateTable extends StatelessWidget {
  const _FiscalRateTable();

  static const _rates = [
    ('3 CV et moins', '0,529', '0,316 + 1 065 €', '0,370'),
    ('4 CV', '0,606', '0,340 + 1 330 €', '0,407'),
    ('5 CV', '0,636', '0,357 + 1 395 €', '0,427'),
    ('6 CV', '0,665', '0,374 + 1 457 €', '0,447'),
    ('7 CV et plus', '0,697', '0,394 + 1 515 €', '0,470'),
  ];

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      columnSpacing: 18,
      columns: const [
        DataColumn(label: Text('Puissance')),
        DataColumn(label: Text('≤ 5 000 km')),
        DataColumn(label: Text('5 001–20 000 km')),
        DataColumn(label: Text('> 20 000 km')),
      ],
      rows: _rates
          .map(
            (row) => DataRow(
              cells: [
                DataCell(Text(row.$1)),
                DataCell(Text('d × ${row.$2}')),
                DataCell(
                  Text(
                    '(d × ${row.$3.split(' + ').first}) + ${row.$3.split(' + ').last}',
                  ),
                ),
                DataCell(Text('d × ${row.$4}')),
              ],
            ),
          )
          .toList(),
    ),
  );
}
