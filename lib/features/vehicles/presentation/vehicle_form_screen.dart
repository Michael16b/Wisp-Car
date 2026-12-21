import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../data/vehicle_catalog.dart';
import 'vehicles_providers.dart';

class VehicleFormScreen extends ConsumerStatefulWidget {
  const VehicleFormScreen({
    super.key,
    this.vehicle,
    this.experimentalManual = false,
    this.onboarding = false,
  });

  final Vehicle? vehicle;
  final bool experimentalManual;
  final bool onboarding;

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
  late final TextEditingController _cityConsumption;
  late final TextEditingController _roadConsumption;
  late final TextEditingController _expressConsumption;
  late final TextEditingController _highwayConsumption;
  late final TextEditingController _tankCapacity;
  late final TextEditingController _brandSearch;
  late final TextEditingController _previousKm;
  late final TextEditingController _companyRate;
  final List<_VehicleMileageTierDraft> _mileageTiers = [
    _VehicleMileageTierDraft(limit: '5000', rate: '0,60'),
    _VehicleMileageTierDraft(limit: '20000', rate: '0,35'),
    _VehicleMileageTierDraft(limit: '', rate: '0,25'),
  ];
  late final TextEditingController _leaseRent;
  late final TextEditingController _leaseLimitKm;
  late final TextEditingController _leasePenaltyRate;
  late String _energyType;
  late bool _hasLease;
  DateTime? _leaseContractEndDate;
  String _mileageScale = 'fiscal';
  bool _professionalUse = false;
  bool _resetMileageEachYear = true;
  bool _electricUplift = true;
  List<String> _brands = const [];
  List<VehicleModel> _brandModels = const [];
  List<VehicleModel> _directSearchModels = const [];
  Timer? _catalogSearchTimer;
  bool _loadingBrands = false;
  bool _loadingModels = false;
  bool _loadingDirectSearch = false;
  bool _show3d = true;
  int _setupStep = 0;
  bool _saving = false;
  bool _degradationManuallyEdited = false;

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
    _cityConsumption = TextEditingController();
    _roadConsumption = TextEditingController();
    _expressConsumption = TextEditingController();
    _highwayConsumption = TextEditingController();
    _tankCapacity = TextEditingController(
      text: vehicle?.tankCapacityMl == null
          ? ''
          : (vehicle!.tankCapacityMl! / 1000).toStringAsFixed(0),
    );
    _brandSearch = TextEditingController();
    _previousKm = TextEditingController();
    _companyRate = TextEditingController(text: '0,60');
    _leaseRent = TextEditingController(
      text: vehicle == null || vehicle.leaseMonthlyPaymentCents == 0
          ? ''
          : (vehicle.leaseMonthlyPaymentCents / 100).toStringAsFixed(2),
    );
    _leaseLimitKm = TextEditingController(
      text: vehicle?.leaseMileageLimitMeters == null
          ? ''
          : (vehicle!.leaseMileageLimitMeters! / 1000).toStringAsFixed(0),
    );
    _leasePenaltyRate = TextEditingController(
      text: vehicle?.leasePenaltyCentsPerKm == null
          ? ''
          : (vehicle!.leasePenaltyCentsPerKm! / 1000).toStringAsFixed(3),
    );
    _hasLease = vehicle?.hasLease ?? false;
    _leaseContractEndDate = vehicle?.leaseContractEndDate;
    _energyType = vehicle?.energyType ?? 'electric';
    final knownFiscalPower = _knownFiscalPower(_brand.text, _model.text);
    if (_fiscalPower.text.trim().isEmpty && knownFiscalPower != null) {
      _fiscalPower.text = '$knownFiscalPower';
    }
    if (vehicle?.batteryDegradationPermille == null &&
        _energyType == 'electric' &&
        _mileage.text.isNotEmpty) {
      _batteryDegradation.text = _estimatedDegradation().toStringAsFixed(1);
    }
    if (vehicle == null) {
      _loadOnboardingMileagePreferences();
    }
    if (vehicle == null && !widget.experimentalManual) _loadBrands();
  }

  Future<void> _loadOnboardingMileagePreferences() async {
    final stored = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('mileage_preferences');
    if (!mounted || stored == null) return;
    try {
      final preferences = jsonDecode(stored) as Map<String, dynamic>;
      setState(() {
        _professionalUse = preferences['professionalUse'] == true;
        final scale = preferences['scale'] as String?;
        if (scale == 'company' || scale == 'fiscal' || scale == 'custom') {
          _mileageScale = scale!;
        }
        _previousKm.text =
            (preferences['previousAnnualKm'] as num?)?.round().toString() ?? '';
        final rate = (preferences['companyRateEuroPerKm'] as num?)?.toDouble();
        if (rate != null) _companyRate.text = rate.toStringAsFixed(2);
        final savedTiers = preferences['customTiers'];
        if (savedTiers is List && savedTiers.isNotEmpty) {
          for (final tier in _mileageTiers) {
            tier.dispose();
          }
          _mileageTiers
            ..clear()
            ..addAll(
              savedTiers.whereType<Map>().map(
                (tier) => _VehicleMileageTierDraft(
                  limit: '${tier['upperKm'] ?? ''}',
                  rate: '${tier['rateEuroPerKm'] ?? 0.6}'.replaceAll('.', ','),
                ),
              ),
            );
        }
        _resetMileageEachYear =
            preferences['resetEachFiscalYear'] as bool? ?? true;
        _electricUplift = preferences['electricUplift'] as bool? ?? true;
      });
    } catch (_) {}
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
      _cityConsumption,
      _roadConsumption,
      _expressConsumption,
      _highwayConsumption,
      _tankCapacity,
      _brandSearch,
      _previousKm,
      _companyRate,
      _leaseRent,
      _leaseLimitKm,
      _leasePenaltyRate,
      ..._mileageTiers.expand((tier) => [tier.limit, tier.rate]),
    ]) {
      controller.dispose();
    }
    _catalogSearchTimer?.cancel();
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

  Future<void> _pickLeaseEndDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate:
          _leaseContractEndDate ?? DateTime(today.year + 1, today.month),
      firstDate: DateTime(today.year - 20),
      lastDate: DateTime(today.year + 30),
      helpText: 'Fin du contrat',
    );
    if (picked != null) setState(() => _leaseContractEndDate = picked);
  }

  Future<void> _loadBrands() async {
    setState(() => _loadingBrands = true);
    final brands = await VehicleCatalog.makes(energyType: _energyType);
    if (!mounted) return;
    setState(() {
      _brands = brands;
      _loadingBrands = false;
      _brandModels = const [];
    });
  }

  Future<void> _selectBrand(String brand) async {
    setState(() {
      _brand.text = brand;
      _brandModels = const [];
      _loadingModels = true;
    });
    final models = await VehicleCatalog.search(brand, energyType: _energyType);
    if (!mounted) return;
    setState(() {
      _brandModels = models;
      _loadingModels = false;
    });
  }

  List<String> get _filteredBrands {
    final query = VehicleCatalog.normalize(_brandSearch.text);
    if (query.isEmpty) return _brands;
    final matches = _brands
        .where((brand) => VehicleCatalog.normalize(brand).contains(query))
        .toList();
    matches.sort((a, b) {
      final aStarts = VehicleCatalog.normalize(a).startsWith(query) ? 0 : 1;
      final bStarts = VehicleCatalog.normalize(b).startsWith(query) ? 0 : 1;
      return aStarts != bStarts ? aStarts.compareTo(bStarts) : a.compareTo(b);
    });
    return matches;
  }

  void _searchCatalog(String query) {
    _catalogSearchTimer?.cancel();
    setState(() {
      _directSearchModels = const [];
      _loadingDirectSearch = query.trim().length >= 2;
    });
    if (query.trim().length < 2) return;
    final requested = query.trim();
    _catalogSearchTimer = Timer(const Duration(milliseconds: 320), () async {
      final matches = await VehicleCatalog.search(requested);
      if (!mounted || _brandSearch.text.trim() != requested) return;
      setState(() {
        _directSearchModels = matches;
        _loadingDirectSearch = false;
      });
    });
  }

  void _selectModel(VehicleModel picked) {
    _brand.text = picked.make;
    _model.text = picked.displayName;
    _energyType = picked.energyType;
    _directSearchModels = const [];
    _brandSearch.clear();
    if (picked.year != null) _year.text = '${picked.year}';
    final normalizedModel = VehicleCatalog.normalize(
      '${picked.make} ${picked.displayName}',
    );
    if (normalizedModel.contains('citroen') &&
        normalizedModel.contains('e c3')) {
      _fiscalPower.text = '4';
    }
    if (picked.fiscalPower != null) {
      _fiscalPower.text = '${picked.fiscalPower}';
    }
    if (picked.batteryCapacityKwh != null) {
      _batteryCapacity.text = picked.batteryCapacityKwh!.toStringAsFixed(1);
    }
    if (picked.wltpRangeKm != null) _wltpRange.text = '${picked.wltpRangeKm}';
    if (picked.batteryUsableKwh != null) {
      _batteryUsable.text = picked.batteryUsableKwh!.toStringAsFixed(1);
    }
    if (picked.consumptionWhPerKm != null) {
      _consumption.text = (picked.consumptionWhPerKm! / 10).toStringAsFixed(1);
    }
    setState(() => _setupStep = 1);
  }

  void _backToBrands() {
    setState(() {
      _brand.clear();
      _model.clear();
      _brandModels = const [];
    });
  }

  double _estimatedDegradation() {
    final year = _parseInt(_year.text) ?? DateTime.now().year;
    final kilometres = double.tryParse(_mileage.text.replaceComma()) ?? 0;
    final ageYears = (DateTime.now().year - year).clamp(0, 30);
    // A conservative fleet-average placeholder; the user's measured SOH can replace it.
    return (ageYears * 1.5 + kilometres / 10000).clamp(0, 30).toDouble();
  }

  int? _knownFiscalPower(String brand, String model) {
    final normalized = VehicleCatalog.normalize('$brand $model');
    if (normalized.contains('citroen') && normalized.contains('e c3')) return 4;
    return null;
  }

  Widget _modelTile(VehicleModel model) {
    final chosen =
        _brand.text == model.make && _model.text == model.displayName;
    final image = ref.watch(
      vehicleImageProvider('${model.make} ${model.displayName}'),
    );
    return Card(
      margin: const EdgeInsets.only(top: 7),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: SizedBox(
            width: 72,
            height: 48,
            child: image.valueOrNull == null
                ? ColoredBox(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: Center(child: _BrandLogo(brand: model.make)),
                  )
                : Image.network(
                    image.valueOrNull!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) =>
                        Center(child: _BrandLogo(brand: model.make)),
                  ),
          ),
        ),
        title: Text(
          '${model.make} ${model.displayName}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          [
            if (model.year != null) '${model.year}',
            if (model.wltpRangeKm != null) 'WLTP ${model.wltpRangeKm} km',
            if (model.batteryUsableKwh != null)
              'Batterie utile ${model.batteryUsableKwh!.toStringAsFixed(1)} kWh',
          ].join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: chosen
            ? Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
              )
            : null,
        onTap: () => _selectModel(model),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);
    ref.read(vehicleVisual3dProvider.notifier).state = _show3d;
    await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).setJson('vehicle_visual_3d', jsonEncode({'enabled': _show3d}));
    if (widget.onboarding) {
      await SettingsRepository(ref.read(appDatabaseProvider)).setJson(
        'mileage_preferences',
        jsonEncode({
          'scale': _mileageScale,
          'professionalUse': _professionalUse,
          'previousAnnualKm': int.tryParse(_previousKm.text.trim()) ?? 0,
          'previousAnnualKmYear': DateTime.now().year,
          'resetEachFiscalYear': _resetMileageEachYear,
          'electricUplift': _electricUplift,
          'companyRateEuroPerKm':
              double.tryParse(_companyRate.text.replaceComma()) ?? .6,
          'customTiers': _mileageTiers
              .map(
                (tier) => {
                  'upperKm': int.tryParse(tier.limit.text.trim()),
                  'rateEuroPerKm':
                      double.tryParse(tier.rate.text.replaceComma()) ?? 0,
                },
              )
              .toList(),
          'source': 'fiscal-2026',
        }),
      );
    }
    final repository = ref.read(vehicleRepositoryProvider);
    final mileageKm = double.tryParse(_mileage.text.trim().replaceComma()) ?? 0;
    final vehicle = widget.vehicle;
    final savedVehicleId =
        vehicle?.id ?? 'vehicle-${DateTime.now().microsecondsSinceEpoch}';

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
      hasLease: Value(_hasLease),
      leaseMonthlyPaymentCents: Value(
        _hasLease
            ? ((double.tryParse(_leaseRent.text.replaceComma()) ?? 0) * 100)
                  .round()
            : 0,
      ),
      leaseContractEndDate: Value(_hasLease ? _leaseContractEndDate : null),
      leaseMileageLimitMeters: Value(
        _hasLease ? (_parseInt(_leaseLimitKm.text) ?? 0) * 1000 : null,
      ),
      leasePenaltyCentsPerKm: Value(
        _hasLease && _leasePenaltyRate.text.trim().isNotEmpty
            ? ((double.tryParse(_leasePenaltyRate.text.replaceComma()) ?? 0) *
                      1000)
                  .round()
            : null,
      ),
      updatedAt: Value(DateTime.now()),
    );

    if (vehicle == null) {
      await repository.insert(
        VehiclesCompanion.insert(
          id: savedVehicleId,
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
          professionalUse: Value(_professionalUse),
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
          hasLease: Value(_hasLease),
          leaseMonthlyPaymentCents: Value(
            _hasLease
                ? ((double.tryParse(_leaseRent.text.replaceComma()) ?? 0) * 100)
                      .round()
                : 0,
          ),
          leaseContractEndDate: Value(_hasLease ? _leaseContractEndDate : null),
          leaseMileageLimitMeters: Value(
            _hasLease ? (_parseInt(_leaseLimitKm.text) ?? 0) * 1000 : null,
          ),
          leasePenaltyCentsPerKm: Value(
            _hasLease && _leasePenaltyRate.text.trim().isNotEmpty
                ? ((double.tryParse(_leasePenaltyRate.text.replaceComma()) ??
                              0) *
                          1000)
                      .round()
                : null,
          ),
        ),
      );
    } else {
      await repository.updateById(vehicle.id, companion);
    }

    if (_energyType == 'electric') {
      final average = double.tryParse(_consumption.text.replaceComma()) ?? 0;
      final profiles = <String, double>{
        'city':
            double.tryParse(_cityConsumption.text.replaceComma()) ?? average,
        'road':
            double.tryParse(_roadConsumption.text.replaceComma()) ?? average,
        'expressway':
            double.tryParse(_expressConsumption.text.replaceComma()) ?? average,
        'highway':
            double.tryParse(_highwayConsumption.text.replaceComma()) ?? average,
      };
      await SettingsRepository(
        ref.read(appDatabaseProvider),
      ).setJson('vehicle_consumption_$savedVehicleId', jsonEncode(profiles));
    }

    if (mounted) context.pop();
  }

  void _addMileageTier() {
    setState(() {
      final unlimitedTier = _mileageTiers.removeLast();
      final lastFiniteLimit = _mileageTiers.isEmpty
          ? 0
          : int.tryParse(_mileageTiers.last.limit.text.trim()) ?? 0;
      _mileageTiers.add(
        _VehicleMileageTierDraft(
          limit: '${lastFiniteLimit + 5000}',
          rate: '0,30',
        ),
      );
      _mileageTiers.add(unlimitedTier);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.vehicle != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier le véhicule' : 'Nouveau véhicule'),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  key: const ValueKey('vehicle-form-primary-action'),
                  onPressed: _saving
                      ? null
                      : (!isEditing && _setupStep < (widget.onboarding ? 3 : 2)
                            ? _nextSetupStep
                            : _save),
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
                        : _setupStep == (widget.onboarding ? 3 : 2)
                        ? 'Créer le véhicule'
                        : 'Continuer',
                  ),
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
                        'Étape ${_setupStep + 1} sur ${widget.onboarding ? 4 : 3}',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: (_setupStep + 1) / (widget.onboarding ? 4 : 3),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        [
                          'Choisir la marque et le modèle',
                          'Vérifier les données du véhicule',
                          'Choisir l’affichage',
                          'Configurer vos indemnités',
                        ][_setupStep],
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (isEditing || widget.experimentalManual || _setupStep == 0) ...[
              if (widget.experimentalManual)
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
                  onSelectionChanged: (values) {
                    setState(() => _energyType = values.first);
                    if (!widget.experimentalManual && !isEditing) _loadBrands();
                  },
                ),
              const SizedBox(height: 12),
              if (!widget.experimentalManual && !isEditing) ...[
                TextField(
                  controller: _brandSearch,
                  decoration: const InputDecoration(
                    labelText: 'Rechercher une marque ou un modèle',
                    prefixIcon: Icon(Icons.search_rounded),
                    helperText: 'Essayez « Citroën », « ë-C3 » ou « Megane »',
                  ),
                  onChanged: _searchCatalog,
                ),
                const SizedBox(height: 12),
                if (_loadingDirectSearch)
                  const LinearProgressIndicator(minHeight: 2),
                if (_directSearchModels.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 4),
                    child: Text(
                      'Modèles correspondants',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  ..._directSearchModels.take(8).map(_modelTile),
                  const SizedBox(height: 10),
                ],
                if (_loadingBrands)
                  const LinearProgressIndicator()
                else if (_brand.text.isEmpty &&
                    (_brandSearch.text.trim().isEmpty ||
                        _filteredBrands.isNotEmpty))
                  VehicleBrandGrid(
                    brands: _filteredBrands,
                    onSelected: _selectBrand,
                  )
                else if (_brand.text.isNotEmpty) ...[
                  Row(
                    children: [
                      TextButton.icon(
                        key: const ValueKey('vehicle-back-to-brands'),
                        onPressed: _backToBrands,
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Toutes les marques'),
                      ),
                      const Spacer(),
                      _BrandLogo(brand: _brand.text),
                    ],
                  ),
                  Text(
                    'Gammes ${_brand.text}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  if (_loadingModels)
                    const LinearProgressIndicator()
                  else if (_brandModels.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Aucune gamme disponible pour cette marque. Essayez la recherche par modèle ci-dessus.',
                        ),
                      ),
                    )
                  else
                    ..._brandModels.map(_modelTile),
                ],
                const SizedBox(height: 14),
                if (_brandSearch.text.trim().isNotEmpty &&
                    _filteredBrands.isEmpty &&
                    _directSearchModels.isEmpty &&
                    !_loadingDirectSearch)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Aucun modèle trouvé pour « ${_brandSearch.text.trim()} ». Essayez une autre orthographe ou choisissez une marque dans le catalogue.',
                      ),
                    ),
                  ),
                if (_brand.text.isEmpty && _brandSearch.text.trim().isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'Choisissez une marque pour parcourir ses gammes et versions.',
                    ),
                  ),
              ] else ...[
                TextFormField(
                  controller: _brand,
                  decoration: const InputDecoration(labelText: 'Marque'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _model,
                  decoration: const InputDecoration(labelText: 'Modèle'),
                ),
              ],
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
                  helperText:
                      'Les trajets réalisés et enregistrés s’ajoutent automatiquement.',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) {
                  if (!_degradationManuallyEdited &&
                      _energyType == 'electric') {
                    _batteryDegradation.text = _estimatedDegradation()
                        .toStringAsFixed(1);
                  }
                },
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
                          labelText: 'Capacité réelle de la batterie (kWh)',
                          helperText:
                              'Capacité brute annoncée par le constructeur.',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _batteryUsable,
                        decoration: const InputDecoration(
                          labelText: 'Capacité utile de la batterie (kWh)',
                          helperText:
                              'Énergie réellement accessible pour rouler.',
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
                    if (_energyType == 'electric') ...[
                      const SizedBox(height: 12),
                      Text(
                        'Consommation par type de route',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Laissez vide pour reprendre la moyenne ci-dessus.',
                      ),
                      const SizedBox(height: 8),
                      _consumptionField(_cityConsumption, 'Ville (kWh/100 km)'),
                      const SizedBox(height: 8),
                      _consumptionField(_roadConsumption, 'Route (kWh/100 km)'),
                      const SizedBox(height: 8),
                      _consumptionField(
                        _expressConsumption,
                        'Voie express (kWh/100 km)',
                      ),
                      const SizedBox(height: 8),
                      _consumptionField(
                        _highwayConsumption,
                        'Autoroute (kWh/100 km)',
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _batteryDegradation,
                      decoration: const InputDecoration(
                        labelText: 'Dégradation batterie actuelle (%)',
                        helperText:
                            'Estimation indicative âge + kilométrage, modifiable. Remplacez-la par votre SOH si vous le connaissez.',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (_) => _degradationManuallyEdited = true,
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
              const SizedBox(height: 10),
              Card(
                child: ExpansionTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  title: const Text('LOA, loyer et kilométrage'),
                  subtitle: Text(
                    _hasLease
                        ? 'Loyer et pénalité pris en compte dans le bilan mensuel'
                        : 'Facultatif · activez si le véhicule est en LOA ou LLD',
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Véhicule en LOA / LLD'),
                      subtitle: const Text(
                        'Le loyer reste une dépense du véhicule. Sa déduction des IK dépend de l’usage professionnel et du pourcentage défini dans Réglages.',
                      ),
                      value: _hasLease,
                      onChanged: (value) => setState(() => _hasLease = value),
                    ),
                    if (_hasLease) ...[
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _leaseRent,
                        decoration: const InputDecoration(
                          labelText: 'Loyer mensuel (€)',
                          prefixIcon: Icon(Icons.euro_rounded),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _pickLeaseEndDate,
                        icon: const Icon(Icons.event_outlined),
                        label: Text(
                          _leaseContractEndDate == null
                              ? 'Date de fin du contrat (facultative)'
                              : 'Fin du contrat : ${_leaseContractEndDate!.day.toString().padLeft(2, '0')}/${_leaseContractEndDate!.month.toString().padLeft(2, '0')}/${_leaseContractEndDate!.year}',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _leaseLimitKm,
                        decoration: const InputDecoration(
                          labelText: 'Kilométrage prévu au contrat',
                          helperText:
                              'Kilométrage total autorisé à la restitution.',
                          prefixIcon: Icon(Icons.speed_rounded),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _leasePenaltyRate,
                        decoration: const InputDecoration(
                          labelText: 'Pénalité par km dépassé (€ / km)',
                          helperText:
                              'Jusqu’à 3 décimales (ex. 0,064 €). Utilisée quand le kilométrage contractuel est dépassé.',
                          prefixIcon: Icon(Icons.warning_amber_rounded),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ],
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
                      if (!_show3d) ...[
                        const SizedBox(height: 12),
                        _VehiclePhotoPreview(
                          query: '${_brand.text} ${_model.text}'.trim(),
                        ),
                      ],
                      const SizedBox(height: 10),
                      if (_show3d)
                        OutlinedButton.icon(
                          onPressed: () => context.push('/settings/sketchfab'),
                          icon: const Icon(Icons.view_in_ar_outlined),
                          label: const Text(
                            'Connecter Sketchfab pour le modèle 3D',
                          ),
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
            if (!isEditing && widget.onboarding && _setupStep == 3) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Votre barème kilométrique',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Votre voiture sert-elle pour vos déplacements professionnels ?',
                      ),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Usage professionnel'),
                        subtitle: Text(
                          _professionalUse
                              ? 'Active les IK pro et permet de déduire la part configurée du loyer LOA / LLD.'
                              : 'Le loyer reste une dépense véhicule et ne réduit pas les IK nettes.',
                        ),
                        value: _professionalUse,
                        onChanged: (value) =>
                            setState(() => _professionalUse = value),
                      ),
                      if (_professionalUse) ...[
                        const SizedBox(height: 16),
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(
                              value: 'fiscal',
                              label: Text('Fiscal 2026'),
                            ),
                            ButtonSegment(
                              value: 'company',
                              label: Text('Entreprise'),
                            ),
                            ButtonSegment(
                              value: 'custom',
                              label: Text('Mes tranches'),
                            ),
                          ],
                          selected: {_mileageScale},
                          onSelectionChanged: (values) =>
                              setState(() => _mileageScale = values.first),
                        ),
                        if (_mileageScale == 'company') ...[
                          const SizedBox(height: 14),
                          TextField(
                            controller: _companyRate,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Taux entreprise (€/km)',
                            ),
                          ),
                        ],
                        if (_mileageScale == 'custom') ...[
                          const SizedBox(height: 12),
                          const Text(
                            'Barème progressif personnalisé',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const Text(
                            'Chaque taux ne s’applique qu’aux kilomètres de sa tranche.',
                          ),
                          const SizedBox(height: 8),
                          ..._mileageTiers.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: entry.value.limit,
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        final raw = value?.trim() ?? '';
                                        if (raw.isEmpty &&
                                            entry.key ==
                                                _mileageTiers.length - 1) {
                                          return null;
                                        }
                                        final limit = int.tryParse(raw);
                                        if (limit == null || limit <= 0) {
                                          return 'Limite invalide';
                                        }
                                        if (entry.key > 0) {
                                          final previous = int.tryParse(
                                            _mileageTiers[entry.key - 1]
                                                .limit
                                                .text
                                                .trim(),
                                          );
                                          if (previous != null &&
                                              limit <= previous) {
                                            return 'Doit dépasser la tranche précédente';
                                          }
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        labelText:
                                            entry.key ==
                                                _mileageTiers.length - 1
                                            ? 'Jusqu’à km · vide = sans limite'
                                            : 'Limite de tranche (km)',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  SizedBox(
                                    width: 110,
                                    child: TextFormField(
                                      controller: entry.value.rate,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      validator: (value) {
                                        final rate = double.tryParse(
                                          (value ?? '').replaceComma(),
                                        );
                                        return rate == null || rate < 0
                                            ? 'Taux invalide'
                                            : null;
                                      },
                                      decoration: const InputDecoration(
                                        labelText: '€/km',
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Supprimer la tranche',
                                    onPressed: _mileageTiers.length <= 1
                                        ? null
                                        : () => setState(() {
                                            _mileageTiers
                                                .removeAt(entry.key)
                                                .dispose();
                                          }),
                                    icon: const Icon(
                                      Icons.remove_circle_outline_rounded,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _addMileageTier,
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Ajouter une tranche'),
                          ),
                        ],
                        const SizedBox(height: 14),
                        TextField(
                          controller: _previousKm,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText:
                                'Kilomètres professionnels déjà parcourus cette année',
                            helperText:
                                'Indiquez le cumul avant Wisp Car pour appliquer le bon palier.',
                          ),
                        ),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Réinitialiser le cumul chaque année',
                          ),
                          subtitle: const Text(
                            'Repartir du kilométrage saisi au début de chaque année fiscale.',
                          ),
                          value: _resetMileageEachYear,
                          onChanged: (value) =>
                              setState(() => _resetMileageEachYear = value),
                        ),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Majoration électrique de 20 %'),
                          subtitle: const Text(
                            'Désactivez-la si votre entreprise ne l’applique pas.',
                          ),
                          value: _electricUplift,
                          onChanged: (value) =>
                              setState(() => _electricUplift = value),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Le barème fiscal s’applique par paliers au cumul annuel. Ces paramètres restent modifiables dans Réglages.',
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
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

  String get _displayName {
    final custom = _name.text.trim();
    if (custom.isNotEmpty) return custom;
    final model = _model.text.trim();
    final brand = _brand.text.trim();
    return [brand, model].where((x) => x.isNotEmpty).join(' ').isEmpty
        ? 'Ma voiture'
        : [brand, model].where((x) => x.isNotEmpty).join(' ');
  }

  Widget _consumptionField(TextEditingController controller, String label) =>
      TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: label),
      );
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
        color: Theme.of(context).colorScheme.primary.withValues(alpha: .2),
      ),
    ),
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: .13),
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
                  fontWeight: FontWeight.w800,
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
                    ? 'Décrivez les caractéristiques à votre rythme.'
                    : 'La marque et le catalogue complètent les données.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class VehicleBrandGrid extends StatelessWidget {
  const VehicleBrandGrid({
    super.key,
    required this.brands,
    required this.onSelected,
    this.logoBuilder,
  });

  final List<String> brands;
  final ValueChanged<String> onSelected;
  final Widget Function(String brand)? logoBuilder;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = (constraints.maxWidth / 112).floor().clamp(2, 8);
      final width = (constraints.maxWidth - (columns - 1) * 8) / columns;
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: brands
            .map(
              (brand) => SizedBox(
                width: width,
                height: 98,
                child: InkWell(
                  key: ValueKey(
                    'vehicle-brand-${VehicleCatalog.normalize(brand)}',
                  ),
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onSelected(brand),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).dividerColor.withValues(alpha: .45),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        logoBuilder?.call(brand) ?? _BrandLogo(brand: brand),
                        const SizedBox(height: 6),
                        Text(
                          brand,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      );
    },
  );
}

class _VehiclePhotoPreview extends ConsumerWidget {
  const _VehiclePhotoPreview({required this.query});
  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageState = query.isEmpty
        ? null
        : ref.watch(vehicleImageProvider(query));
    final image = imageState?.valueOrNull;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 190,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surfaceContainerHighest,
              Theme.of(context).colorScheme.surface,
            ],
          ),
        ),
        alignment: Alignment.center,
        child: image == null
            ? imageState?.isLoading == true
                  ? const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(height: 10),
                        Text('Recherche de la photo du modèle…'),
                      ],
                    )
                  : const Text(
                      'Aucune photo disponible pour ce modèle.',
                      textAlign: TextAlign.center,
                    )
            : Image.network(
                image,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    const Center(child: Text('Photo indisponible')),
              ),
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.brand});
  final String brand;

  @override
  Widget build(BuildContext context) {
    final key = VehicleCatalog.normalize(brand).replaceAll(' ', '-');
    final slug = switch (key) {
      'ds-automobiles' => 'ds',
      'lynk-co' => 'lynk-and-co',
      'skoda' => 'skoda',
      'mercedes-benz' => 'mercedes-benz',
      'alfa-romeo' => 'alfa-romeo',
      _ => key,
    };
    const pngLogos = {
      'brilliance',
      'buick',
      'cadillac',
      'changan',
      'chery',
      'chevrolet',
      'daewoo',
      'datsun',
      'dodge',
      'dongfeng',
      'fisker',
      'ford',
      'gmc',
      'great-wall',
      'haval',
      'honda',
      'jac',
      'karma',
      'lamborghini',
      'lancia',
      'leapmotor',
      'lexus',
      'lucid',
      'mahindra',
      'maserati',
      'maxus',
      'maybach',
      'mg',
      'mitsuoka',
      'morgan',
      'nio',
      'noble',
      'omoda',
      'ora',
      'pagani',
      'perodua',
      'pininfarina',
      'plymouth',
      'polaris',
      'polestar',
      'pontiac',
      'praga',
      'proton',
      'reliant',
      'rimac',
      'rover',
      'ruf',
      'saab',
      'saleen',
      'saturn',
      'scg',
      'scion',
      'seres',
      'smart',
      'ssangyong',
      'subaru',
      'swm',
      'talbot',
      'tata',
      'tvr',
      'uaz',
      'vauxhall',
      'venturi',
      'vinfast',
      'w-motors',
      'westfield',
      'xpeng',
      'zeekr',
      'zenvo',
      'zotye',
    };
    final indexedImageUrl = VehicleCatalog.brandLogoUrl(brand);
    final extension =
        indexedImageUrl?.endsWith('.png') == true || pngLogos.contains(slug)
        ? 'png'
        : 'svg';
    final imageUrl =
        indexedImageUrl ??
        'https://cdn.jsdelivr.net/gh/vehiclespecs/brand-logos@main/$slug-logo.$extension';
    final fallback = Center(
      child: Text(
        brand.isEmpty ? '?' : brand.characters.first.toUpperCase(),
        style: const TextStyle(fontWeight: FontWeight.w800),
      ),
    );
    return Container(
      width: 52,
      height: 52,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE7EBF0)),
      ),
      child: extension == 'png'
          ? Image.network(
              imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => fallback,
            )
          : SvgPicture.network(
              imageUrl,
              fit: BoxFit.contain,
              placeholderBuilder: (_) => fallback,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

class _VehicleMileageTierDraft {
  _VehicleMileageTierDraft({String limit = '', String rate = '0,60'})
    : limit = TextEditingController(text: limit),
      rate = TextEditingController(text: rate);

  final TextEditingController limit;
  final TextEditingController rate;

  void dispose() {
    limit.dispose();
    rate.dispose();
  }
}

extension on String {
  String replaceComma() => replaceAll(',', '.');
}
