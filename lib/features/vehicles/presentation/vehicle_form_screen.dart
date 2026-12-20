import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:convert';
import '../data/vehicle_catalog.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import 'vehicles_providers.dart';

class VehicleFormScreen extends ConsumerStatefulWidget {
  const VehicleFormScreen({
    super.key,
    this.vehicle,
    this.experimentalManual = false,
  });

  final Vehicle? vehicle;
  final bool experimentalManual;

  @override
  ConsumerState<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends ConsumerState<VehicleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _brand;
  late final TextEditingController _model;
  late final TextEditingController _year;
  late final TextEditingController _registration;
  late final TextEditingController _fiscalPower;
  late final TextEditingController _mileage;
  late final TextEditingController _batteryUsable;
  late final TextEditingController _batteryDegradation;
  late final TextEditingController _batteryCapacity;
  late final TextEditingController _wltpRange;
  late final TextEditingController _consumption;
  late final TextEditingController _tankCapacity;
  late String _energyType;
  bool _show3d = true;
  int _setupStep = 0;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final vehicle = widget.vehicle;
    _name = TextEditingController(text: vehicle?.name);
    _brand = TextEditingController(text: vehicle?.brand);
    _model = TextEditingController(text: vehicle?.model);
    _year = TextEditingController(text: vehicle?.year?.toString());
    _registration = TextEditingController(text: vehicle?.registration);
    _fiscalPower = TextEditingController(
      text: vehicle?.fiscalPower?.toString(),
    );
    _mileage = TextEditingController(
      text: vehicle == null
          ? ''
          : (vehicle.currentMileageMeters / 1000).toStringAsFixed(1),
    );
    _batteryUsable = TextEditingController(
      text: vehicle?.batteryUsableWh == null
          ? ''
          : (vehicle!.batteryUsableWh! / 1000).toStringAsFixed(1),
    );
    _batteryDegradation = TextEditingController(
      text: vehicle?.batteryDegradationPermille == null
          ? ''
          : (vehicle!.batteryDegradationPermille! / 10).toStringAsFixed(1),
    );
    _batteryCapacity = TextEditingController(
      text: vehicle?.batteryCapacityWh == null
          ? ''
          : (vehicle!.batteryCapacityWh! / 1000).toStringAsFixed(1),
    );
    _wltpRange = TextEditingController(
      text: vehicle?.wltpRangeMeters == null
          ? ''
          : (vehicle!.wltpRangeMeters! / 1000).toStringAsFixed(0),
    );
    _consumption = TextEditingController(
      text: vehicle?.referenceConsumptionWhPerKm == null
          ? ''
          : (vehicle!.referenceConsumptionWhPerKm! / 10).toStringAsFixed(1),
    );
    _tankCapacity = TextEditingController(
      text: vehicle?.tankCapacityMl == null
          ? ''
          : (vehicle!.tankCapacityMl! / 1000).toStringAsFixed(0),
    );
    _energyType = vehicle?.energyType ?? 'electric';
  }

  @override
  void dispose() {
    for (final controller in [
      _name,
      _brand,
      _model,
      _year,
      _registration,
      _fiscalPower,
      _mileage,
      _batteryUsable,
      _batteryDegradation,
      _batteryCapacity,
      _wltpRange,
      _consumption,
      _tankCapacity,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  int? _parseInt(String value) =>
      value.trim().isEmpty ? null : int.tryParse(value.trim());

  int? _parseWh(String value) {
    final parsed = double.tryParse(value.trim().replaceComma());
    return parsed == null ? null : (parsed * 1000).round();
  }

  int? _parseConsumption(String value) {
    final parsed = double.tryParse(value.trim().replaceComma());
    return parsed == null ? null : (parsed * 10).round();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);
    ref.read(vehicleVisual3dProvider.notifier).state = _show3d;
    await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).setJson('vehicle_visual_3d', jsonEncode({'enabled': _show3d}));
    final repository = ref.read(vehicleRepositoryProvider);
    final mileageKm = double.tryParse(_mileage.text.trim().replaceComma()) ?? 0;
    final vehicle = widget.vehicle;

    final companion = VehiclesCompanion(
      name: Value(_displayName),
      brand: Value(_brand.text.trim()),
      model: Value(_model.text.trim()),
      year: Value(_parseInt(_year.text)),
      registration: Value(
        _registration.text.trim().isEmpty ? null : _registration.text.trim(),
      ),
      energyType: Value(_energyType),
      fiscalPower: Value(_parseInt(_fiscalPower.text)),
      currentMileageMeters: Value((mileageKm * 1000).round()),
      batteryCapacityWh: Value(
        _energyType == 'electric' ? _parseWh(_batteryCapacity.text) : null,
      ),
      batteryUsableWh: Value(
        _energyType == 'electric' ? _parseWh(_batteryUsable.text) : null,
      ),
      batteryDegradationPermille: Value(
        _energyType == 'electric'
            ? _batteryDegradation.text.trim().isEmpty
                  ? null
                  : ((double.tryParse(
                                  _batteryDegradation.text
                                      .trim()
                                      .replaceComma(),
                                ) ??
                                0) *
                            10)
                        .round()
            : null,
      ),
      wltpRangeMeters: Value(
        _energyType == 'electric'
            ? (_parseInt(_wltpRange.text) ?? 0) * 1000
            : null,
      ),
      referenceConsumptionWhPerKm: Value(
        _energyType == 'electric' ? _parseConsumption(_consumption.text) : null,
      ),
      tankCapacityMl: Value(
        _energyType == 'electric'
            ? null
            : (_parseInt(_tankCapacity.text) ?? 0) * 1000,
      ),
      fuelType: Value(_energyType == 'thermal' ? 'unspecified' : null),
      updatedAt: Value(DateTime.now()),
    );

    if (vehicle == null) {
      await repository.insert(
        VehiclesCompanion.insert(
          id: 'vehicle-${DateTime.now().microsecondsSinceEpoch}',
          name: _displayName,
          brand: Value(_brand.text.trim()),
          model: Value(_model.text.trim()),
          year: Value(_parseInt(_year.text)),
          registration: Value(
            _registration.text.trim().isEmpty
                ? null
                : _registration.text.trim(),
          ),
          energyType: _energyType,
          fiscalPower: Value(_parseInt(_fiscalPower.text)),
          currentMileageMeters: Value((mileageKm * 1000).round()),
          batteryCapacityWh: Value(
            _energyType == 'electric' ? _parseWh(_batteryCapacity.text) : null,
          ),
          batteryUsableWh: Value(
            _energyType == 'electric' ? _parseWh(_batteryUsable.text) : null,
          ),
          wltpRangeMeters: Value(
            _energyType == 'electric'
                ? (_parseInt(_wltpRange.text) ?? 0) * 1000
                : null,
          ),
          referenceConsumptionWhPerKm: Value(
            _energyType == 'electric'
                ? _parseConsumption(_consumption.text)
                : null,
          ),
          tankCapacityMl: Value(
            _energyType == 'electric'
                ? null
                : (_parseInt(_tankCapacity.text) ?? 0) * 1000,
          ),
          fuelType: Value(_energyType == 'thermal' ? 'unspecified' : null),
        ),
      );
    } else {
      await repository.updateById(vehicle.id, companion);
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.vehicle != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier le véhicule' : 'Nouveau véhicule'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!isEditing) ...[
              _VehicleFormHero(manual: widget.experimentalManual),
              const SizedBox(height: 16),
            ],
            if (isEditing) ...[
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Nom du véhicule'),
              ),
              const SizedBox(height: 12),
            ] else ...[
              Card(
                child: ListTile(
                  leading: const Icon(Icons.auto_awesome),
                  title: Text(
                    widget.experimentalManual
                        ? 'Configuration expérimentale'
                        : 'Configuration guidée',
                  ),
                  subtitle: Text(
                    widget.experimentalManual
                        ? 'Saisie manuelle des caractéristiques'
                        : 'Choisissez un modèle dans le catalogue, les détails seront préremplis si disponibles.',
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (!isEditing) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Étape ${_setupStep + 1} sur 3',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: (_setupStep + 1) / 3),
                      const SizedBox(height: 8),
                      Text(
                        [
                          'Choisir le modèle',
                          'Vérifier les données',
                          'Choisir l’affichage',
                        ][_setupStep],
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (isEditing || _setupStep == 0) ...[
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'electric',
                    label: Text('Électrique'),
                    icon: Icon(Icons.bolt),
                  ),
                  ButtonSegment(
                    value: 'thermal',
                    label: Text('Thermique'),
                    icon: Icon(Icons.local_gas_station),
                  ),
                  ButtonSegment(
                    value: 'hybrid',
                    label: Text('Hybride'),
                    icon: Icon(Icons.energy_savings_leaf),
                  ),
                ],
                selected: {_energyType},
                onSelectionChanged: (values) =>
                    setState(() => _energyType = values.first),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _brand,
                readOnly: !widget.experimentalManual && !isEditing,
                decoration: const InputDecoration(labelText: 'Marque'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _chooseCatalogModel,
                icon: const Icon(Icons.travel_explore),
                label: const Text('Rechercher un modèle dans le catalogue'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _model,
                readOnly: !widget.experimentalManual && !isEditing,
                decoration: const InputDecoration(labelText: 'Modèle'),
              ),
            ],
            if (isEditing || _setupStep == 1) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _year,
                decoration: const InputDecoration(labelText: 'Année'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _registration,
                decoration: const InputDecoration(
                  labelText: 'Immatriculation (facultatif)',
                  helperText:
                      'La recherche par plaque requiert un fournisseur SIV habilité. La plaque sera conservée pour votre suivi.',
                ),
                textCapitalization: TextCapitalization.characters,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _mileage,
                decoration: const InputDecoration(
                  labelText: 'Kilométrage actuel (km)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: 4),
              Card(
                child: ExpansionTile(
                  leading: const Icon(Icons.tune_rounded),
                  title: const Text('Détails techniques'),
                  subtitle: const Text('Facultatif · modifiables plus tard'),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    TextFormField(
                      controller: _fiscalPower,
                      decoration: const InputDecoration(
                        labelText: 'Puissance fiscale',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    if (_energyType == 'electric') ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _batteryCapacity,
                        decoration: const InputDecoration(
                          labelText: 'Capacité batterie nominale (kWh)',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _batteryUsable,
                        decoration: const InputDecoration(
                          labelText: 'Capacité utile (kWh)',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _wltpRange,
                        decoration: const InputDecoration(
                          labelText: 'Autonomie WLTP (km)',
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ] else ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _tankCapacity,
                        decoration: const InputDecoration(
                          labelText: 'Capacité du réservoir (litres)',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _consumption,
                      decoration: InputDecoration(
                        labelText: _energyType == 'electric'
                            ? 'Consommation moyenne (kWh/100 km)'
                            : 'Consommation moyenne (l/100 km)',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _batteryDegradation,
                      decoration: const InputDecoration(
                        labelText: 'Dégradation batterie actuelle (%)',
                        helperText:
                            'Ex. 8 signifie environ 8 % de capacité perdue.',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;
                        final parsed = double.tryParse(
                          value.trim().replaceComma(),
                        );
                        return parsed == null || parsed < 0 || parsed > 100
                            ? 'Saisissez une valeur entre 0 et 100 %'
                            : null;
                      },
                    ),
                  ],
                ),
              ),
            ],
            if (!isEditing && _setupStep == 2) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Affichage de la voiture',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Vous pourrez modifier ce choix dans les réglages.',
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
                        selected: {_show3d},
                        onSelectionChanged: (values) =>
                            setState(() => _show3d = values.first),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            _show3d
                                ? Icons.directions_car_filled_rounded
                                : Icons.directions_car_outlined,
                            size: 44,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              '${_brand.text} ${_model.text}'.trim().isEmpty
                                  ? 'Aperçu de votre voiture'
                                  : '${_brand.text} ${_model.text}'.trim(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving
                  ? null
                  : (!isEditing && _setupStep < 2 ? _nextSetupStep : _save),
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check),
              label: Text(
                isEditing
                    ? 'Enregistrer'
                    : _setupStep == 2
                    ? 'Créer le véhicule'
                    : 'Continuer',
              ),
            ),
            if (!isEditing && _setupStep > 0)
              TextButton.icon(
                onPressed: () => setState(() => _setupStep--),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Étape précédente'),
              ),
          ],
        ),
      ),
    );
  }

  void _nextSetupStep() {
    if (_setupStep == 0 &&
        !widget.experimentalManual &&
        _model.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Choisissez d’abord un modèle dans le catalogue.'),
        ),
      );
      return;
    }
    setState(() => _setupStep++);
  }

  Future<void> _chooseCatalogModel() async {
    final makeController = TextEditingController(text: _brand.text);
    List<VehicleModel> results = const [];
    var loading = false;
    final picked = await showDialog<VehicleModel>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('Catalogue de véhicules'),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: makeController,
                  decoration: const InputDecoration(
                    labelText: 'Marque (ex. Renault, Tesla)',
                  ),
                  onChanged: (_) => refresh(() {
                    results = [];
                  }),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: loading
                      ? null
                      : () async {
                          refresh(() => loading = true);
                          final found = await VehicleCatalog.search(
                            makeController.text,
                            energyType: _energyType,
                          );
                          if (dialogContext.mounted) {
                            refresh(() {
                              results = found;
                              loading = false;
                            });
                          }
                        },
                  icon: const Icon(Icons.search),
                  label: Text(loading ? 'Recherche…' : 'Charger les modèles'),
                ),
                const SizedBox(height: 8),
                if (results.isEmpty && !loading)
                  const Text(
                    'Catalogue EV européen pour les variantes, WLTP et batterie. Crédit données : EVDB, CC BY-SA 4.0. Autres motorisations : vPIC / NHTSA.',
                  ),
                if (results.isNotEmpty)
                  SizedBox(
                    height: 240,
                    child: ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (_, i) => ListTile(
                        dense: true,
                        leading: _BrandLogo(brand: results[i].make),
                        title: Text(
                          results[i].displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          [
                            results[i].make,
                            if (results[i].year != null) '${results[i].year}',
                            if (results[i].wltpRangeKm != null)
                              'WLTP ${results[i].wltpRangeKm} km',
                          ].join(' · '),
                        ),
                        onTap: () => Navigator.pop(dialogContext, results[i]),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Fermer'),
            ),
          ],
        ),
      ),
    );
    makeController.dispose();
    if (picked != null) {
      _brand.text = picked.make;
      _model.text = picked.displayName;
      if (picked.year != null) _year.text = '${picked.year}';
      if (picked.wltpRangeKm != null) _wltpRange.text = '${picked.wltpRangeKm}';
      if (picked.batteryUsableKwh != null) {
        _batteryUsable.text = picked.batteryUsableKwh!.toStringAsFixed(1);
        _batteryCapacity.text = picked.batteryUsableKwh!.toStringAsFixed(1);
      }
      if (picked.consumptionWhPerKm != null) {
        _consumption.text = (picked.consumptionWhPerKm! / 10).toStringAsFixed(
          1,
        );
      }
      if (picked.wltpRangeKm != null) _energyType = 'electric';
      setState(() {});
      if (_name.text.trim().isEmpty) {
        _name.text = '${picked.make} ${picked.model}';
      }
    }
  }

  String get _displayName {
    final custom = _name.text.trim();
    if (custom.isNotEmpty) return custom;
    final model = _model.text.trim();
    final brand = _brand.text.trim();
    return [brand, model].where((x) => x.isNotEmpty).join(' ').isEmpty
        ? 'Ma voiture'
        : [brand, model].where((x) => x.isNotEmpty).join(' ');
  }
}

class _VehicleFormHero extends StatelessWidget {
  const _VehicleFormHero({required this.manual});
  final bool manual;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Theme.of(context).colorScheme.primary.withValues(alpha: .14),
          Theme.of(context).colorScheme.surface,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: .22),
      ),
    ),
    child: Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(17),
          ),
          child: Icon(
            Icons.directions_car_filled_rounded,
            color: Theme.of(context).colorScheme.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                manual ? 'CONFIGURATION AVANCÉE' : 'ESPACE VÉHICULE',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Votre voiture, en quelques étapes',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                manual
                    ? 'Renseignez librement les caractéristiques utiles.'
                    : 'Le catalogue complète automatiquement les données disponibles.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.brand});
  final String brand;

  static const _domains = <String, String>{
    'audi': 'audi.com',
    'bmw': 'bmw.com',
    'citroen': 'citroen.com',
    'dacia': 'dacia.com',
    'fiat': 'fiat.com',
    'ford': 'ford.com',
    'hyundai': 'hyundai.com',
    'kia': 'kia.com',
    'mercedes-benz': 'mercedes-benz.com',
    'nissan': 'nissan.com',
    'peugeot': 'peugeot.com',
    'renault': 'renault.com',
    'tesla': 'tesla.com',
    'toyota': 'toyota.com',
    'volkswagen': 'volkswagen.com',
    'volvo': 'volvocars.com',
  };

  @override
  Widget build(BuildContext context) {
    final key = brand.toLowerCase().replaceAll('ë', 'e');
    final domain = _domains[key];
    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: domain == null
          ? Text(brand.isEmpty ? '?' : brand.characters.first.toUpperCase())
          : ClipOval(
              child: Image.network(
                'https://www.google.com/s2/favicons?domain_url=https%3A%2F%2F$domain&sz=128',
                width: 28,
                height: 28,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => Text(
                  brand.isEmpty ? '?' : brand.characters.first.toUpperCase(),
                ),
              ),
            ),
    );
  }
}

extension on String {
  String replaceComma() => replaceAll(',', '.');
}
