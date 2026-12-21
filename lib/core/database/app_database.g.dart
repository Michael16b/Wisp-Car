// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VehiclesTable extends Vehicles with TableInfo<$VehiclesTable, Vehicle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _registrationMeta = const VerificationMeta(
    'registration',
  );
  @override
  late final GeneratedColumn<String> registration = GeneratedColumn<String>(
    'registration',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyTypeMeta = const VerificationMeta(
    'energyType',
  );
  @override
  late final GeneratedColumn<String> energyType = GeneratedColumn<String>(
    'energy_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fiscalPowerMeta = const VerificationMeta(
    'fiscalPower',
  );
  @override
  late final GeneratedColumn<int> fiscalPower = GeneratedColumn<int>(
    'fiscal_power',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentMileageMetersMeta =
      const VerificationMeta('currentMileageMeters');
  @override
  late final GeneratedColumn<int> currentMileageMeters = GeneratedColumn<int>(
    'current_mileage_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _odometerOffsetMetersMeta =
      const VerificationMeta('odometerOffsetMeters');
  @override
  late final GeneratedColumn<int> odometerOffsetMeters = GeneratedColumn<int>(
    'odometer_offset_meters',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentBatteryPermilleMeta =
      const VerificationMeta('currentBatteryPermille');
  @override
  late final GeneratedColumn<int> currentBatteryPermille = GeneratedColumn<int>(
    'current_battery_permille',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _professionalUseMeta = const VerificationMeta(
    'professionalUse',
  );
  @override
  late final GeneratedColumn<bool> professionalUse = GeneratedColumn<bool>(
    'professional_use',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("professional_use" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _batteryCapacityWhMeta = const VerificationMeta(
    'batteryCapacityWh',
  );
  @override
  late final GeneratedColumn<int> batteryCapacityWh = GeneratedColumn<int>(
    'battery_capacity_wh',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryUsableWhMeta = const VerificationMeta(
    'batteryUsableWh',
  );
  @override
  late final GeneratedColumn<int> batteryUsableWh = GeneratedColumn<int>(
    'battery_usable_wh',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wltpRangeMetersMeta = const VerificationMeta(
    'wltpRangeMeters',
  );
  @override
  late final GeneratedColumn<int> wltpRangeMeters = GeneratedColumn<int>(
    'wltp_range_meters',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceConsumptionWhPerKmMeta =
      const VerificationMeta('referenceConsumptionWhPerKm');
  @override
  late final GeneratedColumn<int> referenceConsumptionWhPerKm =
      GeneratedColumn<int>(
        'reference_consumption_wh_per_km',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tankCapacityMlMeta = const VerificationMeta(
    'tankCapacityMl',
  );
  @override
  late final GeneratedColumn<int> tankCapacityMl = GeneratedColumn<int>(
    'tank_capacity_ml',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  @override
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryDegradationPermilleMeta =
      const VerificationMeta('batteryDegradationPermille');
  @override
  late final GeneratedColumn<int> batteryDegradationPermille =
      GeneratedColumn<int>(
        'battery_degradation_permille',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _chargingLossPermilleMeta =
      const VerificationMeta('chargingLossPermille');
  @override
  late final GeneratedColumn<int> chargingLossPermille = GeneratedColumn<int>(
    'charging_loss_permille',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _temperatureReferenceCelsiusMeta =
      const VerificationMeta('temperatureReferenceCelsius');
  @override
  late final GeneratedColumn<double> temperatureReferenceCelsius =
      GeneratedColumn<double>(
        'temperature_reference_celsius',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hasLeaseMeta = const VerificationMeta(
    'hasLease',
  );
  @override
  late final GeneratedColumn<bool> hasLease = GeneratedColumn<bool>(
    'has_lease',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_lease" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _leaseMonthlyPaymentCentsMeta =
      const VerificationMeta('leaseMonthlyPaymentCents');
  @override
  late final GeneratedColumn<int> leaseMonthlyPaymentCents =
      GeneratedColumn<int>(
        'lease_monthly_payment_cents',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _leaseContractEndDateMeta =
      const VerificationMeta('leaseContractEndDate');
  @override
  late final GeneratedColumn<DateTime> leaseContractEndDate =
      GeneratedColumn<DateTime>(
        'lease_contract_end_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _leaseMileageLimitMetersMeta =
      const VerificationMeta('leaseMileageLimitMeters');
  @override
  late final GeneratedColumn<int> leaseMileageLimitMeters =
      GeneratedColumn<int>(
        'lease_mileage_limit_meters',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _leasePenaltyCentsPerKmMeta =
      const VerificationMeta('leasePenaltyCentsPerKm');
  @override
  late final GeneratedColumn<int> leasePenaltyCentsPerKm = GeneratedColumn<int>(
    'lease_penalty_cents_per_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _serviceDateMeta = const VerificationMeta(
    'serviceDate',
  );
  @override
  late final GeneratedColumn<DateTime> serviceDate = GeneratedColumn<DateTime>(
    'service_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    brand,
    model,
    year,
    registration,
    energyType,
    fiscalPower,
    currentMileageMeters,
    odometerOffsetMeters,
    currentBatteryPermille,
    professionalUse,
    batteryCapacityWh,
    batteryUsableWh,
    wltpRangeMeters,
    referenceConsumptionWhPerKm,
    tankCapacityMl,
    fuelType,
    batteryDegradationPermille,
    chargingLossPermille,
    temperatureReferenceCelsius,
    hasLease,
    leaseMonthlyPaymentCents,
    leaseContractEndDate,
    leaseMileageLimitMeters,
    leasePenaltyCentsPerKm,
    archived,
    serviceDate,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vehicle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('registration')) {
      context.handle(
        _registrationMeta,
        registration.isAcceptableOrUnknown(
          data['registration']!,
          _registrationMeta,
        ),
      );
    }
    if (data.containsKey('energy_type')) {
      context.handle(
        _energyTypeMeta,
        energyType.isAcceptableOrUnknown(data['energy_type']!, _energyTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_energyTypeMeta);
    }
    if (data.containsKey('fiscal_power')) {
      context.handle(
        _fiscalPowerMeta,
        fiscalPower.isAcceptableOrUnknown(
          data['fiscal_power']!,
          _fiscalPowerMeta,
        ),
      );
    }
    if (data.containsKey('current_mileage_meters')) {
      context.handle(
        _currentMileageMetersMeta,
        currentMileageMeters.isAcceptableOrUnknown(
          data['current_mileage_meters']!,
          _currentMileageMetersMeta,
        ),
      );
    }
    if (data.containsKey('odometer_offset_meters')) {
      context.handle(
        _odometerOffsetMetersMeta,
        odometerOffsetMeters.isAcceptableOrUnknown(
          data['odometer_offset_meters']!,
          _odometerOffsetMetersMeta,
        ),
      );
    }
    if (data.containsKey('current_battery_permille')) {
      context.handle(
        _currentBatteryPermilleMeta,
        currentBatteryPermille.isAcceptableOrUnknown(
          data['current_battery_permille']!,
          _currentBatteryPermilleMeta,
        ),
      );
    }
    if (data.containsKey('professional_use')) {
      context.handle(
        _professionalUseMeta,
        professionalUse.isAcceptableOrUnknown(
          data['professional_use']!,
          _professionalUseMeta,
        ),
      );
    }
    if (data.containsKey('battery_capacity_wh')) {
      context.handle(
        _batteryCapacityWhMeta,
        batteryCapacityWh.isAcceptableOrUnknown(
          data['battery_capacity_wh']!,
          _batteryCapacityWhMeta,
        ),
      );
    }
    if (data.containsKey('battery_usable_wh')) {
      context.handle(
        _batteryUsableWhMeta,
        batteryUsableWh.isAcceptableOrUnknown(
          data['battery_usable_wh']!,
          _batteryUsableWhMeta,
        ),
      );
    }
    if (data.containsKey('wltp_range_meters')) {
      context.handle(
        _wltpRangeMetersMeta,
        wltpRangeMeters.isAcceptableOrUnknown(
          data['wltp_range_meters']!,
          _wltpRangeMetersMeta,
        ),
      );
    }
    if (data.containsKey('reference_consumption_wh_per_km')) {
      context.handle(
        _referenceConsumptionWhPerKmMeta,
        referenceConsumptionWhPerKm.isAcceptableOrUnknown(
          data['reference_consumption_wh_per_km']!,
          _referenceConsumptionWhPerKmMeta,
        ),
      );
    }
    if (data.containsKey('tank_capacity_ml')) {
      context.handle(
        _tankCapacityMlMeta,
        tankCapacityMl.isAcceptableOrUnknown(
          data['tank_capacity_ml']!,
          _tankCapacityMlMeta,
        ),
      );
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    }
    if (data.containsKey('battery_degradation_permille')) {
      context.handle(
        _batteryDegradationPermilleMeta,
        batteryDegradationPermille.isAcceptableOrUnknown(
          data['battery_degradation_permille']!,
          _batteryDegradationPermilleMeta,
        ),
      );
    }
    if (data.containsKey('charging_loss_permille')) {
      context.handle(
        _chargingLossPermilleMeta,
        chargingLossPermille.isAcceptableOrUnknown(
          data['charging_loss_permille']!,
          _chargingLossPermilleMeta,
        ),
      );
    }
    if (data.containsKey('temperature_reference_celsius')) {
      context.handle(
        _temperatureReferenceCelsiusMeta,
        temperatureReferenceCelsius.isAcceptableOrUnknown(
          data['temperature_reference_celsius']!,
          _temperatureReferenceCelsiusMeta,
        ),
      );
    }
    if (data.containsKey('has_lease')) {
      context.handle(
        _hasLeaseMeta,
        hasLease.isAcceptableOrUnknown(data['has_lease']!, _hasLeaseMeta),
      );
    }
    if (data.containsKey('lease_monthly_payment_cents')) {
      context.handle(
        _leaseMonthlyPaymentCentsMeta,
        leaseMonthlyPaymentCents.isAcceptableOrUnknown(
          data['lease_monthly_payment_cents']!,
          _leaseMonthlyPaymentCentsMeta,
        ),
      );
    }
    if (data.containsKey('lease_contract_end_date')) {
      context.handle(
        _leaseContractEndDateMeta,
        leaseContractEndDate.isAcceptableOrUnknown(
          data['lease_contract_end_date']!,
          _leaseContractEndDateMeta,
        ),
      );
    }
    if (data.containsKey('lease_mileage_limit_meters')) {
      context.handle(
        _leaseMileageLimitMetersMeta,
        leaseMileageLimitMeters.isAcceptableOrUnknown(
          data['lease_mileage_limit_meters']!,
          _leaseMileageLimitMetersMeta,
        ),
      );
    }
    if (data.containsKey('lease_penalty_cents_per_km')) {
      context.handle(
        _leasePenaltyCentsPerKmMeta,
        leasePenaltyCentsPerKm.isAcceptableOrUnknown(
          data['lease_penalty_cents_per_km']!,
          _leasePenaltyCentsPerKmMeta,
        ),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('service_date')) {
      context.handle(
        _serviceDateMeta,
        serviceDate.isAcceptableOrUnknown(
          data['service_date']!,
          _serviceDateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vehicle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vehicle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      registration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration'],
      ),
      energyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_type'],
      )!,
      fiscalPower: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiscal_power'],
      ),
      currentMileageMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_mileage_meters'],
      )!,
      odometerOffsetMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_offset_meters'],
      ),
      currentBatteryPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_battery_permille'],
      ),
      professionalUse: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}professional_use'],
      )!,
      batteryCapacityWh: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_capacity_wh'],
      ),
      batteryUsableWh: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_usable_wh'],
      ),
      wltpRangeMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wltp_range_meters'],
      ),
      referenceConsumptionWhPerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reference_consumption_wh_per_km'],
      ),
      tankCapacityMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tank_capacity_ml'],
      ),
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      ),
      batteryDegradationPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_degradation_permille'],
      ),
      chargingLossPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}charging_loss_permille'],
      ),
      temperatureReferenceCelsius: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature_reference_celsius'],
      ),
      hasLease: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_lease'],
      )!,
      leaseMonthlyPaymentCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lease_monthly_payment_cents'],
      )!,
      leaseContractEndDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}lease_contract_end_date'],
      ),
      leaseMileageLimitMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lease_mileage_limit_meters'],
      ),
      leasePenaltyCentsPerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lease_penalty_cents_per_km'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      serviceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}service_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class Vehicle extends DataClass implements Insertable<Vehicle> {
  final String id;
  final String name;
  final String brand;
  final String model;
  final int? year;
  final String? registration;
  final String energyType;
  final int? fiscalPower;
  final int currentMileageMeters;
  final int? odometerOffsetMeters;
  final int? currentBatteryPermille;
  final bool professionalUse;
  final int? batteryCapacityWh;
  final int? batteryUsableWh;
  final int? wltpRangeMeters;
  final int? referenceConsumptionWhPerKm;
  final int? tankCapacityMl;
  final String? fuelType;
  final int? batteryDegradationPermille;
  final int? chargingLossPermille;
  final double? temperatureReferenceCelsius;
  final bool hasLease;
  final int leaseMonthlyPaymentCents;
  final DateTime? leaseContractEndDate;
  final int? leaseMileageLimitMeters;
  final int? leasePenaltyCentsPerKm;
  final bool archived;
  final DateTime? serviceDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Vehicle({
    required this.id,
    required this.name,
    required this.brand,
    required this.model,
    this.year,
    this.registration,
    required this.energyType,
    this.fiscalPower,
    required this.currentMileageMeters,
    this.odometerOffsetMeters,
    this.currentBatteryPermille,
    required this.professionalUse,
    this.batteryCapacityWh,
    this.batteryUsableWh,
    this.wltpRangeMeters,
    this.referenceConsumptionWhPerKm,
    this.tankCapacityMl,
    this.fuelType,
    this.batteryDegradationPermille,
    this.chargingLossPermille,
    this.temperatureReferenceCelsius,
    required this.hasLease,
    required this.leaseMonthlyPaymentCents,
    this.leaseContractEndDate,
    this.leaseMileageLimitMeters,
    this.leasePenaltyCentsPerKm,
    required this.archived,
    this.serviceDate,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['brand'] = Variable<String>(brand);
    map['model'] = Variable<String>(model);
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || registration != null) {
      map['registration'] = Variable<String>(registration);
    }
    map['energy_type'] = Variable<String>(energyType);
    if (!nullToAbsent || fiscalPower != null) {
      map['fiscal_power'] = Variable<int>(fiscalPower);
    }
    map['current_mileage_meters'] = Variable<int>(currentMileageMeters);
    if (!nullToAbsent || odometerOffsetMeters != null) {
      map['odometer_offset_meters'] = Variable<int>(odometerOffsetMeters);
    }
    if (!nullToAbsent || currentBatteryPermille != null) {
      map['current_battery_permille'] = Variable<int>(currentBatteryPermille);
    }
    map['professional_use'] = Variable<bool>(professionalUse);
    if (!nullToAbsent || batteryCapacityWh != null) {
      map['battery_capacity_wh'] = Variable<int>(batteryCapacityWh);
    }
    if (!nullToAbsent || batteryUsableWh != null) {
      map['battery_usable_wh'] = Variable<int>(batteryUsableWh);
    }
    if (!nullToAbsent || wltpRangeMeters != null) {
      map['wltp_range_meters'] = Variable<int>(wltpRangeMeters);
    }
    if (!nullToAbsent || referenceConsumptionWhPerKm != null) {
      map['reference_consumption_wh_per_km'] = Variable<int>(
        referenceConsumptionWhPerKm,
      );
    }
    if (!nullToAbsent || tankCapacityMl != null) {
      map['tank_capacity_ml'] = Variable<int>(tankCapacityMl);
    }
    if (!nullToAbsent || fuelType != null) {
      map['fuel_type'] = Variable<String>(fuelType);
    }
    if (!nullToAbsent || batteryDegradationPermille != null) {
      map['battery_degradation_permille'] = Variable<int>(
        batteryDegradationPermille,
      );
    }
    if (!nullToAbsent || chargingLossPermille != null) {
      map['charging_loss_permille'] = Variable<int>(chargingLossPermille);
    }
    if (!nullToAbsent || temperatureReferenceCelsius != null) {
      map['temperature_reference_celsius'] = Variable<double>(
        temperatureReferenceCelsius,
      );
    }
    map['has_lease'] = Variable<bool>(hasLease);
    map['lease_monthly_payment_cents'] = Variable<int>(
      leaseMonthlyPaymentCents,
    );
    if (!nullToAbsent || leaseContractEndDate != null) {
      map['lease_contract_end_date'] = Variable<DateTime>(leaseContractEndDate);
    }
    if (!nullToAbsent || leaseMileageLimitMeters != null) {
      map['lease_mileage_limit_meters'] = Variable<int>(
        leaseMileageLimitMeters,
      );
    }
    if (!nullToAbsent || leasePenaltyCentsPerKm != null) {
      map['lease_penalty_cents_per_km'] = Variable<int>(leasePenaltyCentsPerKm);
    }
    map['archived'] = Variable<bool>(archived);
    if (!nullToAbsent || serviceDate != null) {
      map['service_date'] = Variable<DateTime>(serviceDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      brand: Value(brand),
      model: Value(model),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      registration: registration == null && nullToAbsent
          ? const Value.absent()
          : Value(registration),
      energyType: Value(energyType),
      fiscalPower: fiscalPower == null && nullToAbsent
          ? const Value.absent()
          : Value(fiscalPower),
      currentMileageMeters: Value(currentMileageMeters),
      odometerOffsetMeters: odometerOffsetMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerOffsetMeters),
      currentBatteryPermille: currentBatteryPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(currentBatteryPermille),
      professionalUse: Value(professionalUse),
      batteryCapacityWh: batteryCapacityWh == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryCapacityWh),
      batteryUsableWh: batteryUsableWh == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryUsableWh),
      wltpRangeMeters: wltpRangeMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(wltpRangeMeters),
      referenceConsumptionWhPerKm:
          referenceConsumptionWhPerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceConsumptionWhPerKm),
      tankCapacityMl: tankCapacityMl == null && nullToAbsent
          ? const Value.absent()
          : Value(tankCapacityMl),
      fuelType: fuelType == null && nullToAbsent
          ? const Value.absent()
          : Value(fuelType),
      batteryDegradationPermille:
          batteryDegradationPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryDegradationPermille),
      chargingLossPermille: chargingLossPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(chargingLossPermille),
      temperatureReferenceCelsius:
          temperatureReferenceCelsius == null && nullToAbsent
          ? const Value.absent()
          : Value(temperatureReferenceCelsius),
      hasLease: Value(hasLease),
      leaseMonthlyPaymentCents: Value(leaseMonthlyPaymentCents),
      leaseContractEndDate: leaseContractEndDate == null && nullToAbsent
          ? const Value.absent()
          : Value(leaseContractEndDate),
      leaseMileageLimitMeters: leaseMileageLimitMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(leaseMileageLimitMeters),
      leasePenaltyCentsPerKm: leasePenaltyCentsPerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(leasePenaltyCentsPerKm),
      archived: Value(archived),
      serviceDate: serviceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Vehicle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vehicle(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      brand: serializer.fromJson<String>(json['brand']),
      model: serializer.fromJson<String>(json['model']),
      year: serializer.fromJson<int?>(json['year']),
      registration: serializer.fromJson<String?>(json['registration']),
      energyType: serializer.fromJson<String>(json['energyType']),
      fiscalPower: serializer.fromJson<int?>(json['fiscalPower']),
      currentMileageMeters: serializer.fromJson<int>(
        json['currentMileageMeters'],
      ),
      odometerOffsetMeters: serializer.fromJson<int?>(
        json['odometerOffsetMeters'],
      ),
      currentBatteryPermille: serializer.fromJson<int?>(
        json['currentBatteryPermille'],
      ),
      professionalUse: serializer.fromJson<bool>(json['professionalUse']),
      batteryCapacityWh: serializer.fromJson<int?>(json['batteryCapacityWh']),
      batteryUsableWh: serializer.fromJson<int?>(json['batteryUsableWh']),
      wltpRangeMeters: serializer.fromJson<int?>(json['wltpRangeMeters']),
      referenceConsumptionWhPerKm: serializer.fromJson<int?>(
        json['referenceConsumptionWhPerKm'],
      ),
      tankCapacityMl: serializer.fromJson<int?>(json['tankCapacityMl']),
      fuelType: serializer.fromJson<String?>(json['fuelType']),
      batteryDegradationPermille: serializer.fromJson<int?>(
        json['batteryDegradationPermille'],
      ),
      chargingLossPermille: serializer.fromJson<int?>(
        json['chargingLossPermille'],
      ),
      temperatureReferenceCelsius: serializer.fromJson<double?>(
        json['temperatureReferenceCelsius'],
      ),
      hasLease: serializer.fromJson<bool>(json['hasLease']),
      leaseMonthlyPaymentCents: serializer.fromJson<int>(
        json['leaseMonthlyPaymentCents'],
      ),
      leaseContractEndDate: serializer.fromJson<DateTime?>(
        json['leaseContractEndDate'],
      ),
      leaseMileageLimitMeters: serializer.fromJson<int?>(
        json['leaseMileageLimitMeters'],
      ),
      leasePenaltyCentsPerKm: serializer.fromJson<int?>(
        json['leasePenaltyCentsPerKm'],
      ),
      archived: serializer.fromJson<bool>(json['archived']),
      serviceDate: serializer.fromJson<DateTime?>(json['serviceDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'brand': serializer.toJson<String>(brand),
      'model': serializer.toJson<String>(model),
      'year': serializer.toJson<int?>(year),
      'registration': serializer.toJson<String?>(registration),
      'energyType': serializer.toJson<String>(energyType),
      'fiscalPower': serializer.toJson<int?>(fiscalPower),
      'currentMileageMeters': serializer.toJson<int>(currentMileageMeters),
      'odometerOffsetMeters': serializer.toJson<int?>(odometerOffsetMeters),
      'currentBatteryPermille': serializer.toJson<int?>(currentBatteryPermille),
      'professionalUse': serializer.toJson<bool>(professionalUse),
      'batteryCapacityWh': serializer.toJson<int?>(batteryCapacityWh),
      'batteryUsableWh': serializer.toJson<int?>(batteryUsableWh),
      'wltpRangeMeters': serializer.toJson<int?>(wltpRangeMeters),
      'referenceConsumptionWhPerKm': serializer.toJson<int?>(
        referenceConsumptionWhPerKm,
      ),
      'tankCapacityMl': serializer.toJson<int?>(tankCapacityMl),
      'fuelType': serializer.toJson<String?>(fuelType),
      'batteryDegradationPermille': serializer.toJson<int?>(
        batteryDegradationPermille,
      ),
      'chargingLossPermille': serializer.toJson<int?>(chargingLossPermille),
      'temperatureReferenceCelsius': serializer.toJson<double?>(
        temperatureReferenceCelsius,
      ),
      'hasLease': serializer.toJson<bool>(hasLease),
      'leaseMonthlyPaymentCents': serializer.toJson<int>(
        leaseMonthlyPaymentCents,
      ),
      'leaseContractEndDate': serializer.toJson<DateTime?>(
        leaseContractEndDate,
      ),
      'leaseMileageLimitMeters': serializer.toJson<int?>(
        leaseMileageLimitMeters,
      ),
      'leasePenaltyCentsPerKm': serializer.toJson<int?>(leasePenaltyCentsPerKm),
      'archived': serializer.toJson<bool>(archived),
      'serviceDate': serializer.toJson<DateTime?>(serviceDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Vehicle copyWith({
    String? id,
    String? name,
    String? brand,
    String? model,
    Value<int?> year = const Value.absent(),
    Value<String?> registration = const Value.absent(),
    String? energyType,
    Value<int?> fiscalPower = const Value.absent(),
    int? currentMileageMeters,
    Value<int?> odometerOffsetMeters = const Value.absent(),
    Value<int?> currentBatteryPermille = const Value.absent(),
    bool? professionalUse,
    Value<int?> batteryCapacityWh = const Value.absent(),
    Value<int?> batteryUsableWh = const Value.absent(),
    Value<int?> wltpRangeMeters = const Value.absent(),
    Value<int?> referenceConsumptionWhPerKm = const Value.absent(),
    Value<int?> tankCapacityMl = const Value.absent(),
    Value<String?> fuelType = const Value.absent(),
    Value<int?> batteryDegradationPermille = const Value.absent(),
    Value<int?> chargingLossPermille = const Value.absent(),
    Value<double?> temperatureReferenceCelsius = const Value.absent(),
    bool? hasLease,
    int? leaseMonthlyPaymentCents,
    Value<DateTime?> leaseContractEndDate = const Value.absent(),
    Value<int?> leaseMileageLimitMeters = const Value.absent(),
    Value<int?> leasePenaltyCentsPerKm = const Value.absent(),
    bool? archived,
    Value<DateTime?> serviceDate = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Vehicle(
    id: id ?? this.id,
    name: name ?? this.name,
    brand: brand ?? this.brand,
    model: model ?? this.model,
    year: year.present ? year.value : this.year,
    registration: registration.present ? registration.value : this.registration,
    energyType: energyType ?? this.energyType,
    fiscalPower: fiscalPower.present ? fiscalPower.value : this.fiscalPower,
    currentMileageMeters: currentMileageMeters ?? this.currentMileageMeters,
    odometerOffsetMeters: odometerOffsetMeters.present
        ? odometerOffsetMeters.value
        : this.odometerOffsetMeters,
    currentBatteryPermille: currentBatteryPermille.present
        ? currentBatteryPermille.value
        : this.currentBatteryPermille,
    professionalUse: professionalUse ?? this.professionalUse,
    batteryCapacityWh: batteryCapacityWh.present
        ? batteryCapacityWh.value
        : this.batteryCapacityWh,
    batteryUsableWh: batteryUsableWh.present
        ? batteryUsableWh.value
        : this.batteryUsableWh,
    wltpRangeMeters: wltpRangeMeters.present
        ? wltpRangeMeters.value
        : this.wltpRangeMeters,
    referenceConsumptionWhPerKm: referenceConsumptionWhPerKm.present
        ? referenceConsumptionWhPerKm.value
        : this.referenceConsumptionWhPerKm,
    tankCapacityMl: tankCapacityMl.present
        ? tankCapacityMl.value
        : this.tankCapacityMl,
    fuelType: fuelType.present ? fuelType.value : this.fuelType,
    batteryDegradationPermille: batteryDegradationPermille.present
        ? batteryDegradationPermille.value
        : this.batteryDegradationPermille,
    chargingLossPermille: chargingLossPermille.present
        ? chargingLossPermille.value
        : this.chargingLossPermille,
    temperatureReferenceCelsius: temperatureReferenceCelsius.present
        ? temperatureReferenceCelsius.value
        : this.temperatureReferenceCelsius,
    hasLease: hasLease ?? this.hasLease,
    leaseMonthlyPaymentCents:
        leaseMonthlyPaymentCents ?? this.leaseMonthlyPaymentCents,
    leaseContractEndDate: leaseContractEndDate.present
        ? leaseContractEndDate.value
        : this.leaseContractEndDate,
    leaseMileageLimitMeters: leaseMileageLimitMeters.present
        ? leaseMileageLimitMeters.value
        : this.leaseMileageLimitMeters,
    leasePenaltyCentsPerKm: leasePenaltyCentsPerKm.present
        ? leasePenaltyCentsPerKm.value
        : this.leasePenaltyCentsPerKm,
    archived: archived ?? this.archived,
    serviceDate: serviceDate.present ? serviceDate.value : this.serviceDate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Vehicle copyWithCompanion(VehiclesCompanion data) {
    return Vehicle(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      year: data.year.present ? data.year.value : this.year,
      registration: data.registration.present
          ? data.registration.value
          : this.registration,
      energyType: data.energyType.present
          ? data.energyType.value
          : this.energyType,
      fiscalPower: data.fiscalPower.present
          ? data.fiscalPower.value
          : this.fiscalPower,
      currentMileageMeters: data.currentMileageMeters.present
          ? data.currentMileageMeters.value
          : this.currentMileageMeters,
      odometerOffsetMeters: data.odometerOffsetMeters.present
          ? data.odometerOffsetMeters.value
          : this.odometerOffsetMeters,
      currentBatteryPermille: data.currentBatteryPermille.present
          ? data.currentBatteryPermille.value
          : this.currentBatteryPermille,
      professionalUse: data.professionalUse.present
          ? data.professionalUse.value
          : this.professionalUse,
      batteryCapacityWh: data.batteryCapacityWh.present
          ? data.batteryCapacityWh.value
          : this.batteryCapacityWh,
      batteryUsableWh: data.batteryUsableWh.present
          ? data.batteryUsableWh.value
          : this.batteryUsableWh,
      wltpRangeMeters: data.wltpRangeMeters.present
          ? data.wltpRangeMeters.value
          : this.wltpRangeMeters,
      referenceConsumptionWhPerKm: data.referenceConsumptionWhPerKm.present
          ? data.referenceConsumptionWhPerKm.value
          : this.referenceConsumptionWhPerKm,
      tankCapacityMl: data.tankCapacityMl.present
          ? data.tankCapacityMl.value
          : this.tankCapacityMl,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      batteryDegradationPermille: data.batteryDegradationPermille.present
          ? data.batteryDegradationPermille.value
          : this.batteryDegradationPermille,
      chargingLossPermille: data.chargingLossPermille.present
          ? data.chargingLossPermille.value
          : this.chargingLossPermille,
      temperatureReferenceCelsius: data.temperatureReferenceCelsius.present
          ? data.temperatureReferenceCelsius.value
          : this.temperatureReferenceCelsius,
      hasLease: data.hasLease.present ? data.hasLease.value : this.hasLease,
      leaseMonthlyPaymentCents: data.leaseMonthlyPaymentCents.present
          ? data.leaseMonthlyPaymentCents.value
          : this.leaseMonthlyPaymentCents,
      leaseContractEndDate: data.leaseContractEndDate.present
          ? data.leaseContractEndDate.value
          : this.leaseContractEndDate,
      leaseMileageLimitMeters: data.leaseMileageLimitMeters.present
          ? data.leaseMileageLimitMeters.value
          : this.leaseMileageLimitMeters,
      leasePenaltyCentsPerKm: data.leasePenaltyCentsPerKm.present
          ? data.leasePenaltyCentsPerKm.value
          : this.leasePenaltyCentsPerKm,
      archived: data.archived.present ? data.archived.value : this.archived,
      serviceDate: data.serviceDate.present
          ? data.serviceDate.value
          : this.serviceDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vehicle(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('registration: $registration, ')
          ..write('energyType: $energyType, ')
          ..write('fiscalPower: $fiscalPower, ')
          ..write('currentMileageMeters: $currentMileageMeters, ')
          ..write('odometerOffsetMeters: $odometerOffsetMeters, ')
          ..write('currentBatteryPermille: $currentBatteryPermille, ')
          ..write('professionalUse: $professionalUse, ')
          ..write('batteryCapacityWh: $batteryCapacityWh, ')
          ..write('batteryUsableWh: $batteryUsableWh, ')
          ..write('wltpRangeMeters: $wltpRangeMeters, ')
          ..write('referenceConsumptionWhPerKm: $referenceConsumptionWhPerKm, ')
          ..write('tankCapacityMl: $tankCapacityMl, ')
          ..write('fuelType: $fuelType, ')
          ..write('batteryDegradationPermille: $batteryDegradationPermille, ')
          ..write('chargingLossPermille: $chargingLossPermille, ')
          ..write('temperatureReferenceCelsius: $temperatureReferenceCelsius, ')
          ..write('hasLease: $hasLease, ')
          ..write('leaseMonthlyPaymentCents: $leaseMonthlyPaymentCents, ')
          ..write('leaseContractEndDate: $leaseContractEndDate, ')
          ..write('leaseMileageLimitMeters: $leaseMileageLimitMeters, ')
          ..write('leasePenaltyCentsPerKm: $leasePenaltyCentsPerKm, ')
          ..write('archived: $archived, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    brand,
    model,
    year,
    registration,
    energyType,
    fiscalPower,
    currentMileageMeters,
    odometerOffsetMeters,
    currentBatteryPermille,
    professionalUse,
    batteryCapacityWh,
    batteryUsableWh,
    wltpRangeMeters,
    referenceConsumptionWhPerKm,
    tankCapacityMl,
    fuelType,
    batteryDegradationPermille,
    chargingLossPermille,
    temperatureReferenceCelsius,
    hasLease,
    leaseMonthlyPaymentCents,
    leaseContractEndDate,
    leaseMileageLimitMeters,
    leasePenaltyCentsPerKm,
    archived,
    serviceDate,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vehicle &&
          other.id == this.id &&
          other.name == this.name &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.year == this.year &&
          other.registration == this.registration &&
          other.energyType == this.energyType &&
          other.fiscalPower == this.fiscalPower &&
          other.currentMileageMeters == this.currentMileageMeters &&
          other.odometerOffsetMeters == this.odometerOffsetMeters &&
          other.currentBatteryPermille == this.currentBatteryPermille &&
          other.professionalUse == this.professionalUse &&
          other.batteryCapacityWh == this.batteryCapacityWh &&
          other.batteryUsableWh == this.batteryUsableWh &&
          other.wltpRangeMeters == this.wltpRangeMeters &&
          other.referenceConsumptionWhPerKm ==
              this.referenceConsumptionWhPerKm &&
          other.tankCapacityMl == this.tankCapacityMl &&
          other.fuelType == this.fuelType &&
          other.batteryDegradationPermille == this.batteryDegradationPermille &&
          other.chargingLossPermille == this.chargingLossPermille &&
          other.temperatureReferenceCelsius ==
              this.temperatureReferenceCelsius &&
          other.hasLease == this.hasLease &&
          other.leaseMonthlyPaymentCents == this.leaseMonthlyPaymentCents &&
          other.leaseContractEndDate == this.leaseContractEndDate &&
          other.leaseMileageLimitMeters == this.leaseMileageLimitMeters &&
          other.leasePenaltyCentsPerKm == this.leasePenaltyCentsPerKm &&
          other.archived == this.archived &&
          other.serviceDate == this.serviceDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehiclesCompanion extends UpdateCompanion<Vehicle> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> brand;
  final Value<String> model;
  final Value<int?> year;
  final Value<String?> registration;
  final Value<String> energyType;
  final Value<int?> fiscalPower;
  final Value<int> currentMileageMeters;
  final Value<int?> odometerOffsetMeters;
  final Value<int?> currentBatteryPermille;
  final Value<bool> professionalUse;
  final Value<int?> batteryCapacityWh;
  final Value<int?> batteryUsableWh;
  final Value<int?> wltpRangeMeters;
  final Value<int?> referenceConsumptionWhPerKm;
  final Value<int?> tankCapacityMl;
  final Value<String?> fuelType;
  final Value<int?> batteryDegradationPermille;
  final Value<int?> chargingLossPermille;
  final Value<double?> temperatureReferenceCelsius;
  final Value<bool> hasLease;
  final Value<int> leaseMonthlyPaymentCents;
  final Value<DateTime?> leaseContractEndDate;
  final Value<int?> leaseMileageLimitMeters;
  final Value<int?> leasePenaltyCentsPerKm;
  final Value<bool> archived;
  final Value<DateTime?> serviceDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.registration = const Value.absent(),
    this.energyType = const Value.absent(),
    this.fiscalPower = const Value.absent(),
    this.currentMileageMeters = const Value.absent(),
    this.odometerOffsetMeters = const Value.absent(),
    this.currentBatteryPermille = const Value.absent(),
    this.professionalUse = const Value.absent(),
    this.batteryCapacityWh = const Value.absent(),
    this.batteryUsableWh = const Value.absent(),
    this.wltpRangeMeters = const Value.absent(),
    this.referenceConsumptionWhPerKm = const Value.absent(),
    this.tankCapacityMl = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.batteryDegradationPermille = const Value.absent(),
    this.chargingLossPermille = const Value.absent(),
    this.temperatureReferenceCelsius = const Value.absent(),
    this.hasLease = const Value.absent(),
    this.leaseMonthlyPaymentCents = const Value.absent(),
    this.leaseContractEndDate = const Value.absent(),
    this.leaseMileageLimitMeters = const Value.absent(),
    this.leasePenaltyCentsPerKm = const Value.absent(),
    this.archived = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String name,
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.registration = const Value.absent(),
    required String energyType,
    this.fiscalPower = const Value.absent(),
    this.currentMileageMeters = const Value.absent(),
    this.odometerOffsetMeters = const Value.absent(),
    this.currentBatteryPermille = const Value.absent(),
    this.professionalUse = const Value.absent(),
    this.batteryCapacityWh = const Value.absent(),
    this.batteryUsableWh = const Value.absent(),
    this.wltpRangeMeters = const Value.absent(),
    this.referenceConsumptionWhPerKm = const Value.absent(),
    this.tankCapacityMl = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.batteryDegradationPermille = const Value.absent(),
    this.chargingLossPermille = const Value.absent(),
    this.temperatureReferenceCelsius = const Value.absent(),
    this.hasLease = const Value.absent(),
    this.leaseMonthlyPaymentCents = const Value.absent(),
    this.leaseContractEndDate = const Value.absent(),
    this.leaseMileageLimitMeters = const Value.absent(),
    this.leasePenaltyCentsPerKm = const Value.absent(),
    this.archived = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       energyType = Value(energyType);
  static Insertable<Vehicle> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<int>? year,
    Expression<String>? registration,
    Expression<String>? energyType,
    Expression<int>? fiscalPower,
    Expression<int>? currentMileageMeters,
    Expression<int>? odometerOffsetMeters,
    Expression<int>? currentBatteryPermille,
    Expression<bool>? professionalUse,
    Expression<int>? batteryCapacityWh,
    Expression<int>? batteryUsableWh,
    Expression<int>? wltpRangeMeters,
    Expression<int>? referenceConsumptionWhPerKm,
    Expression<int>? tankCapacityMl,
    Expression<String>? fuelType,
    Expression<int>? batteryDegradationPermille,
    Expression<int>? chargingLossPermille,
    Expression<double>? temperatureReferenceCelsius,
    Expression<bool>? hasLease,
    Expression<int>? leaseMonthlyPaymentCents,
    Expression<DateTime>? leaseContractEndDate,
    Expression<int>? leaseMileageLimitMeters,
    Expression<int>? leasePenaltyCentsPerKm,
    Expression<bool>? archived,
    Expression<DateTime>? serviceDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (registration != null) 'registration': registration,
      if (energyType != null) 'energy_type': energyType,
      if (fiscalPower != null) 'fiscal_power': fiscalPower,
      if (currentMileageMeters != null)
        'current_mileage_meters': currentMileageMeters,
      if (odometerOffsetMeters != null)
        'odometer_offset_meters': odometerOffsetMeters,
      if (currentBatteryPermille != null)
        'current_battery_permille': currentBatteryPermille,
      if (professionalUse != null) 'professional_use': professionalUse,
      if (batteryCapacityWh != null) 'battery_capacity_wh': batteryCapacityWh,
      if (batteryUsableWh != null) 'battery_usable_wh': batteryUsableWh,
      if (wltpRangeMeters != null) 'wltp_range_meters': wltpRangeMeters,
      if (referenceConsumptionWhPerKm != null)
        'reference_consumption_wh_per_km': referenceConsumptionWhPerKm,
      if (tankCapacityMl != null) 'tank_capacity_ml': tankCapacityMl,
      if (fuelType != null) 'fuel_type': fuelType,
      if (batteryDegradationPermille != null)
        'battery_degradation_permille': batteryDegradationPermille,
      if (chargingLossPermille != null)
        'charging_loss_permille': chargingLossPermille,
      if (temperatureReferenceCelsius != null)
        'temperature_reference_celsius': temperatureReferenceCelsius,
      if (hasLease != null) 'has_lease': hasLease,
      if (leaseMonthlyPaymentCents != null)
        'lease_monthly_payment_cents': leaseMonthlyPaymentCents,
      if (leaseContractEndDate != null)
        'lease_contract_end_date': leaseContractEndDate,
      if (leaseMileageLimitMeters != null)
        'lease_mileage_limit_meters': leaseMileageLimitMeters,
      if (leasePenaltyCentsPerKm != null)
        'lease_penalty_cents_per_km': leasePenaltyCentsPerKm,
      if (archived != null) 'archived': archived,
      if (serviceDate != null) 'service_date': serviceDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? brand,
    Value<String>? model,
    Value<int?>? year,
    Value<String?>? registration,
    Value<String>? energyType,
    Value<int?>? fiscalPower,
    Value<int>? currentMileageMeters,
    Value<int?>? odometerOffsetMeters,
    Value<int?>? currentBatteryPermille,
    Value<bool>? professionalUse,
    Value<int?>? batteryCapacityWh,
    Value<int?>? batteryUsableWh,
    Value<int?>? wltpRangeMeters,
    Value<int?>? referenceConsumptionWhPerKm,
    Value<int?>? tankCapacityMl,
    Value<String?>? fuelType,
    Value<int?>? batteryDegradationPermille,
    Value<int?>? chargingLossPermille,
    Value<double?>? temperatureReferenceCelsius,
    Value<bool>? hasLease,
    Value<int>? leaseMonthlyPaymentCents,
    Value<DateTime?>? leaseContractEndDate,
    Value<int?>? leaseMileageLimitMeters,
    Value<int?>? leasePenaltyCentsPerKm,
    Value<bool>? archived,
    Value<DateTime?>? serviceDate,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      registration: registration ?? this.registration,
      energyType: energyType ?? this.energyType,
      fiscalPower: fiscalPower ?? this.fiscalPower,
      currentMileageMeters: currentMileageMeters ?? this.currentMileageMeters,
      odometerOffsetMeters: odometerOffsetMeters ?? this.odometerOffsetMeters,
      currentBatteryPermille:
          currentBatteryPermille ?? this.currentBatteryPermille,
      professionalUse: professionalUse ?? this.professionalUse,
      batteryCapacityWh: batteryCapacityWh ?? this.batteryCapacityWh,
      batteryUsableWh: batteryUsableWh ?? this.batteryUsableWh,
      wltpRangeMeters: wltpRangeMeters ?? this.wltpRangeMeters,
      referenceConsumptionWhPerKm:
          referenceConsumptionWhPerKm ?? this.referenceConsumptionWhPerKm,
      tankCapacityMl: tankCapacityMl ?? this.tankCapacityMl,
      fuelType: fuelType ?? this.fuelType,
      batteryDegradationPermille:
          batteryDegradationPermille ?? this.batteryDegradationPermille,
      chargingLossPermille: chargingLossPermille ?? this.chargingLossPermille,
      temperatureReferenceCelsius:
          temperatureReferenceCelsius ?? this.temperatureReferenceCelsius,
      hasLease: hasLease ?? this.hasLease,
      leaseMonthlyPaymentCents:
          leaseMonthlyPaymentCents ?? this.leaseMonthlyPaymentCents,
      leaseContractEndDate: leaseContractEndDate ?? this.leaseContractEndDate,
      leaseMileageLimitMeters:
          leaseMileageLimitMeters ?? this.leaseMileageLimitMeters,
      leasePenaltyCentsPerKm:
          leasePenaltyCentsPerKm ?? this.leasePenaltyCentsPerKm,
      archived: archived ?? this.archived,
      serviceDate: serviceDate ?? this.serviceDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (registration.present) {
      map['registration'] = Variable<String>(registration.value);
    }
    if (energyType.present) {
      map['energy_type'] = Variable<String>(energyType.value);
    }
    if (fiscalPower.present) {
      map['fiscal_power'] = Variable<int>(fiscalPower.value);
    }
    if (currentMileageMeters.present) {
      map['current_mileage_meters'] = Variable<int>(currentMileageMeters.value);
    }
    if (odometerOffsetMeters.present) {
      map['odometer_offset_meters'] = Variable<int>(odometerOffsetMeters.value);
    }
    if (currentBatteryPermille.present) {
      map['current_battery_permille'] = Variable<int>(
        currentBatteryPermille.value,
      );
    }
    if (professionalUse.present) {
      map['professional_use'] = Variable<bool>(professionalUse.value);
    }
    if (batteryCapacityWh.present) {
      map['battery_capacity_wh'] = Variable<int>(batteryCapacityWh.value);
    }
    if (batteryUsableWh.present) {
      map['battery_usable_wh'] = Variable<int>(batteryUsableWh.value);
    }
    if (wltpRangeMeters.present) {
      map['wltp_range_meters'] = Variable<int>(wltpRangeMeters.value);
    }
    if (referenceConsumptionWhPerKm.present) {
      map['reference_consumption_wh_per_km'] = Variable<int>(
        referenceConsumptionWhPerKm.value,
      );
    }
    if (tankCapacityMl.present) {
      map['tank_capacity_ml'] = Variable<int>(tankCapacityMl.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (batteryDegradationPermille.present) {
      map['battery_degradation_permille'] = Variable<int>(
        batteryDegradationPermille.value,
      );
    }
    if (chargingLossPermille.present) {
      map['charging_loss_permille'] = Variable<int>(chargingLossPermille.value);
    }
    if (temperatureReferenceCelsius.present) {
      map['temperature_reference_celsius'] = Variable<double>(
        temperatureReferenceCelsius.value,
      );
    }
    if (hasLease.present) {
      map['has_lease'] = Variable<bool>(hasLease.value);
    }
    if (leaseMonthlyPaymentCents.present) {
      map['lease_monthly_payment_cents'] = Variable<int>(
        leaseMonthlyPaymentCents.value,
      );
    }
    if (leaseContractEndDate.present) {
      map['lease_contract_end_date'] = Variable<DateTime>(
        leaseContractEndDate.value,
      );
    }
    if (leaseMileageLimitMeters.present) {
      map['lease_mileage_limit_meters'] = Variable<int>(
        leaseMileageLimitMeters.value,
      );
    }
    if (leasePenaltyCentsPerKm.present) {
      map['lease_penalty_cents_per_km'] = Variable<int>(
        leasePenaltyCentsPerKm.value,
      );
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (serviceDate.present) {
      map['service_date'] = Variable<DateTime>(serviceDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('registration: $registration, ')
          ..write('energyType: $energyType, ')
          ..write('fiscalPower: $fiscalPower, ')
          ..write('currentMileageMeters: $currentMileageMeters, ')
          ..write('odometerOffsetMeters: $odometerOffsetMeters, ')
          ..write('currentBatteryPermille: $currentBatteryPermille, ')
          ..write('professionalUse: $professionalUse, ')
          ..write('batteryCapacityWh: $batteryCapacityWh, ')
          ..write('batteryUsableWh: $batteryUsableWh, ')
          ..write('wltpRangeMeters: $wltpRangeMeters, ')
          ..write('referenceConsumptionWhPerKm: $referenceConsumptionWhPerKm, ')
          ..write('tankCapacityMl: $tankCapacityMl, ')
          ..write('fuelType: $fuelType, ')
          ..write('batteryDegradationPermille: $batteryDegradationPermille, ')
          ..write('chargingLossPermille: $chargingLossPermille, ')
          ..write('temperatureReferenceCelsius: $temperatureReferenceCelsius, ')
          ..write('hasLease: $hasLease, ')
          ..write('leaseMonthlyPaymentCents: $leaseMonthlyPaymentCents, ')
          ..write('leaseContractEndDate: $leaseContractEndDate, ')
          ..write('leaseMileageLimitMeters: $leaseMileageLimitMeters, ')
          ..write('leasePenaltyCentsPerKm: $leasePenaltyCentsPerKm, ')
          ..write('archived: $archived, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MileageScalesTable extends MileageScales
    with TableInfo<$MileageScalesTable, MileageScale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MileageScalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scaleTypeMeta = const VerificationMeta(
    'scaleType',
  );
  @override
  late final GeneratedColumn<String> scaleType = GeneratedColumn<String>(
    'scale_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fiscalYearMeta = const VerificationMeta(
    'fiscalYear',
  );
  @override
  late final GeneratedColumn<int> fiscalYear = GeneratedColumn<int>(
    'fiscal_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta(
    'effectiveFrom',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveFrom =
      GeneratedColumn<DateTime>(
        'effective_from',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _effectiveToMeta = const VerificationMeta(
    'effectiveTo',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveTo = GeneratedColumn<DateTime>(
    'effective_to',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vehicleCategoryMeta = const VerificationMeta(
    'vehicleCategory',
  );
  @override
  late final GeneratedColumn<String> vehicleCategory = GeneratedColumn<String>(
    'vehicle_category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _formulaTypeMeta = const VerificationMeta(
    'formulaType',
  );
  @override
  late final GeneratedColumn<String> formulaType = GeneratedColumn<String>(
    'formula_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _configurationJsonMeta = const VerificationMeta(
    'configurationJson',
  );
  @override
  late final GeneratedColumn<String> configurationJson =
      GeneratedColumn<String>(
        'configuration_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    scaleType,
    fiscalYear,
    effectiveFrom,
    effectiveTo,
    vehicleCategory,
    formulaType,
    configurationJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mileage_scales';
  @override
  VerificationContext validateIntegrity(
    Insertable<MileageScale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('scale_type')) {
      context.handle(
        _scaleTypeMeta,
        scaleType.isAcceptableOrUnknown(data['scale_type']!, _scaleTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_scaleTypeMeta);
    }
    if (data.containsKey('fiscal_year')) {
      context.handle(
        _fiscalYearMeta,
        fiscalYear.isAcceptableOrUnknown(data['fiscal_year']!, _fiscalYearMeta),
      );
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(
          data['effective_from']!,
          _effectiveFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('effective_to')) {
      context.handle(
        _effectiveToMeta,
        effectiveTo.isAcceptableOrUnknown(
          data['effective_to']!,
          _effectiveToMeta,
        ),
      );
    }
    if (data.containsKey('vehicle_category')) {
      context.handle(
        _vehicleCategoryMeta,
        vehicleCategory.isAcceptableOrUnknown(
          data['vehicle_category']!,
          _vehicleCategoryMeta,
        ),
      );
    }
    if (data.containsKey('formula_type')) {
      context.handle(
        _formulaTypeMeta,
        formulaType.isAcceptableOrUnknown(
          data['formula_type']!,
          _formulaTypeMeta,
        ),
      );
    }
    if (data.containsKey('configuration_json')) {
      context.handle(
        _configurationJsonMeta,
        configurationJson.isAcceptableOrUnknown(
          data['configuration_json']!,
          _configurationJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MileageScale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MileageScale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      scaleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_type'],
      )!,
      fiscalYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiscal_year'],
      ),
      effectiveFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_from'],
      )!,
      effectiveTo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_to'],
      ),
      vehicleCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_category'],
      ),
      formulaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}formula_type'],
      ),
      configurationJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}configuration_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MileageScalesTable createAlias(String alias) {
    return $MileageScalesTable(attachedDatabase, alias);
  }
}

class MileageScale extends DataClass implements Insertable<MileageScale> {
  final String id;
  final String name;
  final String scaleType;
  final int? fiscalYear;
  final DateTime effectiveFrom;
  final DateTime? effectiveTo;
  final String? vehicleCategory;
  final String? formulaType;
  final String configurationJson;
  final DateTime createdAt;
  const MileageScale({
    required this.id,
    required this.name,
    required this.scaleType,
    this.fiscalYear,
    required this.effectiveFrom,
    this.effectiveTo,
    this.vehicleCategory,
    this.formulaType,
    required this.configurationJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['scale_type'] = Variable<String>(scaleType);
    if (!nullToAbsent || fiscalYear != null) {
      map['fiscal_year'] = Variable<int>(fiscalYear);
    }
    map['effective_from'] = Variable<DateTime>(effectiveFrom);
    if (!nullToAbsent || effectiveTo != null) {
      map['effective_to'] = Variable<DateTime>(effectiveTo);
    }
    if (!nullToAbsent || vehicleCategory != null) {
      map['vehicle_category'] = Variable<String>(vehicleCategory);
    }
    if (!nullToAbsent || formulaType != null) {
      map['formula_type'] = Variable<String>(formulaType);
    }
    map['configuration_json'] = Variable<String>(configurationJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MileageScalesCompanion toCompanion(bool nullToAbsent) {
    return MileageScalesCompanion(
      id: Value(id),
      name: Value(name),
      scaleType: Value(scaleType),
      fiscalYear: fiscalYear == null && nullToAbsent
          ? const Value.absent()
          : Value(fiscalYear),
      effectiveFrom: Value(effectiveFrom),
      effectiveTo: effectiveTo == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveTo),
      vehicleCategory: vehicleCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleCategory),
      formulaType: formulaType == null && nullToAbsent
          ? const Value.absent()
          : Value(formulaType),
      configurationJson: Value(configurationJson),
      createdAt: Value(createdAt),
    );
  }

  factory MileageScale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MileageScale(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      scaleType: serializer.fromJson<String>(json['scaleType']),
      fiscalYear: serializer.fromJson<int?>(json['fiscalYear']),
      effectiveFrom: serializer.fromJson<DateTime>(json['effectiveFrom']),
      effectiveTo: serializer.fromJson<DateTime?>(json['effectiveTo']),
      vehicleCategory: serializer.fromJson<String?>(json['vehicleCategory']),
      formulaType: serializer.fromJson<String?>(json['formulaType']),
      configurationJson: serializer.fromJson<String>(json['configurationJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'scaleType': serializer.toJson<String>(scaleType),
      'fiscalYear': serializer.toJson<int?>(fiscalYear),
      'effectiveFrom': serializer.toJson<DateTime>(effectiveFrom),
      'effectiveTo': serializer.toJson<DateTime?>(effectiveTo),
      'vehicleCategory': serializer.toJson<String?>(vehicleCategory),
      'formulaType': serializer.toJson<String?>(formulaType),
      'configurationJson': serializer.toJson<String>(configurationJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MileageScale copyWith({
    String? id,
    String? name,
    String? scaleType,
    Value<int?> fiscalYear = const Value.absent(),
    DateTime? effectiveFrom,
    Value<DateTime?> effectiveTo = const Value.absent(),
    Value<String?> vehicleCategory = const Value.absent(),
    Value<String?> formulaType = const Value.absent(),
    String? configurationJson,
    DateTime? createdAt,
  }) => MileageScale(
    id: id ?? this.id,
    name: name ?? this.name,
    scaleType: scaleType ?? this.scaleType,
    fiscalYear: fiscalYear.present ? fiscalYear.value : this.fiscalYear,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    effectiveTo: effectiveTo.present ? effectiveTo.value : this.effectiveTo,
    vehicleCategory: vehicleCategory.present
        ? vehicleCategory.value
        : this.vehicleCategory,
    formulaType: formulaType.present ? formulaType.value : this.formulaType,
    configurationJson: configurationJson ?? this.configurationJson,
    createdAt: createdAt ?? this.createdAt,
  );
  MileageScale copyWithCompanion(MileageScalesCompanion data) {
    return MileageScale(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      scaleType: data.scaleType.present ? data.scaleType.value : this.scaleType,
      fiscalYear: data.fiscalYear.present
          ? data.fiscalYear.value
          : this.fiscalYear,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      effectiveTo: data.effectiveTo.present
          ? data.effectiveTo.value
          : this.effectiveTo,
      vehicleCategory: data.vehicleCategory.present
          ? data.vehicleCategory.value
          : this.vehicleCategory,
      formulaType: data.formulaType.present
          ? data.formulaType.value
          : this.formulaType,
      configurationJson: data.configurationJson.present
          ? data.configurationJson.value
          : this.configurationJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MileageScale(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scaleType: $scaleType, ')
          ..write('fiscalYear: $fiscalYear, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('vehicleCategory: $vehicleCategory, ')
          ..write('formulaType: $formulaType, ')
          ..write('configurationJson: $configurationJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    scaleType,
    fiscalYear,
    effectiveFrom,
    effectiveTo,
    vehicleCategory,
    formulaType,
    configurationJson,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MileageScale &&
          other.id == this.id &&
          other.name == this.name &&
          other.scaleType == this.scaleType &&
          other.fiscalYear == this.fiscalYear &&
          other.effectiveFrom == this.effectiveFrom &&
          other.effectiveTo == this.effectiveTo &&
          other.vehicleCategory == this.vehicleCategory &&
          other.formulaType == this.formulaType &&
          other.configurationJson == this.configurationJson &&
          other.createdAt == this.createdAt);
}

class MileageScalesCompanion extends UpdateCompanion<MileageScale> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> scaleType;
  final Value<int?> fiscalYear;
  final Value<DateTime> effectiveFrom;
  final Value<DateTime?> effectiveTo;
  final Value<String?> vehicleCategory;
  final Value<String?> formulaType;
  final Value<String> configurationJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MileageScalesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.scaleType = const Value.absent(),
    this.fiscalYear = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.effectiveTo = const Value.absent(),
    this.vehicleCategory = const Value.absent(),
    this.formulaType = const Value.absent(),
    this.configurationJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MileageScalesCompanion.insert({
    required String id,
    required String name,
    required String scaleType,
    this.fiscalYear = const Value.absent(),
    required DateTime effectiveFrom,
    this.effectiveTo = const Value.absent(),
    this.vehicleCategory = const Value.absent(),
    this.formulaType = const Value.absent(),
    this.configurationJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       scaleType = Value(scaleType),
       effectiveFrom = Value(effectiveFrom);
  static Insertable<MileageScale> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? scaleType,
    Expression<int>? fiscalYear,
    Expression<DateTime>? effectiveFrom,
    Expression<DateTime>? effectiveTo,
    Expression<String>? vehicleCategory,
    Expression<String>? formulaType,
    Expression<String>? configurationJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (scaleType != null) 'scale_type': scaleType,
      if (fiscalYear != null) 'fiscal_year': fiscalYear,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (effectiveTo != null) 'effective_to': effectiveTo,
      if (vehicleCategory != null) 'vehicle_category': vehicleCategory,
      if (formulaType != null) 'formula_type': formulaType,
      if (configurationJson != null) 'configuration_json': configurationJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MileageScalesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? scaleType,
    Value<int?>? fiscalYear,
    Value<DateTime>? effectiveFrom,
    Value<DateTime?>? effectiveTo,
    Value<String?>? vehicleCategory,
    Value<String?>? formulaType,
    Value<String>? configurationJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return MileageScalesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      scaleType: scaleType ?? this.scaleType,
      fiscalYear: fiscalYear ?? this.fiscalYear,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      effectiveTo: effectiveTo ?? this.effectiveTo,
      vehicleCategory: vehicleCategory ?? this.vehicleCategory,
      formulaType: formulaType ?? this.formulaType,
      configurationJson: configurationJson ?? this.configurationJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (scaleType.present) {
      map['scale_type'] = Variable<String>(scaleType.value);
    }
    if (fiscalYear.present) {
      map['fiscal_year'] = Variable<int>(fiscalYear.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<DateTime>(effectiveFrom.value);
    }
    if (effectiveTo.present) {
      map['effective_to'] = Variable<DateTime>(effectiveTo.value);
    }
    if (vehicleCategory.present) {
      map['vehicle_category'] = Variable<String>(vehicleCategory.value);
    }
    if (formulaType.present) {
      map['formula_type'] = Variable<String>(formulaType.value);
    }
    if (configurationJson.present) {
      map['configuration_json'] = Variable<String>(configurationJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MileageScalesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scaleType: $scaleType, ')
          ..write('fiscalYear: $fiscalYear, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('vehicleCategory: $vehicleCategory, ')
          ..write('formulaType: $formulaType, ')
          ..write('configurationJson: $configurationJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MileageScaleBracketsTable extends MileageScaleBrackets
    with TableInfo<$MileageScaleBracketsTable, MileageScaleBracket> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MileageScaleBracketsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scaleIdMeta = const VerificationMeta(
    'scaleId',
  );
  @override
  late final GeneratedColumn<String> scaleId = GeneratedColumn<String>(
    'scale_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mileage_scales (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lowerBoundMetersMeta = const VerificationMeta(
    'lowerBoundMeters',
  );
  @override
  late final GeneratedColumn<int> lowerBoundMeters = GeneratedColumn<int>(
    'lower_bound_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _upperBoundMetersMeta = const VerificationMeta(
    'upperBoundMeters',
  );
  @override
  late final GeneratedColumn<int> upperBoundMeters = GeneratedColumn<int>(
    'upper_bound_meters',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rateMicroEurosPerKmMeta =
      const VerificationMeta('rateMicroEurosPerKm');
  @override
  late final GeneratedColumn<int> rateMicroEurosPerKm = GeneratedColumn<int>(
    'rate_micro_euros_per_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fixedAmountCentsMeta = const VerificationMeta(
    'fixedAmountCents',
  );
  @override
  late final GeneratedColumn<int> fixedAmountCents = GeneratedColumn<int>(
    'fixed_amount_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _formulaMeta = const VerificationMeta(
    'formula',
  );
  @override
  late final GeneratedColumn<String> formula = GeneratedColumn<String>(
    'formula',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scaleId,
    lowerBoundMeters,
    upperBoundMeters,
    rateMicroEurosPerKm,
    fixedAmountCents,
    formula,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mileage_scale_brackets';
  @override
  VerificationContext validateIntegrity(
    Insertable<MileageScaleBracket> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scale_id')) {
      context.handle(
        _scaleIdMeta,
        scaleId.isAcceptableOrUnknown(data['scale_id']!, _scaleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scaleIdMeta);
    }
    if (data.containsKey('lower_bound_meters')) {
      context.handle(
        _lowerBoundMetersMeta,
        lowerBoundMeters.isAcceptableOrUnknown(
          data['lower_bound_meters']!,
          _lowerBoundMetersMeta,
        ),
      );
    }
    if (data.containsKey('upper_bound_meters')) {
      context.handle(
        _upperBoundMetersMeta,
        upperBoundMeters.isAcceptableOrUnknown(
          data['upper_bound_meters']!,
          _upperBoundMetersMeta,
        ),
      );
    }
    if (data.containsKey('rate_micro_euros_per_km')) {
      context.handle(
        _rateMicroEurosPerKmMeta,
        rateMicroEurosPerKm.isAcceptableOrUnknown(
          data['rate_micro_euros_per_km']!,
          _rateMicroEurosPerKmMeta,
        ),
      );
    }
    if (data.containsKey('fixed_amount_cents')) {
      context.handle(
        _fixedAmountCentsMeta,
        fixedAmountCents.isAcceptableOrUnknown(
          data['fixed_amount_cents']!,
          _fixedAmountCentsMeta,
        ),
      );
    }
    if (data.containsKey('formula')) {
      context.handle(
        _formulaMeta,
        formula.isAcceptableOrUnknown(data['formula']!, _formulaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MileageScaleBracket map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MileageScaleBracket(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_id'],
      )!,
      lowerBoundMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lower_bound_meters'],
      )!,
      upperBoundMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}upper_bound_meters'],
      ),
      rateMicroEurosPerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_micro_euros_per_km'],
      ),
      fixedAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_amount_cents'],
      ),
      formula: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}formula'],
      ),
    );
  }

  @override
  $MileageScaleBracketsTable createAlias(String alias) {
    return $MileageScaleBracketsTable(attachedDatabase, alias);
  }
}

class MileageScaleBracket extends DataClass
    implements Insertable<MileageScaleBracket> {
  final String id;
  final String scaleId;
  final int lowerBoundMeters;
  final int? upperBoundMeters;
  final int? rateMicroEurosPerKm;
  final int? fixedAmountCents;
  final String? formula;
  const MileageScaleBracket({
    required this.id,
    required this.scaleId,
    required this.lowerBoundMeters,
    this.upperBoundMeters,
    this.rateMicroEurosPerKm,
    this.fixedAmountCents,
    this.formula,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scale_id'] = Variable<String>(scaleId);
    map['lower_bound_meters'] = Variable<int>(lowerBoundMeters);
    if (!nullToAbsent || upperBoundMeters != null) {
      map['upper_bound_meters'] = Variable<int>(upperBoundMeters);
    }
    if (!nullToAbsent || rateMicroEurosPerKm != null) {
      map['rate_micro_euros_per_km'] = Variable<int>(rateMicroEurosPerKm);
    }
    if (!nullToAbsent || fixedAmountCents != null) {
      map['fixed_amount_cents'] = Variable<int>(fixedAmountCents);
    }
    if (!nullToAbsent || formula != null) {
      map['formula'] = Variable<String>(formula);
    }
    return map;
  }

  MileageScaleBracketsCompanion toCompanion(bool nullToAbsent) {
    return MileageScaleBracketsCompanion(
      id: Value(id),
      scaleId: Value(scaleId),
      lowerBoundMeters: Value(lowerBoundMeters),
      upperBoundMeters: upperBoundMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(upperBoundMeters),
      rateMicroEurosPerKm: rateMicroEurosPerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(rateMicroEurosPerKm),
      fixedAmountCents: fixedAmountCents == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedAmountCents),
      formula: formula == null && nullToAbsent
          ? const Value.absent()
          : Value(formula),
    );
  }

  factory MileageScaleBracket.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MileageScaleBracket(
      id: serializer.fromJson<String>(json['id']),
      scaleId: serializer.fromJson<String>(json['scaleId']),
      lowerBoundMeters: serializer.fromJson<int>(json['lowerBoundMeters']),
      upperBoundMeters: serializer.fromJson<int?>(json['upperBoundMeters']),
      rateMicroEurosPerKm: serializer.fromJson<int?>(
        json['rateMicroEurosPerKm'],
      ),
      fixedAmountCents: serializer.fromJson<int?>(json['fixedAmountCents']),
      formula: serializer.fromJson<String?>(json['formula']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scaleId': serializer.toJson<String>(scaleId),
      'lowerBoundMeters': serializer.toJson<int>(lowerBoundMeters),
      'upperBoundMeters': serializer.toJson<int?>(upperBoundMeters),
      'rateMicroEurosPerKm': serializer.toJson<int?>(rateMicroEurosPerKm),
      'fixedAmountCents': serializer.toJson<int?>(fixedAmountCents),
      'formula': serializer.toJson<String?>(formula),
    };
  }

  MileageScaleBracket copyWith({
    String? id,
    String? scaleId,
    int? lowerBoundMeters,
    Value<int?> upperBoundMeters = const Value.absent(),
    Value<int?> rateMicroEurosPerKm = const Value.absent(),
    Value<int?> fixedAmountCents = const Value.absent(),
    Value<String?> formula = const Value.absent(),
  }) => MileageScaleBracket(
    id: id ?? this.id,
    scaleId: scaleId ?? this.scaleId,
    lowerBoundMeters: lowerBoundMeters ?? this.lowerBoundMeters,
    upperBoundMeters: upperBoundMeters.present
        ? upperBoundMeters.value
        : this.upperBoundMeters,
    rateMicroEurosPerKm: rateMicroEurosPerKm.present
        ? rateMicroEurosPerKm.value
        : this.rateMicroEurosPerKm,
    fixedAmountCents: fixedAmountCents.present
        ? fixedAmountCents.value
        : this.fixedAmountCents,
    formula: formula.present ? formula.value : this.formula,
  );
  MileageScaleBracket copyWithCompanion(MileageScaleBracketsCompanion data) {
    return MileageScaleBracket(
      id: data.id.present ? data.id.value : this.id,
      scaleId: data.scaleId.present ? data.scaleId.value : this.scaleId,
      lowerBoundMeters: data.lowerBoundMeters.present
          ? data.lowerBoundMeters.value
          : this.lowerBoundMeters,
      upperBoundMeters: data.upperBoundMeters.present
          ? data.upperBoundMeters.value
          : this.upperBoundMeters,
      rateMicroEurosPerKm: data.rateMicroEurosPerKm.present
          ? data.rateMicroEurosPerKm.value
          : this.rateMicroEurosPerKm,
      fixedAmountCents: data.fixedAmountCents.present
          ? data.fixedAmountCents.value
          : this.fixedAmountCents,
      formula: data.formula.present ? data.formula.value : this.formula,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MileageScaleBracket(')
          ..write('id: $id, ')
          ..write('scaleId: $scaleId, ')
          ..write('lowerBoundMeters: $lowerBoundMeters, ')
          ..write('upperBoundMeters: $upperBoundMeters, ')
          ..write('rateMicroEurosPerKm: $rateMicroEurosPerKm, ')
          ..write('fixedAmountCents: $fixedAmountCents, ')
          ..write('formula: $formula')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scaleId,
    lowerBoundMeters,
    upperBoundMeters,
    rateMicroEurosPerKm,
    fixedAmountCents,
    formula,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MileageScaleBracket &&
          other.id == this.id &&
          other.scaleId == this.scaleId &&
          other.lowerBoundMeters == this.lowerBoundMeters &&
          other.upperBoundMeters == this.upperBoundMeters &&
          other.rateMicroEurosPerKm == this.rateMicroEurosPerKm &&
          other.fixedAmountCents == this.fixedAmountCents &&
          other.formula == this.formula);
}

class MileageScaleBracketsCompanion
    extends UpdateCompanion<MileageScaleBracket> {
  final Value<String> id;
  final Value<String> scaleId;
  final Value<int> lowerBoundMeters;
  final Value<int?> upperBoundMeters;
  final Value<int?> rateMicroEurosPerKm;
  final Value<int?> fixedAmountCents;
  final Value<String?> formula;
  final Value<int> rowid;
  const MileageScaleBracketsCompanion({
    this.id = const Value.absent(),
    this.scaleId = const Value.absent(),
    this.lowerBoundMeters = const Value.absent(),
    this.upperBoundMeters = const Value.absent(),
    this.rateMicroEurosPerKm = const Value.absent(),
    this.fixedAmountCents = const Value.absent(),
    this.formula = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MileageScaleBracketsCompanion.insert({
    required String id,
    required String scaleId,
    this.lowerBoundMeters = const Value.absent(),
    this.upperBoundMeters = const Value.absent(),
    this.rateMicroEurosPerKm = const Value.absent(),
    this.fixedAmountCents = const Value.absent(),
    this.formula = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scaleId = Value(scaleId);
  static Insertable<MileageScaleBracket> custom({
    Expression<String>? id,
    Expression<String>? scaleId,
    Expression<int>? lowerBoundMeters,
    Expression<int>? upperBoundMeters,
    Expression<int>? rateMicroEurosPerKm,
    Expression<int>? fixedAmountCents,
    Expression<String>? formula,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scaleId != null) 'scale_id': scaleId,
      if (lowerBoundMeters != null) 'lower_bound_meters': lowerBoundMeters,
      if (upperBoundMeters != null) 'upper_bound_meters': upperBoundMeters,
      if (rateMicroEurosPerKm != null)
        'rate_micro_euros_per_km': rateMicroEurosPerKm,
      if (fixedAmountCents != null) 'fixed_amount_cents': fixedAmountCents,
      if (formula != null) 'formula': formula,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MileageScaleBracketsCompanion copyWith({
    Value<String>? id,
    Value<String>? scaleId,
    Value<int>? lowerBoundMeters,
    Value<int?>? upperBoundMeters,
    Value<int?>? rateMicroEurosPerKm,
    Value<int?>? fixedAmountCents,
    Value<String?>? formula,
    Value<int>? rowid,
  }) {
    return MileageScaleBracketsCompanion(
      id: id ?? this.id,
      scaleId: scaleId ?? this.scaleId,
      lowerBoundMeters: lowerBoundMeters ?? this.lowerBoundMeters,
      upperBoundMeters: upperBoundMeters ?? this.upperBoundMeters,
      rateMicroEurosPerKm: rateMicroEurosPerKm ?? this.rateMicroEurosPerKm,
      fixedAmountCents: fixedAmountCents ?? this.fixedAmountCents,
      formula: formula ?? this.formula,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scaleId.present) {
      map['scale_id'] = Variable<String>(scaleId.value);
    }
    if (lowerBoundMeters.present) {
      map['lower_bound_meters'] = Variable<int>(lowerBoundMeters.value);
    }
    if (upperBoundMeters.present) {
      map['upper_bound_meters'] = Variable<int>(upperBoundMeters.value);
    }
    if (rateMicroEurosPerKm.present) {
      map['rate_micro_euros_per_km'] = Variable<int>(rateMicroEurosPerKm.value);
    }
    if (fixedAmountCents.present) {
      map['fixed_amount_cents'] = Variable<int>(fixedAmountCents.value);
    }
    if (formula.present) {
      map['formula'] = Variable<String>(formula.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MileageScaleBracketsCompanion(')
          ..write('id: $id, ')
          ..write('scaleId: $scaleId, ')
          ..write('lowerBoundMeters: $lowerBoundMeters, ')
          ..write('upperBoundMeters: $upperBoundMeters, ')
          ..write('rateMicroEurosPerKm: $rateMicroEurosPerKm, ')
          ..write('fixedAmountCents: $fixedAmountCents, ')
          ..write('formula: $formula, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TripsTable extends Trips with TableInfo<$TripsTable, Trip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _scaleIdMeta = const VerificationMeta(
    'scaleId',
  );
  @override
  late final GeneratedColumn<String> scaleId = GeneratedColumn<String>(
    'scale_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mileage_scales (id)',
    ),
  );
  static const VerificationMeta _tripDateMeta = const VerificationMeta(
    'tripDate',
  );
  @override
  late final GeneratedColumn<DateTime> tripDate = GeneratedColumn<DateTime>(
    'trip_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _departureMeta = const VerificationMeta(
    'departure',
  );
  @override
  late final GeneratedColumn<String> departure = GeneratedColumn<String>(
    'departure',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationMeta = const VerificationMeta(
    'destination',
  );
  @override
  late final GeneratedColumn<String> destination = GeneratedColumn<String>(
    'destination',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripTypeMeta = const VerificationMeta(
    'tripType',
  );
  @override
  late final GeneratedColumn<String> tripType = GeneratedColumn<String>(
    'trip_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('professional'),
  );
  static const VerificationMeta _roadTypeMeta = const VerificationMeta(
    'roadType',
  );
  @override
  late final GeneratedColumn<String> roadType = GeneratedColumn<String>(
    'road_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('road'),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('completed'),
  );
  static const VerificationMeta _mileageAmountCentsMeta =
      const VerificationMeta('mileageAmountCents');
  @override
  late final GeneratedColumn<int> mileageAmountCents = GeneratedColumn<int>(
    'mileage_amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _reimbursedAmountCentsMeta =
      const VerificationMeta('reimbursedAmountCents');
  @override
  late final GeneratedColumn<int> reimbursedAmountCents = GeneratedColumn<int>(
    'reimbursed_amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _scaleSnapshotJsonMeta = const VerificationMeta(
    'scaleSnapshotJson',
  );
  @override
  late final GeneratedColumn<String> scaleSnapshotJson =
      GeneratedColumn<String>(
        'scale_snapshot_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    scaleId,
    tripDate,
    departure,
    destination,
    distanceMeters,
    tripType,
    roadType,
    category,
    status,
    mileageAmountCents,
    reimbursedAmountCents,
    scaleSnapshotJson,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<Trip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('scale_id')) {
      context.handle(
        _scaleIdMeta,
        scaleId.isAcceptableOrUnknown(data['scale_id']!, _scaleIdMeta),
      );
    }
    if (data.containsKey('trip_date')) {
      context.handle(
        _tripDateMeta,
        tripDate.isAcceptableOrUnknown(data['trip_date']!, _tripDateMeta),
      );
    } else if (isInserting) {
      context.missing(_tripDateMeta);
    }
    if (data.containsKey('departure')) {
      context.handle(
        _departureMeta,
        departure.isAcceptableOrUnknown(data['departure']!, _departureMeta),
      );
    }
    if (data.containsKey('destination')) {
      context.handle(
        _destinationMeta,
        destination.isAcceptableOrUnknown(
          data['destination']!,
          _destinationMeta,
        ),
      );
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('trip_type')) {
      context.handle(
        _tripTypeMeta,
        tripType.isAcceptableOrUnknown(data['trip_type']!, _tripTypeMeta),
      );
    }
    if (data.containsKey('road_type')) {
      context.handle(
        _roadTypeMeta,
        roadType.isAcceptableOrUnknown(data['road_type']!, _roadTypeMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('mileage_amount_cents')) {
      context.handle(
        _mileageAmountCentsMeta,
        mileageAmountCents.isAcceptableOrUnknown(
          data['mileage_amount_cents']!,
          _mileageAmountCentsMeta,
        ),
      );
    }
    if (data.containsKey('reimbursed_amount_cents')) {
      context.handle(
        _reimbursedAmountCentsMeta,
        reimbursedAmountCents.isAcceptableOrUnknown(
          data['reimbursed_amount_cents']!,
          _reimbursedAmountCentsMeta,
        ),
      );
    }
    if (data.containsKey('scale_snapshot_json')) {
      context.handle(
        _scaleSnapshotJsonMeta,
        scaleSnapshotJson.isAcceptableOrUnknown(
          data['scale_snapshot_json']!,
          _scaleSnapshotJsonMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Trip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Trip(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      scaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_id'],
      ),
      tripDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}trip_date'],
      )!,
      departure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}departure'],
      ),
      destination: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination'],
      ),
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      )!,
      tripType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_type'],
      )!,
      roadType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}road_type'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      mileageAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mileage_amount_cents'],
      )!,
      reimbursedAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reimbursed_amount_cents'],
      )!,
      scaleSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_snapshot_json'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TripsTable createAlias(String alias) {
    return $TripsTable(attachedDatabase, alias);
  }
}

class Trip extends DataClass implements Insertable<Trip> {
  final String id;
  final String vehicleId;
  final String? scaleId;
  final DateTime tripDate;
  final String? departure;
  final String? destination;
  final int distanceMeters;
  final String tripType;
  final String roadType;
  final String category;
  final String status;
  final int mileageAmountCents;
  final int reimbursedAmountCents;
  final String scaleSnapshotJson;
  final String? notes;
  final DateTime createdAt;
  const Trip({
    required this.id,
    required this.vehicleId,
    this.scaleId,
    required this.tripDate,
    this.departure,
    this.destination,
    required this.distanceMeters,
    required this.tripType,
    required this.roadType,
    required this.category,
    required this.status,
    required this.mileageAmountCents,
    required this.reimbursedAmountCents,
    required this.scaleSnapshotJson,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || scaleId != null) {
      map['scale_id'] = Variable<String>(scaleId);
    }
    map['trip_date'] = Variable<DateTime>(tripDate);
    if (!nullToAbsent || departure != null) {
      map['departure'] = Variable<String>(departure);
    }
    if (!nullToAbsent || destination != null) {
      map['destination'] = Variable<String>(destination);
    }
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['trip_type'] = Variable<String>(tripType);
    map['road_type'] = Variable<String>(roadType);
    map['category'] = Variable<String>(category);
    map['status'] = Variable<String>(status);
    map['mileage_amount_cents'] = Variable<int>(mileageAmountCents);
    map['reimbursed_amount_cents'] = Variable<int>(reimbursedAmountCents);
    map['scale_snapshot_json'] = Variable<String>(scaleSnapshotJson);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TripsCompanion toCompanion(bool nullToAbsent) {
    return TripsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      scaleId: scaleId == null && nullToAbsent
          ? const Value.absent()
          : Value(scaleId),
      tripDate: Value(tripDate),
      departure: departure == null && nullToAbsent
          ? const Value.absent()
          : Value(departure),
      destination: destination == null && nullToAbsent
          ? const Value.absent()
          : Value(destination),
      distanceMeters: Value(distanceMeters),
      tripType: Value(tripType),
      roadType: Value(roadType),
      category: Value(category),
      status: Value(status),
      mileageAmountCents: Value(mileageAmountCents),
      reimbursedAmountCents: Value(reimbursedAmountCents),
      scaleSnapshotJson: Value(scaleSnapshotJson),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Trip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Trip(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      scaleId: serializer.fromJson<String?>(json['scaleId']),
      tripDate: serializer.fromJson<DateTime>(json['tripDate']),
      departure: serializer.fromJson<String?>(json['departure']),
      destination: serializer.fromJson<String?>(json['destination']),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      tripType: serializer.fromJson<String>(json['tripType']),
      roadType: serializer.fromJson<String>(json['roadType']),
      category: serializer.fromJson<String>(json['category']),
      status: serializer.fromJson<String>(json['status']),
      mileageAmountCents: serializer.fromJson<int>(json['mileageAmountCents']),
      reimbursedAmountCents: serializer.fromJson<int>(
        json['reimbursedAmountCents'],
      ),
      scaleSnapshotJson: serializer.fromJson<String>(json['scaleSnapshotJson']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'scaleId': serializer.toJson<String?>(scaleId),
      'tripDate': serializer.toJson<DateTime>(tripDate),
      'departure': serializer.toJson<String?>(departure),
      'destination': serializer.toJson<String?>(destination),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'tripType': serializer.toJson<String>(tripType),
      'roadType': serializer.toJson<String>(roadType),
      'category': serializer.toJson<String>(category),
      'status': serializer.toJson<String>(status),
      'mileageAmountCents': serializer.toJson<int>(mileageAmountCents),
      'reimbursedAmountCents': serializer.toJson<int>(reimbursedAmountCents),
      'scaleSnapshotJson': serializer.toJson<String>(scaleSnapshotJson),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Trip copyWith({
    String? id,
    String? vehicleId,
    Value<String?> scaleId = const Value.absent(),
    DateTime? tripDate,
    Value<String?> departure = const Value.absent(),
    Value<String?> destination = const Value.absent(),
    int? distanceMeters,
    String? tripType,
    String? roadType,
    String? category,
    String? status,
    int? mileageAmountCents,
    int? reimbursedAmountCents,
    String? scaleSnapshotJson,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Trip(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    scaleId: scaleId.present ? scaleId.value : this.scaleId,
    tripDate: tripDate ?? this.tripDate,
    departure: departure.present ? departure.value : this.departure,
    destination: destination.present ? destination.value : this.destination,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    tripType: tripType ?? this.tripType,
    roadType: roadType ?? this.roadType,
    category: category ?? this.category,
    status: status ?? this.status,
    mileageAmountCents: mileageAmountCents ?? this.mileageAmountCents,
    reimbursedAmountCents: reimbursedAmountCents ?? this.reimbursedAmountCents,
    scaleSnapshotJson: scaleSnapshotJson ?? this.scaleSnapshotJson,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Trip copyWithCompanion(TripsCompanion data) {
    return Trip(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      scaleId: data.scaleId.present ? data.scaleId.value : this.scaleId,
      tripDate: data.tripDate.present ? data.tripDate.value : this.tripDate,
      departure: data.departure.present ? data.departure.value : this.departure,
      destination: data.destination.present
          ? data.destination.value
          : this.destination,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      tripType: data.tripType.present ? data.tripType.value : this.tripType,
      roadType: data.roadType.present ? data.roadType.value : this.roadType,
      category: data.category.present ? data.category.value : this.category,
      status: data.status.present ? data.status.value : this.status,
      mileageAmountCents: data.mileageAmountCents.present
          ? data.mileageAmountCents.value
          : this.mileageAmountCents,
      reimbursedAmountCents: data.reimbursedAmountCents.present
          ? data.reimbursedAmountCents.value
          : this.reimbursedAmountCents,
      scaleSnapshotJson: data.scaleSnapshotJson.present
          ? data.scaleSnapshotJson.value
          : this.scaleSnapshotJson,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Trip(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('scaleId: $scaleId, ')
          ..write('tripDate: $tripDate, ')
          ..write('departure: $departure, ')
          ..write('destination: $destination, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('tripType: $tripType, ')
          ..write('roadType: $roadType, ')
          ..write('category: $category, ')
          ..write('status: $status, ')
          ..write('mileageAmountCents: $mileageAmountCents, ')
          ..write('reimbursedAmountCents: $reimbursedAmountCents, ')
          ..write('scaleSnapshotJson: $scaleSnapshotJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    scaleId,
    tripDate,
    departure,
    destination,
    distanceMeters,
    tripType,
    roadType,
    category,
    status,
    mileageAmountCents,
    reimbursedAmountCents,
    scaleSnapshotJson,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Trip &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.scaleId == this.scaleId &&
          other.tripDate == this.tripDate &&
          other.departure == this.departure &&
          other.destination == this.destination &&
          other.distanceMeters == this.distanceMeters &&
          other.tripType == this.tripType &&
          other.roadType == this.roadType &&
          other.category == this.category &&
          other.status == this.status &&
          other.mileageAmountCents == this.mileageAmountCents &&
          other.reimbursedAmountCents == this.reimbursedAmountCents &&
          other.scaleSnapshotJson == this.scaleSnapshotJson &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class TripsCompanion extends UpdateCompanion<Trip> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> scaleId;
  final Value<DateTime> tripDate;
  final Value<String?> departure;
  final Value<String?> destination;
  final Value<int> distanceMeters;
  final Value<String> tripType;
  final Value<String> roadType;
  final Value<String> category;
  final Value<String> status;
  final Value<int> mileageAmountCents;
  final Value<int> reimbursedAmountCents;
  final Value<String> scaleSnapshotJson;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TripsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.scaleId = const Value.absent(),
    this.tripDate = const Value.absent(),
    this.departure = const Value.absent(),
    this.destination = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.tripType = const Value.absent(),
    this.roadType = const Value.absent(),
    this.category = const Value.absent(),
    this.status = const Value.absent(),
    this.mileageAmountCents = const Value.absent(),
    this.reimbursedAmountCents = const Value.absent(),
    this.scaleSnapshotJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripsCompanion.insert({
    required String id,
    required String vehicleId,
    this.scaleId = const Value.absent(),
    required DateTime tripDate,
    this.departure = const Value.absent(),
    this.destination = const Value.absent(),
    required int distanceMeters,
    this.tripType = const Value.absent(),
    this.roadType = const Value.absent(),
    this.category = const Value.absent(),
    this.status = const Value.absent(),
    this.mileageAmountCents = const Value.absent(),
    this.reimbursedAmountCents = const Value.absent(),
    this.scaleSnapshotJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       tripDate = Value(tripDate),
       distanceMeters = Value(distanceMeters);
  static Insertable<Trip> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? scaleId,
    Expression<DateTime>? tripDate,
    Expression<String>? departure,
    Expression<String>? destination,
    Expression<int>? distanceMeters,
    Expression<String>? tripType,
    Expression<String>? roadType,
    Expression<String>? category,
    Expression<String>? status,
    Expression<int>? mileageAmountCents,
    Expression<int>? reimbursedAmountCents,
    Expression<String>? scaleSnapshotJson,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (scaleId != null) 'scale_id': scaleId,
      if (tripDate != null) 'trip_date': tripDate,
      if (departure != null) 'departure': departure,
      if (destination != null) 'destination': destination,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (tripType != null) 'trip_type': tripType,
      if (roadType != null) 'road_type': roadType,
      if (category != null) 'category': category,
      if (status != null) 'status': status,
      if (mileageAmountCents != null)
        'mileage_amount_cents': mileageAmountCents,
      if (reimbursedAmountCents != null)
        'reimbursed_amount_cents': reimbursedAmountCents,
      if (scaleSnapshotJson != null) 'scale_snapshot_json': scaleSnapshotJson,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? scaleId,
    Value<DateTime>? tripDate,
    Value<String?>? departure,
    Value<String?>? destination,
    Value<int>? distanceMeters,
    Value<String>? tripType,
    Value<String>? roadType,
    Value<String>? category,
    Value<String>? status,
    Value<int>? mileageAmountCents,
    Value<int>? reimbursedAmountCents,
    Value<String>? scaleSnapshotJson,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return TripsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      scaleId: scaleId ?? this.scaleId,
      tripDate: tripDate ?? this.tripDate,
      departure: departure ?? this.departure,
      destination: destination ?? this.destination,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      tripType: tripType ?? this.tripType,
      roadType: roadType ?? this.roadType,
      category: category ?? this.category,
      status: status ?? this.status,
      mileageAmountCents: mileageAmountCents ?? this.mileageAmountCents,
      reimbursedAmountCents:
          reimbursedAmountCents ?? this.reimbursedAmountCents,
      scaleSnapshotJson: scaleSnapshotJson ?? this.scaleSnapshotJson,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (scaleId.present) {
      map['scale_id'] = Variable<String>(scaleId.value);
    }
    if (tripDate.present) {
      map['trip_date'] = Variable<DateTime>(tripDate.value);
    }
    if (departure.present) {
      map['departure'] = Variable<String>(departure.value);
    }
    if (destination.present) {
      map['destination'] = Variable<String>(destination.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (tripType.present) {
      map['trip_type'] = Variable<String>(tripType.value);
    }
    if (roadType.present) {
      map['road_type'] = Variable<String>(roadType.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (mileageAmountCents.present) {
      map['mileage_amount_cents'] = Variable<int>(mileageAmountCents.value);
    }
    if (reimbursedAmountCents.present) {
      map['reimbursed_amount_cents'] = Variable<int>(
        reimbursedAmountCents.value,
      );
    }
    if (scaleSnapshotJson.present) {
      map['scale_snapshot_json'] = Variable<String>(scaleSnapshotJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('scaleId: $scaleId, ')
          ..write('tripDate: $tripDate, ')
          ..write('departure: $departure, ')
          ..write('destination: $destination, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('tripType: $tripType, ')
          ..write('roadType: $roadType, ')
          ..write('category: $category, ')
          ..write('status: $status, ')
          ..write('mileageAmountCents: $mileageAmountCents, ')
          ..write('reimbursedAmountCents: $reimbursedAmountCents, ')
          ..write('scaleSnapshotJson: $scaleSnapshotJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OperatorsTable extends Operators
    with TableInfo<$OperatorsTable, Operator> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperatorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    website,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operators';
  @override
  VerificationContext validateIntegrity(
    Insertable<Operator> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Operator map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Operator(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $OperatorsTable createAlias(String alias) {
    return $OperatorsTable(attachedDatabase, alias);
  }
}

class Operator extends DataClass implements Insertable<Operator> {
  final String id;
  final String name;
  final String? category;
  final String? website;
  final String? notes;
  final DateTime createdAt;
  const Operator({
    required this.id,
    required this.name,
    this.category,
    this.website,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || website != null) {
      map['website'] = Variable<String>(website);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  OperatorsCompanion toCompanion(bool nullToAbsent) {
    return OperatorsCompanion(
      id: Value(id),
      name: Value(name),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      website: website == null && nullToAbsent
          ? const Value.absent()
          : Value(website),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Operator.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Operator(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String?>(json['category']),
      website: serializer.fromJson<String?>(json['website']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String?>(category),
      'website': serializer.toJson<String?>(website),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Operator copyWith({
    String? id,
    String? name,
    Value<String?> category = const Value.absent(),
    Value<String?> website = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Operator(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category.present ? category.value : this.category,
    website: website.present ? website.value : this.website,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Operator copyWithCompanion(OperatorsCompanion data) {
    return Operator(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      website: data.website.present ? data.website.value : this.website,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Operator(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('website: $website, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, category, website, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Operator &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.website == this.website &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class OperatorsCompanion extends UpdateCompanion<Operator> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> category;
  final Value<String?> website;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const OperatorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.website = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperatorsCompanion.insert({
    required String id,
    required String name,
    this.category = const Value.absent(),
    this.website = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Operator> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? website,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (website != null) 'website': website,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperatorsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? category,
    Value<String?>? website,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return OperatorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      website: website ?? this.website,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperatorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('website: $website, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StationsTable extends Stations with TableInfo<$StationsTable, Station> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operatorIdMeta = const VerificationMeta(
    'operatorId',
  );
  @override
  late final GeneratedColumn<String> operatorId = GeneratedColumn<String>(
    'operator_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES operators (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stationTypeMeta = const VerificationMeta(
    'stationType',
  );
  @override
  late final GeneratedColumn<String> stationType = GeneratedColumn<String>(
    'station_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyTypesMeta = const VerificationMeta(
    'energyTypes',
  );
  @override
  late final GeneratedColumn<String> energyTypes = GeneratedColumn<String>(
    'energy_types',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    operatorId,
    name,
    address,
    latitude,
    longitude,
    stationType,
    energyTypes,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Station> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('operator_id')) {
      context.handle(
        _operatorIdMeta,
        operatorId.isAcceptableOrUnknown(data['operator_id']!, _operatorIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('station_type')) {
      context.handle(
        _stationTypeMeta,
        stationType.isAcceptableOrUnknown(
          data['station_type']!,
          _stationTypeMeta,
        ),
      );
    }
    if (data.containsKey('energy_types')) {
      context.handle(
        _energyTypesMeta,
        energyTypes.isAcceptableOrUnknown(
          data['energy_types']!,
          _energyTypesMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Station map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Station(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      stationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_type'],
      ),
      energyTypes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_types'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StationsTable createAlias(String alias) {
    return $StationsTable(attachedDatabase, alias);
  }
}

class Station extends DataClass implements Insertable<Station> {
  final String id;
  final String? operatorId;
  final String name;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? stationType;
  final String energyTypes;
  final String? notes;
  final DateTime createdAt;
  const Station({
    required this.id,
    this.operatorId,
    required this.name,
    this.address,
    this.latitude,
    this.longitude,
    this.stationType,
    required this.energyTypes,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || operatorId != null) {
      map['operator_id'] = Variable<String>(operatorId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || stationType != null) {
      map['station_type'] = Variable<String>(stationType);
    }
    map['energy_types'] = Variable<String>(energyTypes);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StationsCompanion toCompanion(bool nullToAbsent) {
    return StationsCompanion(
      id: Value(id),
      operatorId: operatorId == null && nullToAbsent
          ? const Value.absent()
          : Value(operatorId),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      stationType: stationType == null && nullToAbsent
          ? const Value.absent()
          : Value(stationType),
      energyTypes: Value(energyTypes),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Station.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Station(
      id: serializer.fromJson<String>(json['id']),
      operatorId: serializer.fromJson<String?>(json['operatorId']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      stationType: serializer.fromJson<String?>(json['stationType']),
      energyTypes: serializer.fromJson<String>(json['energyTypes']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operatorId': serializer.toJson<String?>(operatorId),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'stationType': serializer.toJson<String?>(stationType),
      'energyTypes': serializer.toJson<String>(energyTypes),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Station copyWith({
    String? id,
    Value<String?> operatorId = const Value.absent(),
    String? name,
    Value<String?> address = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> stationType = const Value.absent(),
    String? energyTypes,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Station(
    id: id ?? this.id,
    operatorId: operatorId.present ? operatorId.value : this.operatorId,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    stationType: stationType.present ? stationType.value : this.stationType,
    energyTypes: energyTypes ?? this.energyTypes,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Station copyWithCompanion(StationsCompanion data) {
    return Station(
      id: data.id.present ? data.id.value : this.id,
      operatorId: data.operatorId.present
          ? data.operatorId.value
          : this.operatorId,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      stationType: data.stationType.present
          ? data.stationType.value
          : this.stationType,
      energyTypes: data.energyTypes.present
          ? data.energyTypes.value
          : this.energyTypes,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Station(')
          ..write('id: $id, ')
          ..write('operatorId: $operatorId, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('stationType: $stationType, ')
          ..write('energyTypes: $energyTypes, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operatorId,
    name,
    address,
    latitude,
    longitude,
    stationType,
    energyTypes,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Station &&
          other.id == this.id &&
          other.operatorId == this.operatorId &&
          other.name == this.name &&
          other.address == this.address &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.stationType == this.stationType &&
          other.energyTypes == this.energyTypes &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class StationsCompanion extends UpdateCompanion<Station> {
  final Value<String> id;
  final Value<String?> operatorId;
  final Value<String> name;
  final Value<String?> address;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> stationType;
  final Value<String> energyTypes;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StationsCompanion({
    this.id = const Value.absent(),
    this.operatorId = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.stationType = const Value.absent(),
    this.energyTypes = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StationsCompanion.insert({
    required String id,
    this.operatorId = const Value.absent(),
    required String name,
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.stationType = const Value.absent(),
    this.energyTypes = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Station> custom({
    Expression<String>? id,
    Expression<String>? operatorId,
    Expression<String>? name,
    Expression<String>? address,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? stationType,
    Expression<String>? energyTypes,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operatorId != null) 'operator_id': operatorId,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (stationType != null) 'station_type': stationType,
      if (energyTypes != null) 'energy_types': energyTypes,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StationsCompanion copyWith({
    Value<String>? id,
    Value<String?>? operatorId,
    Value<String>? name,
    Value<String?>? address,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? stationType,
    Value<String>? energyTypes,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return StationsCompanion(
      id: id ?? this.id,
      operatorId: operatorId ?? this.operatorId,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      stationType: stationType ?? this.stationType,
      energyTypes: energyTypes ?? this.energyTypes,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (operatorId.present) {
      map['operator_id'] = Variable<String>(operatorId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (stationType.present) {
      map['station_type'] = Variable<String>(stationType.value);
    }
    if (energyTypes.present) {
      map['energy_types'] = Variable<String>(energyTypes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StationsCompanion(')
          ..write('id: $id, ')
          ..write('operatorId: $operatorId, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('stationType: $stationType, ')
          ..write('energyTypes: $energyTypes, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TariffsTable extends Tariffs with TableInfo<$TariffsTable, Tariff> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TariffsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stationIdMeta = const VerificationMeta(
    'stationId',
  );
  @override
  late final GeneratedColumn<String> stationId = GeneratedColumn<String>(
    'station_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES stations (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _energyTypeMeta = const VerificationMeta(
    'energyType',
  );
  @override
  late final GeneratedColumn<String> energyType = GeneratedColumn<String>(
    'energy_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMicroEurosPerUnitMeta =
      const VerificationMeta('priceMicroEurosPerUnit');
  @override
  late final GeneratedColumn<int> priceMicroEurosPerUnit = GeneratedColumn<int>(
    'price_micro_euros_per_unit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionFeeCentsMeta = const VerificationMeta(
    'sessionFeeCents',
  );
  @override
  late final GeneratedColumn<int> sessionFeeCents = GeneratedColumn<int>(
    'session_fee_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pricePerMinuteMicroEurosMeta =
      const VerificationMeta('pricePerMinuteMicroEuros');
  @override
  late final GeneratedColumn<int> pricePerMinuteMicroEuros =
      GeneratedColumn<int>(
        'price_per_minute_micro_euros',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _occupancyFeeCentsMeta = const VerificationMeta(
    'occupancyFeeCents',
  );
  @override
  late final GeneratedColumn<int> occupancyFeeCents = GeneratedColumn<int>(
    'occupancy_fee_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subscriptionFeeCentsMeta =
      const VerificationMeta('subscriptionFeeCents');
  @override
  late final GeneratedColumn<int> subscriptionFeeCents = GeneratedColumn<int>(
    'subscription_fee_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountPermilleMeta = const VerificationMeta(
    'discountPermille',
  );
  @override
  late final GeneratedColumn<int> discountPermille = GeneratedColumn<int>(
    'discount_permille',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _validFromMeta = const VerificationMeta(
    'validFrom',
  );
  @override
  late final GeneratedColumn<DateTime> validFrom = GeneratedColumn<DateTime>(
    'valid_from',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validToMeta = const VerificationMeta(
    'validTo',
  );
  @override
  late final GeneratedColumn<DateTime> validTo = GeneratedColumn<DateTime>(
    'valid_to',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _collectedAtMeta = const VerificationMeta(
    'collectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> collectedAt = GeneratedColumn<DateTime>(
    'collected_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifiedAtMeta = const VerificationMeta(
    'verifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> verifiedAt = GeneratedColumn<DateTime>(
    'verified_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('unverified'),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    stationId,
    energyType,
    priceMicroEurosPerUnit,
    sessionFeeCents,
    pricePerMinuteMicroEuros,
    occupancyFeeCents,
    subscriptionFeeCents,
    discountPermille,
    validFrom,
    validTo,
    collectedAt,
    verifiedAt,
    source,
    verificationStatus,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tariffs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tariff> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('station_id')) {
      context.handle(
        _stationIdMeta,
        stationId.isAcceptableOrUnknown(data['station_id']!, _stationIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stationIdMeta);
    }
    if (data.containsKey('energy_type')) {
      context.handle(
        _energyTypeMeta,
        energyType.isAcceptableOrUnknown(data['energy_type']!, _energyTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_energyTypeMeta);
    }
    if (data.containsKey('price_micro_euros_per_unit')) {
      context.handle(
        _priceMicroEurosPerUnitMeta,
        priceMicroEurosPerUnit.isAcceptableOrUnknown(
          data['price_micro_euros_per_unit']!,
          _priceMicroEurosPerUnitMeta,
        ),
      );
    }
    if (data.containsKey('session_fee_cents')) {
      context.handle(
        _sessionFeeCentsMeta,
        sessionFeeCents.isAcceptableOrUnknown(
          data['session_fee_cents']!,
          _sessionFeeCentsMeta,
        ),
      );
    }
    if (data.containsKey('price_per_minute_micro_euros')) {
      context.handle(
        _pricePerMinuteMicroEurosMeta,
        pricePerMinuteMicroEuros.isAcceptableOrUnknown(
          data['price_per_minute_micro_euros']!,
          _pricePerMinuteMicroEurosMeta,
        ),
      );
    }
    if (data.containsKey('occupancy_fee_cents')) {
      context.handle(
        _occupancyFeeCentsMeta,
        occupancyFeeCents.isAcceptableOrUnknown(
          data['occupancy_fee_cents']!,
          _occupancyFeeCentsMeta,
        ),
      );
    }
    if (data.containsKey('subscription_fee_cents')) {
      context.handle(
        _subscriptionFeeCentsMeta,
        subscriptionFeeCents.isAcceptableOrUnknown(
          data['subscription_fee_cents']!,
          _subscriptionFeeCentsMeta,
        ),
      );
    }
    if (data.containsKey('discount_permille')) {
      context.handle(
        _discountPermilleMeta,
        discountPermille.isAcceptableOrUnknown(
          data['discount_permille']!,
          _discountPermilleMeta,
        ),
      );
    }
    if (data.containsKey('valid_from')) {
      context.handle(
        _validFromMeta,
        validFrom.isAcceptableOrUnknown(data['valid_from']!, _validFromMeta),
      );
    } else if (isInserting) {
      context.missing(_validFromMeta);
    }
    if (data.containsKey('valid_to')) {
      context.handle(
        _validToMeta,
        validTo.isAcceptableOrUnknown(data['valid_to']!, _validToMeta),
      );
    }
    if (data.containsKey('collected_at')) {
      context.handle(
        _collectedAtMeta,
        collectedAt.isAcceptableOrUnknown(
          data['collected_at']!,
          _collectedAtMeta,
        ),
      );
    }
    if (data.containsKey('verified_at')) {
      context.handle(
        _verifiedAtMeta,
        verifiedAt.isAcceptableOrUnknown(data['verified_at']!, _verifiedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tariff map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tariff(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      stationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_id'],
      )!,
      energyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_type'],
      )!,
      priceMicroEurosPerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_micro_euros_per_unit'],
      ),
      sessionFeeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_fee_cents'],
      )!,
      pricePerMinuteMicroEuros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_per_minute_micro_euros'],
      ),
      occupancyFeeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occupancy_fee_cents'],
      ),
      subscriptionFeeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subscription_fee_cents'],
      ),
      discountPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_permille'],
      ),
      validFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}valid_from'],
      )!,
      validTo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}valid_to'],
      ),
      collectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}collected_at'],
      ),
      verifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verified_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TariffsTable createAlias(String alias) {
    return $TariffsTable(attachedDatabase, alias);
  }
}

class Tariff extends DataClass implements Insertable<Tariff> {
  final String id;
  final String stationId;
  final String energyType;
  final int? priceMicroEurosPerUnit;
  final int sessionFeeCents;
  final int? pricePerMinuteMicroEuros;
  final int? occupancyFeeCents;
  final int? subscriptionFeeCents;
  final int? discountPermille;
  final DateTime validFrom;
  final DateTime? validTo;
  final DateTime? collectedAt;
  final DateTime? verifiedAt;
  final String source;
  final String verificationStatus;
  final DateTime createdAt;
  const Tariff({
    required this.id,
    required this.stationId,
    required this.energyType,
    this.priceMicroEurosPerUnit,
    required this.sessionFeeCents,
    this.pricePerMinuteMicroEuros,
    this.occupancyFeeCents,
    this.subscriptionFeeCents,
    this.discountPermille,
    required this.validFrom,
    this.validTo,
    this.collectedAt,
    this.verifiedAt,
    required this.source,
    required this.verificationStatus,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['station_id'] = Variable<String>(stationId);
    map['energy_type'] = Variable<String>(energyType);
    if (!nullToAbsent || priceMicroEurosPerUnit != null) {
      map['price_micro_euros_per_unit'] = Variable<int>(priceMicroEurosPerUnit);
    }
    map['session_fee_cents'] = Variable<int>(sessionFeeCents);
    if (!nullToAbsent || pricePerMinuteMicroEuros != null) {
      map['price_per_minute_micro_euros'] = Variable<int>(
        pricePerMinuteMicroEuros,
      );
    }
    if (!nullToAbsent || occupancyFeeCents != null) {
      map['occupancy_fee_cents'] = Variable<int>(occupancyFeeCents);
    }
    if (!nullToAbsent || subscriptionFeeCents != null) {
      map['subscription_fee_cents'] = Variable<int>(subscriptionFeeCents);
    }
    if (!nullToAbsent || discountPermille != null) {
      map['discount_permille'] = Variable<int>(discountPermille);
    }
    map['valid_from'] = Variable<DateTime>(validFrom);
    if (!nullToAbsent || validTo != null) {
      map['valid_to'] = Variable<DateTime>(validTo);
    }
    if (!nullToAbsent || collectedAt != null) {
      map['collected_at'] = Variable<DateTime>(collectedAt);
    }
    if (!nullToAbsent || verifiedAt != null) {
      map['verified_at'] = Variable<DateTime>(verifiedAt);
    }
    map['source'] = Variable<String>(source);
    map['verification_status'] = Variable<String>(verificationStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TariffsCompanion toCompanion(bool nullToAbsent) {
    return TariffsCompanion(
      id: Value(id),
      stationId: Value(stationId),
      energyType: Value(energyType),
      priceMicroEurosPerUnit: priceMicroEurosPerUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(priceMicroEurosPerUnit),
      sessionFeeCents: Value(sessionFeeCents),
      pricePerMinuteMicroEuros: pricePerMinuteMicroEuros == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePerMinuteMicroEuros),
      occupancyFeeCents: occupancyFeeCents == null && nullToAbsent
          ? const Value.absent()
          : Value(occupancyFeeCents),
      subscriptionFeeCents: subscriptionFeeCents == null && nullToAbsent
          ? const Value.absent()
          : Value(subscriptionFeeCents),
      discountPermille: discountPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(discountPermille),
      validFrom: Value(validFrom),
      validTo: validTo == null && nullToAbsent
          ? const Value.absent()
          : Value(validTo),
      collectedAt: collectedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(collectedAt),
      verifiedAt: verifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(verifiedAt),
      source: Value(source),
      verificationStatus: Value(verificationStatus),
      createdAt: Value(createdAt),
    );
  }

  factory Tariff.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tariff(
      id: serializer.fromJson<String>(json['id']),
      stationId: serializer.fromJson<String>(json['stationId']),
      energyType: serializer.fromJson<String>(json['energyType']),
      priceMicroEurosPerUnit: serializer.fromJson<int?>(
        json['priceMicroEurosPerUnit'],
      ),
      sessionFeeCents: serializer.fromJson<int>(json['sessionFeeCents']),
      pricePerMinuteMicroEuros: serializer.fromJson<int?>(
        json['pricePerMinuteMicroEuros'],
      ),
      occupancyFeeCents: serializer.fromJson<int?>(json['occupancyFeeCents']),
      subscriptionFeeCents: serializer.fromJson<int?>(
        json['subscriptionFeeCents'],
      ),
      discountPermille: serializer.fromJson<int?>(json['discountPermille']),
      validFrom: serializer.fromJson<DateTime>(json['validFrom']),
      validTo: serializer.fromJson<DateTime?>(json['validTo']),
      collectedAt: serializer.fromJson<DateTime?>(json['collectedAt']),
      verifiedAt: serializer.fromJson<DateTime?>(json['verifiedAt']),
      source: serializer.fromJson<String>(json['source']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'stationId': serializer.toJson<String>(stationId),
      'energyType': serializer.toJson<String>(energyType),
      'priceMicroEurosPerUnit': serializer.toJson<int?>(priceMicroEurosPerUnit),
      'sessionFeeCents': serializer.toJson<int>(sessionFeeCents),
      'pricePerMinuteMicroEuros': serializer.toJson<int?>(
        pricePerMinuteMicroEuros,
      ),
      'occupancyFeeCents': serializer.toJson<int?>(occupancyFeeCents),
      'subscriptionFeeCents': serializer.toJson<int?>(subscriptionFeeCents),
      'discountPermille': serializer.toJson<int?>(discountPermille),
      'validFrom': serializer.toJson<DateTime>(validFrom),
      'validTo': serializer.toJson<DateTime?>(validTo),
      'collectedAt': serializer.toJson<DateTime?>(collectedAt),
      'verifiedAt': serializer.toJson<DateTime?>(verifiedAt),
      'source': serializer.toJson<String>(source),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Tariff copyWith({
    String? id,
    String? stationId,
    String? energyType,
    Value<int?> priceMicroEurosPerUnit = const Value.absent(),
    int? sessionFeeCents,
    Value<int?> pricePerMinuteMicroEuros = const Value.absent(),
    Value<int?> occupancyFeeCents = const Value.absent(),
    Value<int?> subscriptionFeeCents = const Value.absent(),
    Value<int?> discountPermille = const Value.absent(),
    DateTime? validFrom,
    Value<DateTime?> validTo = const Value.absent(),
    Value<DateTime?> collectedAt = const Value.absent(),
    Value<DateTime?> verifiedAt = const Value.absent(),
    String? source,
    String? verificationStatus,
    DateTime? createdAt,
  }) => Tariff(
    id: id ?? this.id,
    stationId: stationId ?? this.stationId,
    energyType: energyType ?? this.energyType,
    priceMicroEurosPerUnit: priceMicroEurosPerUnit.present
        ? priceMicroEurosPerUnit.value
        : this.priceMicroEurosPerUnit,
    sessionFeeCents: sessionFeeCents ?? this.sessionFeeCents,
    pricePerMinuteMicroEuros: pricePerMinuteMicroEuros.present
        ? pricePerMinuteMicroEuros.value
        : this.pricePerMinuteMicroEuros,
    occupancyFeeCents: occupancyFeeCents.present
        ? occupancyFeeCents.value
        : this.occupancyFeeCents,
    subscriptionFeeCents: subscriptionFeeCents.present
        ? subscriptionFeeCents.value
        : this.subscriptionFeeCents,
    discountPermille: discountPermille.present
        ? discountPermille.value
        : this.discountPermille,
    validFrom: validFrom ?? this.validFrom,
    validTo: validTo.present ? validTo.value : this.validTo,
    collectedAt: collectedAt.present ? collectedAt.value : this.collectedAt,
    verifiedAt: verifiedAt.present ? verifiedAt.value : this.verifiedAt,
    source: source ?? this.source,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    createdAt: createdAt ?? this.createdAt,
  );
  Tariff copyWithCompanion(TariffsCompanion data) {
    return Tariff(
      id: data.id.present ? data.id.value : this.id,
      stationId: data.stationId.present ? data.stationId.value : this.stationId,
      energyType: data.energyType.present
          ? data.energyType.value
          : this.energyType,
      priceMicroEurosPerUnit: data.priceMicroEurosPerUnit.present
          ? data.priceMicroEurosPerUnit.value
          : this.priceMicroEurosPerUnit,
      sessionFeeCents: data.sessionFeeCents.present
          ? data.sessionFeeCents.value
          : this.sessionFeeCents,
      pricePerMinuteMicroEuros: data.pricePerMinuteMicroEuros.present
          ? data.pricePerMinuteMicroEuros.value
          : this.pricePerMinuteMicroEuros,
      occupancyFeeCents: data.occupancyFeeCents.present
          ? data.occupancyFeeCents.value
          : this.occupancyFeeCents,
      subscriptionFeeCents: data.subscriptionFeeCents.present
          ? data.subscriptionFeeCents.value
          : this.subscriptionFeeCents,
      discountPermille: data.discountPermille.present
          ? data.discountPermille.value
          : this.discountPermille,
      validFrom: data.validFrom.present ? data.validFrom.value : this.validFrom,
      validTo: data.validTo.present ? data.validTo.value : this.validTo,
      collectedAt: data.collectedAt.present
          ? data.collectedAt.value
          : this.collectedAt,
      verifiedAt: data.verifiedAt.present
          ? data.verifiedAt.value
          : this.verifiedAt,
      source: data.source.present ? data.source.value : this.source,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tariff(')
          ..write('id: $id, ')
          ..write('stationId: $stationId, ')
          ..write('energyType: $energyType, ')
          ..write('priceMicroEurosPerUnit: $priceMicroEurosPerUnit, ')
          ..write('sessionFeeCents: $sessionFeeCents, ')
          ..write('pricePerMinuteMicroEuros: $pricePerMinuteMicroEuros, ')
          ..write('occupancyFeeCents: $occupancyFeeCents, ')
          ..write('subscriptionFeeCents: $subscriptionFeeCents, ')
          ..write('discountPermille: $discountPermille, ')
          ..write('validFrom: $validFrom, ')
          ..write('validTo: $validTo, ')
          ..write('collectedAt: $collectedAt, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('source: $source, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    stationId,
    energyType,
    priceMicroEurosPerUnit,
    sessionFeeCents,
    pricePerMinuteMicroEuros,
    occupancyFeeCents,
    subscriptionFeeCents,
    discountPermille,
    validFrom,
    validTo,
    collectedAt,
    verifiedAt,
    source,
    verificationStatus,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tariff &&
          other.id == this.id &&
          other.stationId == this.stationId &&
          other.energyType == this.energyType &&
          other.priceMicroEurosPerUnit == this.priceMicroEurosPerUnit &&
          other.sessionFeeCents == this.sessionFeeCents &&
          other.pricePerMinuteMicroEuros == this.pricePerMinuteMicroEuros &&
          other.occupancyFeeCents == this.occupancyFeeCents &&
          other.subscriptionFeeCents == this.subscriptionFeeCents &&
          other.discountPermille == this.discountPermille &&
          other.validFrom == this.validFrom &&
          other.validTo == this.validTo &&
          other.collectedAt == this.collectedAt &&
          other.verifiedAt == this.verifiedAt &&
          other.source == this.source &&
          other.verificationStatus == this.verificationStatus &&
          other.createdAt == this.createdAt);
}

class TariffsCompanion extends UpdateCompanion<Tariff> {
  final Value<String> id;
  final Value<String> stationId;
  final Value<String> energyType;
  final Value<int?> priceMicroEurosPerUnit;
  final Value<int> sessionFeeCents;
  final Value<int?> pricePerMinuteMicroEuros;
  final Value<int?> occupancyFeeCents;
  final Value<int?> subscriptionFeeCents;
  final Value<int?> discountPermille;
  final Value<DateTime> validFrom;
  final Value<DateTime?> validTo;
  final Value<DateTime?> collectedAt;
  final Value<DateTime?> verifiedAt;
  final Value<String> source;
  final Value<String> verificationStatus;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TariffsCompanion({
    this.id = const Value.absent(),
    this.stationId = const Value.absent(),
    this.energyType = const Value.absent(),
    this.priceMicroEurosPerUnit = const Value.absent(),
    this.sessionFeeCents = const Value.absent(),
    this.pricePerMinuteMicroEuros = const Value.absent(),
    this.occupancyFeeCents = const Value.absent(),
    this.subscriptionFeeCents = const Value.absent(),
    this.discountPermille = const Value.absent(),
    this.validFrom = const Value.absent(),
    this.validTo = const Value.absent(),
    this.collectedAt = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TariffsCompanion.insert({
    required String id,
    required String stationId,
    required String energyType,
    this.priceMicroEurosPerUnit = const Value.absent(),
    this.sessionFeeCents = const Value.absent(),
    this.pricePerMinuteMicroEuros = const Value.absent(),
    this.occupancyFeeCents = const Value.absent(),
    this.subscriptionFeeCents = const Value.absent(),
    this.discountPermille = const Value.absent(),
    required DateTime validFrom,
    this.validTo = const Value.absent(),
    this.collectedAt = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       stationId = Value(stationId),
       energyType = Value(energyType),
       validFrom = Value(validFrom);
  static Insertable<Tariff> custom({
    Expression<String>? id,
    Expression<String>? stationId,
    Expression<String>? energyType,
    Expression<int>? priceMicroEurosPerUnit,
    Expression<int>? sessionFeeCents,
    Expression<int>? pricePerMinuteMicroEuros,
    Expression<int>? occupancyFeeCents,
    Expression<int>? subscriptionFeeCents,
    Expression<int>? discountPermille,
    Expression<DateTime>? validFrom,
    Expression<DateTime>? validTo,
    Expression<DateTime>? collectedAt,
    Expression<DateTime>? verifiedAt,
    Expression<String>? source,
    Expression<String>? verificationStatus,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (stationId != null) 'station_id': stationId,
      if (energyType != null) 'energy_type': energyType,
      if (priceMicroEurosPerUnit != null)
        'price_micro_euros_per_unit': priceMicroEurosPerUnit,
      if (sessionFeeCents != null) 'session_fee_cents': sessionFeeCents,
      if (pricePerMinuteMicroEuros != null)
        'price_per_minute_micro_euros': pricePerMinuteMicroEuros,
      if (occupancyFeeCents != null) 'occupancy_fee_cents': occupancyFeeCents,
      if (subscriptionFeeCents != null)
        'subscription_fee_cents': subscriptionFeeCents,
      if (discountPermille != null) 'discount_permille': discountPermille,
      if (validFrom != null) 'valid_from': validFrom,
      if (validTo != null) 'valid_to': validTo,
      if (collectedAt != null) 'collected_at': collectedAt,
      if (verifiedAt != null) 'verified_at': verifiedAt,
      if (source != null) 'source': source,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TariffsCompanion copyWith({
    Value<String>? id,
    Value<String>? stationId,
    Value<String>? energyType,
    Value<int?>? priceMicroEurosPerUnit,
    Value<int>? sessionFeeCents,
    Value<int?>? pricePerMinuteMicroEuros,
    Value<int?>? occupancyFeeCents,
    Value<int?>? subscriptionFeeCents,
    Value<int?>? discountPermille,
    Value<DateTime>? validFrom,
    Value<DateTime?>? validTo,
    Value<DateTime?>? collectedAt,
    Value<DateTime?>? verifiedAt,
    Value<String>? source,
    Value<String>? verificationStatus,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return TariffsCompanion(
      id: id ?? this.id,
      stationId: stationId ?? this.stationId,
      energyType: energyType ?? this.energyType,
      priceMicroEurosPerUnit:
          priceMicroEurosPerUnit ?? this.priceMicroEurosPerUnit,
      sessionFeeCents: sessionFeeCents ?? this.sessionFeeCents,
      pricePerMinuteMicroEuros:
          pricePerMinuteMicroEuros ?? this.pricePerMinuteMicroEuros,
      occupancyFeeCents: occupancyFeeCents ?? this.occupancyFeeCents,
      subscriptionFeeCents: subscriptionFeeCents ?? this.subscriptionFeeCents,
      discountPermille: discountPermille ?? this.discountPermille,
      validFrom: validFrom ?? this.validFrom,
      validTo: validTo ?? this.validTo,
      collectedAt: collectedAt ?? this.collectedAt,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      source: source ?? this.source,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (stationId.present) {
      map['station_id'] = Variable<String>(stationId.value);
    }
    if (energyType.present) {
      map['energy_type'] = Variable<String>(energyType.value);
    }
    if (priceMicroEurosPerUnit.present) {
      map['price_micro_euros_per_unit'] = Variable<int>(
        priceMicroEurosPerUnit.value,
      );
    }
    if (sessionFeeCents.present) {
      map['session_fee_cents'] = Variable<int>(sessionFeeCents.value);
    }
    if (pricePerMinuteMicroEuros.present) {
      map['price_per_minute_micro_euros'] = Variable<int>(
        pricePerMinuteMicroEuros.value,
      );
    }
    if (occupancyFeeCents.present) {
      map['occupancy_fee_cents'] = Variable<int>(occupancyFeeCents.value);
    }
    if (subscriptionFeeCents.present) {
      map['subscription_fee_cents'] = Variable<int>(subscriptionFeeCents.value);
    }
    if (discountPermille.present) {
      map['discount_permille'] = Variable<int>(discountPermille.value);
    }
    if (validFrom.present) {
      map['valid_from'] = Variable<DateTime>(validFrom.value);
    }
    if (validTo.present) {
      map['valid_to'] = Variable<DateTime>(validTo.value);
    }
    if (collectedAt.present) {
      map['collected_at'] = Variable<DateTime>(collectedAt.value);
    }
    if (verifiedAt.present) {
      map['verified_at'] = Variable<DateTime>(verifiedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TariffsCompanion(')
          ..write('id: $id, ')
          ..write('stationId: $stationId, ')
          ..write('energyType: $energyType, ')
          ..write('priceMicroEurosPerUnit: $priceMicroEurosPerUnit, ')
          ..write('sessionFeeCents: $sessionFeeCents, ')
          ..write('pricePerMinuteMicroEuros: $pricePerMinuteMicroEuros, ')
          ..write('occupancyFeeCents: $occupancyFeeCents, ')
          ..write('subscriptionFeeCents: $subscriptionFeeCents, ')
          ..write('discountPermille: $discountPermille, ')
          ..write('validFrom: $validFrom, ')
          ..write('validTo: $validTo, ')
          ..write('collectedAt: $collectedAt, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('source: $source, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChargingSessionsTable extends ChargingSessions
    with TableInfo<$ChargingSessionsTable, ChargingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChargingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _stationIdMeta = const VerificationMeta(
    'stationId',
  );
  @override
  late final GeneratedColumn<String> stationId = GeneratedColumn<String>(
    'station_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES stations (id)',
    ),
  );
  static const VerificationMeta _tariffIdMeta = const VerificationMeta(
    'tariffId',
  );
  @override
  late final GeneratedColumn<String> tariffId = GeneratedColumn<String>(
    'tariff_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tariffs (id)',
    ),
  );
  static const VerificationMeta _sessionDateMeta = const VerificationMeta(
    'sessionDate',
  );
  @override
  late final GeneratedColumn<DateTime> sessionDate = GeneratedColumn<DateTime>(
    'session_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _energyWhMeta = const VerificationMeta(
    'energyWh',
  );
  @override
  late final GeneratedColumn<int> energyWh = GeneratedColumn<int>(
    'energy_wh',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryStartPermilleMeta =
      const VerificationMeta('batteryStartPermille');
  @override
  late final GeneratedColumn<int> batteryStartPermille = GeneratedColumn<int>(
    'battery_start_permille',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryEndPermilleMeta =
      const VerificationMeta('batteryEndPermille');
  @override
  late final GeneratedColumn<int> batteryEndPermille = GeneratedColumn<int>(
    'battery_end_permille',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountPaidCentsMeta = const VerificationMeta(
    'amountPaidCents',
  );
  @override
  late final GeneratedColumn<int> amountPaidCents = GeneratedColumn<int>(
    'amount_paid_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedAmountCentsMeta =
      const VerificationMeta('estimatedAmountCents');
  @override
  late final GeneratedColumn<int> estimatedAmountCents = GeneratedColumn<int>(
    'estimated_amount_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loyaltyValueCentsMeta = const VerificationMeta(
    'loyaltyValueCents',
  );
  @override
  late final GeneratedColumn<int> loyaltyValueCents = GeneratedColumn<int>(
    'loyalty_value_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    stationId,
    tariffId,
    sessionDate,
    energyWh,
    batteryStartPermille,
    batteryEndPermille,
    amountPaidCents,
    estimatedAmountCents,
    loyaltyValueCents,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'charging_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChargingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('station_id')) {
      context.handle(
        _stationIdMeta,
        stationId.isAcceptableOrUnknown(data['station_id']!, _stationIdMeta),
      );
    }
    if (data.containsKey('tariff_id')) {
      context.handle(
        _tariffIdMeta,
        tariffId.isAcceptableOrUnknown(data['tariff_id']!, _tariffIdMeta),
      );
    }
    if (data.containsKey('session_date')) {
      context.handle(
        _sessionDateMeta,
        sessionDate.isAcceptableOrUnknown(
          data['session_date']!,
          _sessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionDateMeta);
    }
    if (data.containsKey('energy_wh')) {
      context.handle(
        _energyWhMeta,
        energyWh.isAcceptableOrUnknown(data['energy_wh']!, _energyWhMeta),
      );
    }
    if (data.containsKey('battery_start_permille')) {
      context.handle(
        _batteryStartPermilleMeta,
        batteryStartPermille.isAcceptableOrUnknown(
          data['battery_start_permille']!,
          _batteryStartPermilleMeta,
        ),
      );
    }
    if (data.containsKey('battery_end_permille')) {
      context.handle(
        _batteryEndPermilleMeta,
        batteryEndPermille.isAcceptableOrUnknown(
          data['battery_end_permille']!,
          _batteryEndPermilleMeta,
        ),
      );
    }
    if (data.containsKey('amount_paid_cents')) {
      context.handle(
        _amountPaidCentsMeta,
        amountPaidCents.isAcceptableOrUnknown(
          data['amount_paid_cents']!,
          _amountPaidCentsMeta,
        ),
      );
    }
    if (data.containsKey('estimated_amount_cents')) {
      context.handle(
        _estimatedAmountCentsMeta,
        estimatedAmountCents.isAcceptableOrUnknown(
          data['estimated_amount_cents']!,
          _estimatedAmountCentsMeta,
        ),
      );
    }
    if (data.containsKey('loyalty_value_cents')) {
      context.handle(
        _loyaltyValueCentsMeta,
        loyaltyValueCents.isAcceptableOrUnknown(
          data['loyalty_value_cents']!,
          _loyaltyValueCentsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChargingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChargingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      stationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_id'],
      ),
      tariffId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tariff_id'],
      ),
      sessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}session_date'],
      )!,
      energyWh: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy_wh'],
      ),
      batteryStartPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_start_permille'],
      ),
      batteryEndPermille: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_end_permille'],
      ),
      amountPaidCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paid_cents'],
      ),
      estimatedAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_amount_cents'],
      ),
      loyaltyValueCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loyalty_value_cents'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChargingSessionsTable createAlias(String alias) {
    return $ChargingSessionsTable(attachedDatabase, alias);
  }
}

class ChargingSession extends DataClass implements Insertable<ChargingSession> {
  final String id;
  final String vehicleId;
  final String? stationId;
  final String? tariffId;
  final DateTime sessionDate;
  final int? energyWh;
  final int? batteryStartPermille;
  final int? batteryEndPermille;
  final int? amountPaidCents;
  final int? estimatedAmountCents;
  final int loyaltyValueCents;
  final String? notes;
  final DateTime createdAt;
  const ChargingSession({
    required this.id,
    required this.vehicleId,
    this.stationId,
    this.tariffId,
    required this.sessionDate,
    this.energyWh,
    this.batteryStartPermille,
    this.batteryEndPermille,
    this.amountPaidCents,
    this.estimatedAmountCents,
    required this.loyaltyValueCents,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || stationId != null) {
      map['station_id'] = Variable<String>(stationId);
    }
    if (!nullToAbsent || tariffId != null) {
      map['tariff_id'] = Variable<String>(tariffId);
    }
    map['session_date'] = Variable<DateTime>(sessionDate);
    if (!nullToAbsent || energyWh != null) {
      map['energy_wh'] = Variable<int>(energyWh);
    }
    if (!nullToAbsent || batteryStartPermille != null) {
      map['battery_start_permille'] = Variable<int>(batteryStartPermille);
    }
    if (!nullToAbsent || batteryEndPermille != null) {
      map['battery_end_permille'] = Variable<int>(batteryEndPermille);
    }
    if (!nullToAbsent || amountPaidCents != null) {
      map['amount_paid_cents'] = Variable<int>(amountPaidCents);
    }
    if (!nullToAbsent || estimatedAmountCents != null) {
      map['estimated_amount_cents'] = Variable<int>(estimatedAmountCents);
    }
    map['loyalty_value_cents'] = Variable<int>(loyaltyValueCents);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ChargingSessionsCompanion toCompanion(bool nullToAbsent) {
    return ChargingSessionsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      stationId: stationId == null && nullToAbsent
          ? const Value.absent()
          : Value(stationId),
      tariffId: tariffId == null && nullToAbsent
          ? const Value.absent()
          : Value(tariffId),
      sessionDate: Value(sessionDate),
      energyWh: energyWh == null && nullToAbsent
          ? const Value.absent()
          : Value(energyWh),
      batteryStartPermille: batteryStartPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryStartPermille),
      batteryEndPermille: batteryEndPermille == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryEndPermille),
      amountPaidCents: amountPaidCents == null && nullToAbsent
          ? const Value.absent()
          : Value(amountPaidCents),
      estimatedAmountCents: estimatedAmountCents == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedAmountCents),
      loyaltyValueCents: Value(loyaltyValueCents),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory ChargingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChargingSession(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      stationId: serializer.fromJson<String?>(json['stationId']),
      tariffId: serializer.fromJson<String?>(json['tariffId']),
      sessionDate: serializer.fromJson<DateTime>(json['sessionDate']),
      energyWh: serializer.fromJson<int?>(json['energyWh']),
      batteryStartPermille: serializer.fromJson<int?>(
        json['batteryStartPermille'],
      ),
      batteryEndPermille: serializer.fromJson<int?>(json['batteryEndPermille']),
      amountPaidCents: serializer.fromJson<int?>(json['amountPaidCents']),
      estimatedAmountCents: serializer.fromJson<int?>(
        json['estimatedAmountCents'],
      ),
      loyaltyValueCents: serializer.fromJson<int>(json['loyaltyValueCents']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'stationId': serializer.toJson<String?>(stationId),
      'tariffId': serializer.toJson<String?>(tariffId),
      'sessionDate': serializer.toJson<DateTime>(sessionDate),
      'energyWh': serializer.toJson<int?>(energyWh),
      'batteryStartPermille': serializer.toJson<int?>(batteryStartPermille),
      'batteryEndPermille': serializer.toJson<int?>(batteryEndPermille),
      'amountPaidCents': serializer.toJson<int?>(amountPaidCents),
      'estimatedAmountCents': serializer.toJson<int?>(estimatedAmountCents),
      'loyaltyValueCents': serializer.toJson<int>(loyaltyValueCents),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ChargingSession copyWith({
    String? id,
    String? vehicleId,
    Value<String?> stationId = const Value.absent(),
    Value<String?> tariffId = const Value.absent(),
    DateTime? sessionDate,
    Value<int?> energyWh = const Value.absent(),
    Value<int?> batteryStartPermille = const Value.absent(),
    Value<int?> batteryEndPermille = const Value.absent(),
    Value<int?> amountPaidCents = const Value.absent(),
    Value<int?> estimatedAmountCents = const Value.absent(),
    int? loyaltyValueCents,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => ChargingSession(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    stationId: stationId.present ? stationId.value : this.stationId,
    tariffId: tariffId.present ? tariffId.value : this.tariffId,
    sessionDate: sessionDate ?? this.sessionDate,
    energyWh: energyWh.present ? energyWh.value : this.energyWh,
    batteryStartPermille: batteryStartPermille.present
        ? batteryStartPermille.value
        : this.batteryStartPermille,
    batteryEndPermille: batteryEndPermille.present
        ? batteryEndPermille.value
        : this.batteryEndPermille,
    amountPaidCents: amountPaidCents.present
        ? amountPaidCents.value
        : this.amountPaidCents,
    estimatedAmountCents: estimatedAmountCents.present
        ? estimatedAmountCents.value
        : this.estimatedAmountCents,
    loyaltyValueCents: loyaltyValueCents ?? this.loyaltyValueCents,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  ChargingSession copyWithCompanion(ChargingSessionsCompanion data) {
    return ChargingSession(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      stationId: data.stationId.present ? data.stationId.value : this.stationId,
      tariffId: data.tariffId.present ? data.tariffId.value : this.tariffId,
      sessionDate: data.sessionDate.present
          ? data.sessionDate.value
          : this.sessionDate,
      energyWh: data.energyWh.present ? data.energyWh.value : this.energyWh,
      batteryStartPermille: data.batteryStartPermille.present
          ? data.batteryStartPermille.value
          : this.batteryStartPermille,
      batteryEndPermille: data.batteryEndPermille.present
          ? data.batteryEndPermille.value
          : this.batteryEndPermille,
      amountPaidCents: data.amountPaidCents.present
          ? data.amountPaidCents.value
          : this.amountPaidCents,
      estimatedAmountCents: data.estimatedAmountCents.present
          ? data.estimatedAmountCents.value
          : this.estimatedAmountCents,
      loyaltyValueCents: data.loyaltyValueCents.present
          ? data.loyaltyValueCents.value
          : this.loyaltyValueCents,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChargingSession(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('stationId: $stationId, ')
          ..write('tariffId: $tariffId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('energyWh: $energyWh, ')
          ..write('batteryStartPermille: $batteryStartPermille, ')
          ..write('batteryEndPermille: $batteryEndPermille, ')
          ..write('amountPaidCents: $amountPaidCents, ')
          ..write('estimatedAmountCents: $estimatedAmountCents, ')
          ..write('loyaltyValueCents: $loyaltyValueCents, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    stationId,
    tariffId,
    sessionDate,
    energyWh,
    batteryStartPermille,
    batteryEndPermille,
    amountPaidCents,
    estimatedAmountCents,
    loyaltyValueCents,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChargingSession &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.stationId == this.stationId &&
          other.tariffId == this.tariffId &&
          other.sessionDate == this.sessionDate &&
          other.energyWh == this.energyWh &&
          other.batteryStartPermille == this.batteryStartPermille &&
          other.batteryEndPermille == this.batteryEndPermille &&
          other.amountPaidCents == this.amountPaidCents &&
          other.estimatedAmountCents == this.estimatedAmountCents &&
          other.loyaltyValueCents == this.loyaltyValueCents &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ChargingSessionsCompanion extends UpdateCompanion<ChargingSession> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> stationId;
  final Value<String?> tariffId;
  final Value<DateTime> sessionDate;
  final Value<int?> energyWh;
  final Value<int?> batteryStartPermille;
  final Value<int?> batteryEndPermille;
  final Value<int?> amountPaidCents;
  final Value<int?> estimatedAmountCents;
  final Value<int> loyaltyValueCents;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ChargingSessionsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.stationId = const Value.absent(),
    this.tariffId = const Value.absent(),
    this.sessionDate = const Value.absent(),
    this.energyWh = const Value.absent(),
    this.batteryStartPermille = const Value.absent(),
    this.batteryEndPermille = const Value.absent(),
    this.amountPaidCents = const Value.absent(),
    this.estimatedAmountCents = const Value.absent(),
    this.loyaltyValueCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChargingSessionsCompanion.insert({
    required String id,
    required String vehicleId,
    this.stationId = const Value.absent(),
    this.tariffId = const Value.absent(),
    required DateTime sessionDate,
    this.energyWh = const Value.absent(),
    this.batteryStartPermille = const Value.absent(),
    this.batteryEndPermille = const Value.absent(),
    this.amountPaidCents = const Value.absent(),
    this.estimatedAmountCents = const Value.absent(),
    this.loyaltyValueCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       sessionDate = Value(sessionDate);
  static Insertable<ChargingSession> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? stationId,
    Expression<String>? tariffId,
    Expression<DateTime>? sessionDate,
    Expression<int>? energyWh,
    Expression<int>? batteryStartPermille,
    Expression<int>? batteryEndPermille,
    Expression<int>? amountPaidCents,
    Expression<int>? estimatedAmountCents,
    Expression<int>? loyaltyValueCents,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (stationId != null) 'station_id': stationId,
      if (tariffId != null) 'tariff_id': tariffId,
      if (sessionDate != null) 'session_date': sessionDate,
      if (energyWh != null) 'energy_wh': energyWh,
      if (batteryStartPermille != null)
        'battery_start_permille': batteryStartPermille,
      if (batteryEndPermille != null)
        'battery_end_permille': batteryEndPermille,
      if (amountPaidCents != null) 'amount_paid_cents': amountPaidCents,
      if (estimatedAmountCents != null)
        'estimated_amount_cents': estimatedAmountCents,
      if (loyaltyValueCents != null) 'loyalty_value_cents': loyaltyValueCents,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChargingSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? stationId,
    Value<String?>? tariffId,
    Value<DateTime>? sessionDate,
    Value<int?>? energyWh,
    Value<int?>? batteryStartPermille,
    Value<int?>? batteryEndPermille,
    Value<int?>? amountPaidCents,
    Value<int?>? estimatedAmountCents,
    Value<int>? loyaltyValueCents,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ChargingSessionsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      stationId: stationId ?? this.stationId,
      tariffId: tariffId ?? this.tariffId,
      sessionDate: sessionDate ?? this.sessionDate,
      energyWh: energyWh ?? this.energyWh,
      batteryStartPermille: batteryStartPermille ?? this.batteryStartPermille,
      batteryEndPermille: batteryEndPermille ?? this.batteryEndPermille,
      amountPaidCents: amountPaidCents ?? this.amountPaidCents,
      estimatedAmountCents: estimatedAmountCents ?? this.estimatedAmountCents,
      loyaltyValueCents: loyaltyValueCents ?? this.loyaltyValueCents,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (stationId.present) {
      map['station_id'] = Variable<String>(stationId.value);
    }
    if (tariffId.present) {
      map['tariff_id'] = Variable<String>(tariffId.value);
    }
    if (sessionDate.present) {
      map['session_date'] = Variable<DateTime>(sessionDate.value);
    }
    if (energyWh.present) {
      map['energy_wh'] = Variable<int>(energyWh.value);
    }
    if (batteryStartPermille.present) {
      map['battery_start_permille'] = Variable<int>(batteryStartPermille.value);
    }
    if (batteryEndPermille.present) {
      map['battery_end_permille'] = Variable<int>(batteryEndPermille.value);
    }
    if (amountPaidCents.present) {
      map['amount_paid_cents'] = Variable<int>(amountPaidCents.value);
    }
    if (estimatedAmountCents.present) {
      map['estimated_amount_cents'] = Variable<int>(estimatedAmountCents.value);
    }
    if (loyaltyValueCents.present) {
      map['loyalty_value_cents'] = Variable<int>(loyaltyValueCents.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChargingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('stationId: $stationId, ')
          ..write('tariffId: $tariffId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('energyWh: $energyWh, ')
          ..write('batteryStartPermille: $batteryStartPermille, ')
          ..write('batteryEndPermille: $batteryEndPermille, ')
          ..write('amountPaidCents: $amountPaidCents, ')
          ..write('estimatedAmountCents: $estimatedAmountCents, ')
          ..write('loyaltyValueCents: $loyaltyValueCents, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FuelSessionsTable extends FuelSessions
    with TableInfo<$FuelSessionsTable, FuelSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FuelSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _stationIdMeta = const VerificationMeta(
    'stationId',
  );
  @override
  late final GeneratedColumn<String> stationId = GeneratedColumn<String>(
    'station_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES stations (id)',
    ),
  );
  static const VerificationMeta _sessionDateMeta = const VerificationMeta(
    'sessionDate',
  );
  @override
  late final GeneratedColumn<DateTime> sessionDate = GeneratedColumn<DateTime>(
    'session_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  @override
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMlMeta = const VerificationMeta(
    'quantityMl',
  );
  @override
  late final GeneratedColumn<int> quantityMl = GeneratedColumn<int>(
    'quantity_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMicroEurosPerLiterMeta =
      const VerificationMeta('unitPriceMicroEurosPerLiter');
  @override
  late final GeneratedColumn<int> unitPriceMicroEurosPerLiter =
      GeneratedColumn<int>(
        'unit_price_micro_euros_per_liter',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalPaidCentsMeta = const VerificationMeta(
    'totalPaidCents',
  );
  @override
  late final GeneratedColumn<int> totalPaidCents = GeneratedColumn<int>(
    'total_paid_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mileageMetersMeta = const VerificationMeta(
    'mileageMeters',
  );
  @override
  late final GeneratedColumn<int> mileageMeters = GeneratedColumn<int>(
    'mileage_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompleteFillMeta = const VerificationMeta(
    'isCompleteFill',
  );
  @override
  late final GeneratedColumn<bool> isCompleteFill = GeneratedColumn<bool>(
    'is_complete_fill',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_complete_fill" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    stationId,
    sessionDate,
    fuelType,
    quantityMl,
    unitPriceMicroEurosPerLiter,
    totalPaidCents,
    mileageMeters,
    isCompleteFill,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fuel_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FuelSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('station_id')) {
      context.handle(
        _stationIdMeta,
        stationId.isAcceptableOrUnknown(data['station_id']!, _stationIdMeta),
      );
    }
    if (data.containsKey('session_date')) {
      context.handle(
        _sessionDateMeta,
        sessionDate.isAcceptableOrUnknown(
          data['session_date']!,
          _sessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionDateMeta);
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fuelTypeMeta);
    }
    if (data.containsKey('quantity_ml')) {
      context.handle(
        _quantityMlMeta,
        quantityMl.isAcceptableOrUnknown(data['quantity_ml']!, _quantityMlMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMlMeta);
    }
    if (data.containsKey('unit_price_micro_euros_per_liter')) {
      context.handle(
        _unitPriceMicroEurosPerLiterMeta,
        unitPriceMicroEurosPerLiter.isAcceptableOrUnknown(
          data['unit_price_micro_euros_per_liter']!,
          _unitPriceMicroEurosPerLiterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMicroEurosPerLiterMeta);
    }
    if (data.containsKey('total_paid_cents')) {
      context.handle(
        _totalPaidCentsMeta,
        totalPaidCents.isAcceptableOrUnknown(
          data['total_paid_cents']!,
          _totalPaidCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalPaidCentsMeta);
    }
    if (data.containsKey('mileage_meters')) {
      context.handle(
        _mileageMetersMeta,
        mileageMeters.isAcceptableOrUnknown(
          data['mileage_meters']!,
          _mileageMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mileageMetersMeta);
    }
    if (data.containsKey('is_complete_fill')) {
      context.handle(
        _isCompleteFillMeta,
        isCompleteFill.isAcceptableOrUnknown(
          data['is_complete_fill']!,
          _isCompleteFillMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FuelSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FuelSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      stationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_id'],
      ),
      sessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}session_date'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      )!,
      quantityMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_ml'],
      )!,
      unitPriceMicroEurosPerLiter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_micro_euros_per_liter'],
      )!,
      totalPaidCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_paid_cents'],
      )!,
      mileageMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mileage_meters'],
      )!,
      isCompleteFill: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_complete_fill'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FuelSessionsTable createAlias(String alias) {
    return $FuelSessionsTable(attachedDatabase, alias);
  }
}

class FuelSession extends DataClass implements Insertable<FuelSession> {
  final String id;
  final String vehicleId;
  final String? stationId;
  final DateTime sessionDate;
  final String fuelType;
  final int quantityMl;
  final int unitPriceMicroEurosPerLiter;
  final int totalPaidCents;
  final int mileageMeters;
  final bool isCompleteFill;
  final String? notes;
  final DateTime createdAt;
  const FuelSession({
    required this.id,
    required this.vehicleId,
    this.stationId,
    required this.sessionDate,
    required this.fuelType,
    required this.quantityMl,
    required this.unitPriceMicroEurosPerLiter,
    required this.totalPaidCents,
    required this.mileageMeters,
    required this.isCompleteFill,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || stationId != null) {
      map['station_id'] = Variable<String>(stationId);
    }
    map['session_date'] = Variable<DateTime>(sessionDate);
    map['fuel_type'] = Variable<String>(fuelType);
    map['quantity_ml'] = Variable<int>(quantityMl);
    map['unit_price_micro_euros_per_liter'] = Variable<int>(
      unitPriceMicroEurosPerLiter,
    );
    map['total_paid_cents'] = Variable<int>(totalPaidCents);
    map['mileage_meters'] = Variable<int>(mileageMeters);
    map['is_complete_fill'] = Variable<bool>(isCompleteFill);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FuelSessionsCompanion toCompanion(bool nullToAbsent) {
    return FuelSessionsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      stationId: stationId == null && nullToAbsent
          ? const Value.absent()
          : Value(stationId),
      sessionDate: Value(sessionDate),
      fuelType: Value(fuelType),
      quantityMl: Value(quantityMl),
      unitPriceMicroEurosPerLiter: Value(unitPriceMicroEurosPerLiter),
      totalPaidCents: Value(totalPaidCents),
      mileageMeters: Value(mileageMeters),
      isCompleteFill: Value(isCompleteFill),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory FuelSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FuelSession(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      stationId: serializer.fromJson<String?>(json['stationId']),
      sessionDate: serializer.fromJson<DateTime>(json['sessionDate']),
      fuelType: serializer.fromJson<String>(json['fuelType']),
      quantityMl: serializer.fromJson<int>(json['quantityMl']),
      unitPriceMicroEurosPerLiter: serializer.fromJson<int>(
        json['unitPriceMicroEurosPerLiter'],
      ),
      totalPaidCents: serializer.fromJson<int>(json['totalPaidCents']),
      mileageMeters: serializer.fromJson<int>(json['mileageMeters']),
      isCompleteFill: serializer.fromJson<bool>(json['isCompleteFill']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'stationId': serializer.toJson<String?>(stationId),
      'sessionDate': serializer.toJson<DateTime>(sessionDate),
      'fuelType': serializer.toJson<String>(fuelType),
      'quantityMl': serializer.toJson<int>(quantityMl),
      'unitPriceMicroEurosPerLiter': serializer.toJson<int>(
        unitPriceMicroEurosPerLiter,
      ),
      'totalPaidCents': serializer.toJson<int>(totalPaidCents),
      'mileageMeters': serializer.toJson<int>(mileageMeters),
      'isCompleteFill': serializer.toJson<bool>(isCompleteFill),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FuelSession copyWith({
    String? id,
    String? vehicleId,
    Value<String?> stationId = const Value.absent(),
    DateTime? sessionDate,
    String? fuelType,
    int? quantityMl,
    int? unitPriceMicroEurosPerLiter,
    int? totalPaidCents,
    int? mileageMeters,
    bool? isCompleteFill,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => FuelSession(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    stationId: stationId.present ? stationId.value : this.stationId,
    sessionDate: sessionDate ?? this.sessionDate,
    fuelType: fuelType ?? this.fuelType,
    quantityMl: quantityMl ?? this.quantityMl,
    unitPriceMicroEurosPerLiter:
        unitPriceMicroEurosPerLiter ?? this.unitPriceMicroEurosPerLiter,
    totalPaidCents: totalPaidCents ?? this.totalPaidCents,
    mileageMeters: mileageMeters ?? this.mileageMeters,
    isCompleteFill: isCompleteFill ?? this.isCompleteFill,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  FuelSession copyWithCompanion(FuelSessionsCompanion data) {
    return FuelSession(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      stationId: data.stationId.present ? data.stationId.value : this.stationId,
      sessionDate: data.sessionDate.present
          ? data.sessionDate.value
          : this.sessionDate,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      quantityMl: data.quantityMl.present
          ? data.quantityMl.value
          : this.quantityMl,
      unitPriceMicroEurosPerLiter: data.unitPriceMicroEurosPerLiter.present
          ? data.unitPriceMicroEurosPerLiter.value
          : this.unitPriceMicroEurosPerLiter,
      totalPaidCents: data.totalPaidCents.present
          ? data.totalPaidCents.value
          : this.totalPaidCents,
      mileageMeters: data.mileageMeters.present
          ? data.mileageMeters.value
          : this.mileageMeters,
      isCompleteFill: data.isCompleteFill.present
          ? data.isCompleteFill.value
          : this.isCompleteFill,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FuelSession(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('stationId: $stationId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('fuelType: $fuelType, ')
          ..write('quantityMl: $quantityMl, ')
          ..write('unitPriceMicroEurosPerLiter: $unitPriceMicroEurosPerLiter, ')
          ..write('totalPaidCents: $totalPaidCents, ')
          ..write('mileageMeters: $mileageMeters, ')
          ..write('isCompleteFill: $isCompleteFill, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    stationId,
    sessionDate,
    fuelType,
    quantityMl,
    unitPriceMicroEurosPerLiter,
    totalPaidCents,
    mileageMeters,
    isCompleteFill,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FuelSession &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.stationId == this.stationId &&
          other.sessionDate == this.sessionDate &&
          other.fuelType == this.fuelType &&
          other.quantityMl == this.quantityMl &&
          other.unitPriceMicroEurosPerLiter ==
              this.unitPriceMicroEurosPerLiter &&
          other.totalPaidCents == this.totalPaidCents &&
          other.mileageMeters == this.mileageMeters &&
          other.isCompleteFill == this.isCompleteFill &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class FuelSessionsCompanion extends UpdateCompanion<FuelSession> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> stationId;
  final Value<DateTime> sessionDate;
  final Value<String> fuelType;
  final Value<int> quantityMl;
  final Value<int> unitPriceMicroEurosPerLiter;
  final Value<int> totalPaidCents;
  final Value<int> mileageMeters;
  final Value<bool> isCompleteFill;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FuelSessionsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.stationId = const Value.absent(),
    this.sessionDate = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.quantityMl = const Value.absent(),
    this.unitPriceMicroEurosPerLiter = const Value.absent(),
    this.totalPaidCents = const Value.absent(),
    this.mileageMeters = const Value.absent(),
    this.isCompleteFill = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FuelSessionsCompanion.insert({
    required String id,
    required String vehicleId,
    this.stationId = const Value.absent(),
    required DateTime sessionDate,
    required String fuelType,
    required int quantityMl,
    required int unitPriceMicroEurosPerLiter,
    required int totalPaidCents,
    required int mileageMeters,
    this.isCompleteFill = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       sessionDate = Value(sessionDate),
       fuelType = Value(fuelType),
       quantityMl = Value(quantityMl),
       unitPriceMicroEurosPerLiter = Value(unitPriceMicroEurosPerLiter),
       totalPaidCents = Value(totalPaidCents),
       mileageMeters = Value(mileageMeters);
  static Insertable<FuelSession> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? stationId,
    Expression<DateTime>? sessionDate,
    Expression<String>? fuelType,
    Expression<int>? quantityMl,
    Expression<int>? unitPriceMicroEurosPerLiter,
    Expression<int>? totalPaidCents,
    Expression<int>? mileageMeters,
    Expression<bool>? isCompleteFill,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (stationId != null) 'station_id': stationId,
      if (sessionDate != null) 'session_date': sessionDate,
      if (fuelType != null) 'fuel_type': fuelType,
      if (quantityMl != null) 'quantity_ml': quantityMl,
      if (unitPriceMicroEurosPerLiter != null)
        'unit_price_micro_euros_per_liter': unitPriceMicroEurosPerLiter,
      if (totalPaidCents != null) 'total_paid_cents': totalPaidCents,
      if (mileageMeters != null) 'mileage_meters': mileageMeters,
      if (isCompleteFill != null) 'is_complete_fill': isCompleteFill,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FuelSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? stationId,
    Value<DateTime>? sessionDate,
    Value<String>? fuelType,
    Value<int>? quantityMl,
    Value<int>? unitPriceMicroEurosPerLiter,
    Value<int>? totalPaidCents,
    Value<int>? mileageMeters,
    Value<bool>? isCompleteFill,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FuelSessionsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      stationId: stationId ?? this.stationId,
      sessionDate: sessionDate ?? this.sessionDate,
      fuelType: fuelType ?? this.fuelType,
      quantityMl: quantityMl ?? this.quantityMl,
      unitPriceMicroEurosPerLiter:
          unitPriceMicroEurosPerLiter ?? this.unitPriceMicroEurosPerLiter,
      totalPaidCents: totalPaidCents ?? this.totalPaidCents,
      mileageMeters: mileageMeters ?? this.mileageMeters,
      isCompleteFill: isCompleteFill ?? this.isCompleteFill,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (stationId.present) {
      map['station_id'] = Variable<String>(stationId.value);
    }
    if (sessionDate.present) {
      map['session_date'] = Variable<DateTime>(sessionDate.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (quantityMl.present) {
      map['quantity_ml'] = Variable<int>(quantityMl.value);
    }
    if (unitPriceMicroEurosPerLiter.present) {
      map['unit_price_micro_euros_per_liter'] = Variable<int>(
        unitPriceMicroEurosPerLiter.value,
      );
    }
    if (totalPaidCents.present) {
      map['total_paid_cents'] = Variable<int>(totalPaidCents.value);
    }
    if (mileageMeters.present) {
      map['mileage_meters'] = Variable<int>(mileageMeters.value);
    }
    if (isCompleteFill.present) {
      map['is_complete_fill'] = Variable<bool>(isCompleteFill.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FuelSessionsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('stationId: $stationId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('fuelType: $fuelType, ')
          ..write('quantityMl: $quantityMl, ')
          ..write('unitPriceMicroEurosPerLiter: $unitPriceMicroEurosPerLiter, ')
          ..write('totalPaidCents: $totalPaidCents, ')
          ..write('mileageMeters: $mileageMeters, ')
          ..write('isCompleteFill: $isCompleteFill, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoyaltyProgramsTable extends LoyaltyPrograms
    with TableInfo<$LoyaltyProgramsTable, LoyaltyProgram> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoyaltyProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operatorIdMeta = const VerificationMeta(
    'operatorId',
  );
  @override
  late final GeneratedColumn<String> operatorId = GeneratedColumn<String>(
    'operator_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES operators (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyTypeMeta = const VerificationMeta(
    'currencyType',
  );
  @override
  late final GeneratedColumn<String> currencyType = GeneratedColumn<String>(
    'currency_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('eur'),
  );
  static const VerificationMeta _conversionRateMicroUnitsPerEuroMeta =
      const VerificationMeta('conversionRateMicroUnitsPerEuro');
  @override
  late final GeneratedColumn<int> conversionRateMicroUnitsPerEuro =
      GeneratedColumn<int>(
        'conversion_rate_micro_units_per_euro',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _rulesJsonMeta = const VerificationMeta(
    'rulesJson',
  );
  @override
  late final GeneratedColumn<String> rulesJson = GeneratedColumn<String>(
    'rules_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta(
    'effectiveFrom',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveFrom =
      GeneratedColumn<DateTime>(
        'effective_from',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _effectiveToMeta = const VerificationMeta(
    'effectiveTo',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveTo = GeneratedColumn<DateTime>(
    'effective_to',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    operatorId,
    name,
    currencyType,
    conversionRateMicroUnitsPerEuro,
    rulesJson,
    effectiveFrom,
    effectiveTo,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loyalty_programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoyaltyProgram> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('operator_id')) {
      context.handle(
        _operatorIdMeta,
        operatorId.isAcceptableOrUnknown(data['operator_id']!, _operatorIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_type')) {
      context.handle(
        _currencyTypeMeta,
        currencyType.isAcceptableOrUnknown(
          data['currency_type']!,
          _currencyTypeMeta,
        ),
      );
    }
    if (data.containsKey('conversion_rate_micro_units_per_euro')) {
      context.handle(
        _conversionRateMicroUnitsPerEuroMeta,
        conversionRateMicroUnitsPerEuro.isAcceptableOrUnknown(
          data['conversion_rate_micro_units_per_euro']!,
          _conversionRateMicroUnitsPerEuroMeta,
        ),
      );
    }
    if (data.containsKey('rules_json')) {
      context.handle(
        _rulesJsonMeta,
        rulesJson.isAcceptableOrUnknown(data['rules_json']!, _rulesJsonMeta),
      );
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(
          data['effective_from']!,
          _effectiveFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('effective_to')) {
      context.handle(
        _effectiveToMeta,
        effectiveTo.isAcceptableOrUnknown(
          data['effective_to']!,
          _effectiveToMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoyaltyProgram map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoyaltyProgram(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      currencyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_type'],
      )!,
      conversionRateMicroUnitsPerEuro: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_rate_micro_units_per_euro'],
      ),
      rulesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rules_json'],
      )!,
      effectiveFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_from'],
      )!,
      effectiveTo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_to'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LoyaltyProgramsTable createAlias(String alias) {
    return $LoyaltyProgramsTable(attachedDatabase, alias);
  }
}

class LoyaltyProgram extends DataClass implements Insertable<LoyaltyProgram> {
  final String id;
  final String? operatorId;
  final String name;
  final String currencyType;
  final int? conversionRateMicroUnitsPerEuro;
  final String rulesJson;
  final DateTime effectiveFrom;
  final DateTime? effectiveTo;
  final String? notes;
  final DateTime createdAt;
  const LoyaltyProgram({
    required this.id,
    this.operatorId,
    required this.name,
    required this.currencyType,
    this.conversionRateMicroUnitsPerEuro,
    required this.rulesJson,
    required this.effectiveFrom,
    this.effectiveTo,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || operatorId != null) {
      map['operator_id'] = Variable<String>(operatorId);
    }
    map['name'] = Variable<String>(name);
    map['currency_type'] = Variable<String>(currencyType);
    if (!nullToAbsent || conversionRateMicroUnitsPerEuro != null) {
      map['conversion_rate_micro_units_per_euro'] = Variable<int>(
        conversionRateMicroUnitsPerEuro,
      );
    }
    map['rules_json'] = Variable<String>(rulesJson);
    map['effective_from'] = Variable<DateTime>(effectiveFrom);
    if (!nullToAbsent || effectiveTo != null) {
      map['effective_to'] = Variable<DateTime>(effectiveTo);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LoyaltyProgramsCompanion toCompanion(bool nullToAbsent) {
    return LoyaltyProgramsCompanion(
      id: Value(id),
      operatorId: operatorId == null && nullToAbsent
          ? const Value.absent()
          : Value(operatorId),
      name: Value(name),
      currencyType: Value(currencyType),
      conversionRateMicroUnitsPerEuro:
          conversionRateMicroUnitsPerEuro == null && nullToAbsent
          ? const Value.absent()
          : Value(conversionRateMicroUnitsPerEuro),
      rulesJson: Value(rulesJson),
      effectiveFrom: Value(effectiveFrom),
      effectiveTo: effectiveTo == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveTo),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory LoyaltyProgram.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoyaltyProgram(
      id: serializer.fromJson<String>(json['id']),
      operatorId: serializer.fromJson<String?>(json['operatorId']),
      name: serializer.fromJson<String>(json['name']),
      currencyType: serializer.fromJson<String>(json['currencyType']),
      conversionRateMicroUnitsPerEuro: serializer.fromJson<int?>(
        json['conversionRateMicroUnitsPerEuro'],
      ),
      rulesJson: serializer.fromJson<String>(json['rulesJson']),
      effectiveFrom: serializer.fromJson<DateTime>(json['effectiveFrom']),
      effectiveTo: serializer.fromJson<DateTime?>(json['effectiveTo']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operatorId': serializer.toJson<String?>(operatorId),
      'name': serializer.toJson<String>(name),
      'currencyType': serializer.toJson<String>(currencyType),
      'conversionRateMicroUnitsPerEuro': serializer.toJson<int?>(
        conversionRateMicroUnitsPerEuro,
      ),
      'rulesJson': serializer.toJson<String>(rulesJson),
      'effectiveFrom': serializer.toJson<DateTime>(effectiveFrom),
      'effectiveTo': serializer.toJson<DateTime?>(effectiveTo),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LoyaltyProgram copyWith({
    String? id,
    Value<String?> operatorId = const Value.absent(),
    String? name,
    String? currencyType,
    Value<int?> conversionRateMicroUnitsPerEuro = const Value.absent(),
    String? rulesJson,
    DateTime? effectiveFrom,
    Value<DateTime?> effectiveTo = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => LoyaltyProgram(
    id: id ?? this.id,
    operatorId: operatorId.present ? operatorId.value : this.operatorId,
    name: name ?? this.name,
    currencyType: currencyType ?? this.currencyType,
    conversionRateMicroUnitsPerEuro: conversionRateMicroUnitsPerEuro.present
        ? conversionRateMicroUnitsPerEuro.value
        : this.conversionRateMicroUnitsPerEuro,
    rulesJson: rulesJson ?? this.rulesJson,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    effectiveTo: effectiveTo.present ? effectiveTo.value : this.effectiveTo,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  LoyaltyProgram copyWithCompanion(LoyaltyProgramsCompanion data) {
    return LoyaltyProgram(
      id: data.id.present ? data.id.value : this.id,
      operatorId: data.operatorId.present
          ? data.operatorId.value
          : this.operatorId,
      name: data.name.present ? data.name.value : this.name,
      currencyType: data.currencyType.present
          ? data.currencyType.value
          : this.currencyType,
      conversionRateMicroUnitsPerEuro:
          data.conversionRateMicroUnitsPerEuro.present
          ? data.conversionRateMicroUnitsPerEuro.value
          : this.conversionRateMicroUnitsPerEuro,
      rulesJson: data.rulesJson.present ? data.rulesJson.value : this.rulesJson,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      effectiveTo: data.effectiveTo.present
          ? data.effectiveTo.value
          : this.effectiveTo,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoyaltyProgram(')
          ..write('id: $id, ')
          ..write('operatorId: $operatorId, ')
          ..write('name: $name, ')
          ..write('currencyType: $currencyType, ')
          ..write(
            'conversionRateMicroUnitsPerEuro: $conversionRateMicroUnitsPerEuro, ',
          )
          ..write('rulesJson: $rulesJson, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operatorId,
    name,
    currencyType,
    conversionRateMicroUnitsPerEuro,
    rulesJson,
    effectiveFrom,
    effectiveTo,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoyaltyProgram &&
          other.id == this.id &&
          other.operatorId == this.operatorId &&
          other.name == this.name &&
          other.currencyType == this.currencyType &&
          other.conversionRateMicroUnitsPerEuro ==
              this.conversionRateMicroUnitsPerEuro &&
          other.rulesJson == this.rulesJson &&
          other.effectiveFrom == this.effectiveFrom &&
          other.effectiveTo == this.effectiveTo &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class LoyaltyProgramsCompanion extends UpdateCompanion<LoyaltyProgram> {
  final Value<String> id;
  final Value<String?> operatorId;
  final Value<String> name;
  final Value<String> currencyType;
  final Value<int?> conversionRateMicroUnitsPerEuro;
  final Value<String> rulesJson;
  final Value<DateTime> effectiveFrom;
  final Value<DateTime?> effectiveTo;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LoyaltyProgramsCompanion({
    this.id = const Value.absent(),
    this.operatorId = const Value.absent(),
    this.name = const Value.absent(),
    this.currencyType = const Value.absent(),
    this.conversionRateMicroUnitsPerEuro = const Value.absent(),
    this.rulesJson = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.effectiveTo = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoyaltyProgramsCompanion.insert({
    required String id,
    this.operatorId = const Value.absent(),
    required String name,
    this.currencyType = const Value.absent(),
    this.conversionRateMicroUnitsPerEuro = const Value.absent(),
    this.rulesJson = const Value.absent(),
    required DateTime effectiveFrom,
    this.effectiveTo = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       effectiveFrom = Value(effectiveFrom);
  static Insertable<LoyaltyProgram> custom({
    Expression<String>? id,
    Expression<String>? operatorId,
    Expression<String>? name,
    Expression<String>? currencyType,
    Expression<int>? conversionRateMicroUnitsPerEuro,
    Expression<String>? rulesJson,
    Expression<DateTime>? effectiveFrom,
    Expression<DateTime>? effectiveTo,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operatorId != null) 'operator_id': operatorId,
      if (name != null) 'name': name,
      if (currencyType != null) 'currency_type': currencyType,
      if (conversionRateMicroUnitsPerEuro != null)
        'conversion_rate_micro_units_per_euro': conversionRateMicroUnitsPerEuro,
      if (rulesJson != null) 'rules_json': rulesJson,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (effectiveTo != null) 'effective_to': effectiveTo,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoyaltyProgramsCompanion copyWith({
    Value<String>? id,
    Value<String?>? operatorId,
    Value<String>? name,
    Value<String>? currencyType,
    Value<int?>? conversionRateMicroUnitsPerEuro,
    Value<String>? rulesJson,
    Value<DateTime>? effectiveFrom,
    Value<DateTime?>? effectiveTo,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LoyaltyProgramsCompanion(
      id: id ?? this.id,
      operatorId: operatorId ?? this.operatorId,
      name: name ?? this.name,
      currencyType: currencyType ?? this.currencyType,
      conversionRateMicroUnitsPerEuro:
          conversionRateMicroUnitsPerEuro ??
          this.conversionRateMicroUnitsPerEuro,
      rulesJson: rulesJson ?? this.rulesJson,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      effectiveTo: effectiveTo ?? this.effectiveTo,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (operatorId.present) {
      map['operator_id'] = Variable<String>(operatorId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (currencyType.present) {
      map['currency_type'] = Variable<String>(currencyType.value);
    }
    if (conversionRateMicroUnitsPerEuro.present) {
      map['conversion_rate_micro_units_per_euro'] = Variable<int>(
        conversionRateMicroUnitsPerEuro.value,
      );
    }
    if (rulesJson.present) {
      map['rules_json'] = Variable<String>(rulesJson.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<DateTime>(effectiveFrom.value);
    }
    if (effectiveTo.present) {
      map['effective_to'] = Variable<DateTime>(effectiveTo.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoyaltyProgramsCompanion(')
          ..write('id: $id, ')
          ..write('operatorId: $operatorId, ')
          ..write('name: $name, ')
          ..write('currencyType: $currencyType, ')
          ..write(
            'conversionRateMicroUnitsPerEuro: $conversionRateMicroUnitsPerEuro, ',
          )
          ..write('rulesJson: $rulesJson, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoyaltyTransactionsTable extends LoyaltyTransactions
    with TableInfo<$LoyaltyTransactionsTable, LoyaltyTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoyaltyTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<String> programId = GeneratedColumn<String>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loyalty_programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMicroUnitsMeta = const VerificationMeta(
    'amountMicroUnits',
  );
  @override
  late final GeneratedColumn<int> amountMicroUnits = GeneratedColumn<int>(
    'amount_micro_units',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueCentsMeta = const VerificationMeta(
    'valueCents',
  );
  @override
  late final GeneratedColumn<int> valueCents = GeneratedColumn<int>(
    'value_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _expirationDateMeta = const VerificationMeta(
    'expirationDate',
  );
  @override
  late final GeneratedColumn<DateTime> expirationDate =
      GeneratedColumn<DateTime>(
        'expiration_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    transactionType,
    sourceType,
    sourceId,
    amountMicroUnits,
    valueCents,
    transactionDate,
    expirationDate,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loyalty_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoyaltyTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('amount_micro_units')) {
      context.handle(
        _amountMicroUnitsMeta,
        amountMicroUnits.isAcceptableOrUnknown(
          data['amount_micro_units']!,
          _amountMicroUnitsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMicroUnitsMeta);
    }
    if (data.containsKey('value_cents')) {
      context.handle(
        _valueCentsMeta,
        valueCents.isAcceptableOrUnknown(data['value_cents']!, _valueCentsMeta),
      );
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('expiration_date')) {
      context.handle(
        _expirationDateMeta,
        expirationDate.isAcceptableOrUnknown(
          data['expiration_date']!,
          _expirationDateMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoyaltyTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoyaltyTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_id'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      ),
      amountMicroUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_micro_units'],
      )!,
      valueCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value_cents'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      expirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiration_date'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LoyaltyTransactionsTable createAlias(String alias) {
    return $LoyaltyTransactionsTable(attachedDatabase, alias);
  }
}

class LoyaltyTransaction extends DataClass
    implements Insertable<LoyaltyTransaction> {
  final String id;
  final String programId;
  final String transactionType;
  final String? sourceType;
  final String? sourceId;
  final int amountMicroUnits;
  final int valueCents;
  final DateTime transactionDate;
  final DateTime? expirationDate;
  final String? notes;
  final DateTime createdAt;
  const LoyaltyTransaction({
    required this.id,
    required this.programId,
    required this.transactionType,
    this.sourceType,
    this.sourceId,
    required this.amountMicroUnits,
    required this.valueCents,
    required this.transactionDate,
    this.expirationDate,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['program_id'] = Variable<String>(programId);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || sourceType != null) {
      map['source_type'] = Variable<String>(sourceType);
    }
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<String>(sourceId);
    }
    map['amount_micro_units'] = Variable<int>(amountMicroUnits);
    map['value_cents'] = Variable<int>(valueCents);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    if (!nullToAbsent || expirationDate != null) {
      map['expiration_date'] = Variable<DateTime>(expirationDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LoyaltyTransactionsCompanion toCompanion(bool nullToAbsent) {
    return LoyaltyTransactionsCompanion(
      id: Value(id),
      programId: Value(programId),
      transactionType: Value(transactionType),
      sourceType: sourceType == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceType),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      amountMicroUnits: Value(amountMicroUnits),
      valueCents: Value(valueCents),
      transactionDate: Value(transactionDate),
      expirationDate: expirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expirationDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory LoyaltyTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoyaltyTransaction(
      id: serializer.fromJson<String>(json['id']),
      programId: serializer.fromJson<String>(json['programId']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      sourceType: serializer.fromJson<String?>(json['sourceType']),
      sourceId: serializer.fromJson<String?>(json['sourceId']),
      amountMicroUnits: serializer.fromJson<int>(json['amountMicroUnits']),
      valueCents: serializer.fromJson<int>(json['valueCents']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      expirationDate: serializer.fromJson<DateTime?>(json['expirationDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'programId': serializer.toJson<String>(programId),
      'transactionType': serializer.toJson<String>(transactionType),
      'sourceType': serializer.toJson<String?>(sourceType),
      'sourceId': serializer.toJson<String?>(sourceId),
      'amountMicroUnits': serializer.toJson<int>(amountMicroUnits),
      'valueCents': serializer.toJson<int>(valueCents),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'expirationDate': serializer.toJson<DateTime?>(expirationDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LoyaltyTransaction copyWith({
    String? id,
    String? programId,
    String? transactionType,
    Value<String?> sourceType = const Value.absent(),
    Value<String?> sourceId = const Value.absent(),
    int? amountMicroUnits,
    int? valueCents,
    DateTime? transactionDate,
    Value<DateTime?> expirationDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => LoyaltyTransaction(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    transactionType: transactionType ?? this.transactionType,
    sourceType: sourceType.present ? sourceType.value : this.sourceType,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    amountMicroUnits: amountMicroUnits ?? this.amountMicroUnits,
    valueCents: valueCents ?? this.valueCents,
    transactionDate: transactionDate ?? this.transactionDate,
    expirationDate: expirationDate.present
        ? expirationDate.value
        : this.expirationDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  LoyaltyTransaction copyWithCompanion(LoyaltyTransactionsCompanion data) {
    return LoyaltyTransaction(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      amountMicroUnits: data.amountMicroUnits.present
          ? data.amountMicroUnits.value
          : this.amountMicroUnits,
      valueCents: data.valueCents.present
          ? data.valueCents.value
          : this.valueCents,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      expirationDate: data.expirationDate.present
          ? data.expirationDate.value
          : this.expirationDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoyaltyTransaction(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('transactionType: $transactionType, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('amountMicroUnits: $amountMicroUnits, ')
          ..write('valueCents: $valueCents, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    transactionType,
    sourceType,
    sourceId,
    amountMicroUnits,
    valueCents,
    transactionDate,
    expirationDate,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoyaltyTransaction &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.transactionType == this.transactionType &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.amountMicroUnits == this.amountMicroUnits &&
          other.valueCents == this.valueCents &&
          other.transactionDate == this.transactionDate &&
          other.expirationDate == this.expirationDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class LoyaltyTransactionsCompanion extends UpdateCompanion<LoyaltyTransaction> {
  final Value<String> id;
  final Value<String> programId;
  final Value<String> transactionType;
  final Value<String?> sourceType;
  final Value<String?> sourceId;
  final Value<int> amountMicroUnits;
  final Value<int> valueCents;
  final Value<DateTime> transactionDate;
  final Value<DateTime?> expirationDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LoyaltyTransactionsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.amountMicroUnits = const Value.absent(),
    this.valueCents = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoyaltyTransactionsCompanion.insert({
    required String id,
    required String programId,
    required String transactionType,
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    required int amountMicroUnits,
    this.valueCents = const Value.absent(),
    required DateTime transactionDate,
    this.expirationDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       programId = Value(programId),
       transactionType = Value(transactionType),
       amountMicroUnits = Value(amountMicroUnits),
       transactionDate = Value(transactionDate);
  static Insertable<LoyaltyTransaction> custom({
    Expression<String>? id,
    Expression<String>? programId,
    Expression<String>? transactionType,
    Expression<String>? sourceType,
    Expression<String>? sourceId,
    Expression<int>? amountMicroUnits,
    Expression<int>? valueCents,
    Expression<DateTime>? transactionDate,
    Expression<DateTime>? expirationDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (transactionType != null) 'transaction_type': transactionType,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (amountMicroUnits != null) 'amount_micro_units': amountMicroUnits,
      if (valueCents != null) 'value_cents': valueCents,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (expirationDate != null) 'expiration_date': expirationDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoyaltyTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? programId,
    Value<String>? transactionType,
    Value<String?>? sourceType,
    Value<String?>? sourceId,
    Value<int>? amountMicroUnits,
    Value<int>? valueCents,
    Value<DateTime>? transactionDate,
    Value<DateTime?>? expirationDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LoyaltyTransactionsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      transactionType: transactionType ?? this.transactionType,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      amountMicroUnits: amountMicroUnits ?? this.amountMicroUnits,
      valueCents: valueCents ?? this.valueCents,
      transactionDate: transactionDate ?? this.transactionDate,
      expirationDate: expirationDate ?? this.expirationDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<String>(programId.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (amountMicroUnits.present) {
      map['amount_micro_units'] = Variable<int>(amountMicroUnits.value);
    }
    if (valueCents.present) {
      map['value_cents'] = Variable<int>(valueCents.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (expirationDate.present) {
      map['expiration_date'] = Variable<DateTime>(expirationDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoyaltyTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('transactionType: $transactionType, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('amountMicroUnits: $amountMicroUnits, ')
          ..write('valueCents: $valueCents, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleExpensesTable extends VehicleExpenses
    with TableInfo<$VehicleExpensesTable, VehicleExpense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _expenseTypeMeta = const VerificationMeta(
    'expenseType',
  );
  @override
  late final GeneratedColumn<String> expenseType = GeneratedColumn<String>(
    'expense_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expenseDateMeta = const VerificationMeta(
    'expenseDate',
  );
  @override
  late final GeneratedColumn<DateTime> expenseDate = GeneratedColumn<DateTime>(
    'expense_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mileageMetersMeta = const VerificationMeta(
    'mileageMeters',
  );
  @override
  late final GeneratedColumn<int> mileageMeters = GeneratedColumn<int>(
    'mileage_meters',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    expenseType,
    amountCents,
    expenseDate,
    mileageMeters,
    description,
    sourceType,
    sourceId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleExpense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('expense_type')) {
      context.handle(
        _expenseTypeMeta,
        expenseType.isAcceptableOrUnknown(
          data['expense_type']!,
          _expenseTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expenseTypeMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('expense_date')) {
      context.handle(
        _expenseDateMeta,
        expenseDate.isAcceptableOrUnknown(
          data['expense_date']!,
          _expenseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    if (data.containsKey('mileage_meters')) {
      context.handle(
        _mileageMetersMeta,
        mileageMeters.isAcceptableOrUnknown(
          data['mileage_meters']!,
          _mileageMetersMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleExpense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleExpense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      expenseType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expense_type'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      expenseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expense_date'],
      )!,
      mileageMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mileage_meters'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VehicleExpensesTable createAlias(String alias) {
    return $VehicleExpensesTable(attachedDatabase, alias);
  }
}

class VehicleExpense extends DataClass implements Insertable<VehicleExpense> {
  final String id;
  final String vehicleId;
  final String expenseType;
  final int amountCents;
  final DateTime expenseDate;
  final int? mileageMeters;
  final String? description;
  final String? sourceType;
  final String? sourceId;
  final DateTime createdAt;
  const VehicleExpense({
    required this.id,
    required this.vehicleId,
    required this.expenseType,
    required this.amountCents,
    required this.expenseDate,
    this.mileageMeters,
    this.description,
    this.sourceType,
    this.sourceId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['expense_type'] = Variable<String>(expenseType);
    map['amount_cents'] = Variable<int>(amountCents);
    map['expense_date'] = Variable<DateTime>(expenseDate);
    if (!nullToAbsent || mileageMeters != null) {
      map['mileage_meters'] = Variable<int>(mileageMeters);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || sourceType != null) {
      map['source_type'] = Variable<String>(sourceType);
    }
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<String>(sourceId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VehicleExpensesCompanion toCompanion(bool nullToAbsent) {
    return VehicleExpensesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      expenseType: Value(expenseType),
      amountCents: Value(amountCents),
      expenseDate: Value(expenseDate),
      mileageMeters: mileageMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(mileageMeters),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      sourceType: sourceType == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceType),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      createdAt: Value(createdAt),
    );
  }

  factory VehicleExpense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleExpense(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      expenseType: serializer.fromJson<String>(json['expenseType']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      expenseDate: serializer.fromJson<DateTime>(json['expenseDate']),
      mileageMeters: serializer.fromJson<int?>(json['mileageMeters']),
      description: serializer.fromJson<String?>(json['description']),
      sourceType: serializer.fromJson<String?>(json['sourceType']),
      sourceId: serializer.fromJson<String?>(json['sourceId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'expenseType': serializer.toJson<String>(expenseType),
      'amountCents': serializer.toJson<int>(amountCents),
      'expenseDate': serializer.toJson<DateTime>(expenseDate),
      'mileageMeters': serializer.toJson<int?>(mileageMeters),
      'description': serializer.toJson<String?>(description),
      'sourceType': serializer.toJson<String?>(sourceType),
      'sourceId': serializer.toJson<String?>(sourceId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VehicleExpense copyWith({
    String? id,
    String? vehicleId,
    String? expenseType,
    int? amountCents,
    DateTime? expenseDate,
    Value<int?> mileageMeters = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> sourceType = const Value.absent(),
    Value<String?> sourceId = const Value.absent(),
    DateTime? createdAt,
  }) => VehicleExpense(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    expenseType: expenseType ?? this.expenseType,
    amountCents: amountCents ?? this.amountCents,
    expenseDate: expenseDate ?? this.expenseDate,
    mileageMeters: mileageMeters.present
        ? mileageMeters.value
        : this.mileageMeters,
    description: description.present ? description.value : this.description,
    sourceType: sourceType.present ? sourceType.value : this.sourceType,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    createdAt: createdAt ?? this.createdAt,
  );
  VehicleExpense copyWithCompanion(VehicleExpensesCompanion data) {
    return VehicleExpense(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      expenseType: data.expenseType.present
          ? data.expenseType.value
          : this.expenseType,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      expenseDate: data.expenseDate.present
          ? data.expenseDate.value
          : this.expenseDate,
      mileageMeters: data.mileageMeters.present
          ? data.mileageMeters.value
          : this.mileageMeters,
      description: data.description.present
          ? data.description.value
          : this.description,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleExpense(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('expenseType: $expenseType, ')
          ..write('amountCents: $amountCents, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('mileageMeters: $mileageMeters, ')
          ..write('description: $description, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    expenseType,
    amountCents,
    expenseDate,
    mileageMeters,
    description,
    sourceType,
    sourceId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleExpense &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.expenseType == this.expenseType &&
          other.amountCents == this.amountCents &&
          other.expenseDate == this.expenseDate &&
          other.mileageMeters == this.mileageMeters &&
          other.description == this.description &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.createdAt == this.createdAt);
}

class VehicleExpensesCompanion extends UpdateCompanion<VehicleExpense> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> expenseType;
  final Value<int> amountCents;
  final Value<DateTime> expenseDate;
  final Value<int?> mileageMeters;
  final Value<String?> description;
  final Value<String?> sourceType;
  final Value<String?> sourceId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const VehicleExpensesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.expenseType = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.mileageMeters = const Value.absent(),
    this.description = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleExpensesCompanion.insert({
    required String id,
    required String vehicleId,
    required String expenseType,
    required int amountCents,
    required DateTime expenseDate,
    this.mileageMeters = const Value.absent(),
    this.description = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       expenseType = Value(expenseType),
       amountCents = Value(amountCents),
       expenseDate = Value(expenseDate);
  static Insertable<VehicleExpense> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? expenseType,
    Expression<int>? amountCents,
    Expression<DateTime>? expenseDate,
    Expression<int>? mileageMeters,
    Expression<String>? description,
    Expression<String>? sourceType,
    Expression<String>? sourceId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (expenseType != null) 'expense_type': expenseType,
      if (amountCents != null) 'amount_cents': amountCents,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (mileageMeters != null) 'mileage_meters': mileageMeters,
      if (description != null) 'description': description,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleExpensesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? expenseType,
    Value<int>? amountCents,
    Value<DateTime>? expenseDate,
    Value<int?>? mileageMeters,
    Value<String?>? description,
    Value<String?>? sourceType,
    Value<String?>? sourceId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return VehicleExpensesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      expenseType: expenseType ?? this.expenseType,
      amountCents: amountCents ?? this.amountCents,
      expenseDate: expenseDate ?? this.expenseDate,
      mileageMeters: mileageMeters ?? this.mileageMeters,
      description: description ?? this.description,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (expenseType.present) {
      map['expense_type'] = Variable<String>(expenseType.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<DateTime>(expenseDate.value);
    }
    if (mileageMeters.present) {
      map['mileage_meters'] = Variable<int>(mileageMeters.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleExpensesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('expenseType: $expenseType, ')
          ..write('amountCents: $amountCents, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('mileageMeters: $mileageMeters, ')
          ..write('description: $description, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  @override
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [key, valueJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String valueJson;
  final DateTime updatedAt;
  const Setting({
    required this.key,
    required this.valueJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value_json'] = Variable<String>(valueJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      key: Value(key),
      valueJson: Value(valueJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      valueJson: serializer.fromJson<String>(json['valueJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'valueJson': serializer.toJson<String>(valueJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Setting copyWith({String? key, String? valueJson, DateTime? updatedAt}) =>
      Setting(
        key: key ?? this.key,
        valueJson: valueJson ?? this.valueJson,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('valueJson: $valueJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, valueJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.key == this.key &&
          other.valueJson == this.valueJson &&
          other.updatedAt == this.updatedAt);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> valueJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    this.valueJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? valueJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (valueJson != null) 'value_json': valueJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? valueJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      valueJson: valueJson ?? this.valueJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('valueJson: $valueJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DataImportsTable extends DataImports
    with TableInfo<$DataImportsTable, DataImport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DataImportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importDateMeta = const VerificationMeta(
    'importDate',
  );
  @override
  late final GeneratedColumn<DateTime> importDate = GeneratedColumn<DateTime>(
    'import_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedCountMeta = const VerificationMeta(
    'importedCount',
  );
  @override
  late final GeneratedColumn<int> importedCount = GeneratedColumn<int>(
    'imported_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    source,
    importDate,
    status,
    importedCount,
    errorMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'data_imports';
  @override
  VerificationContext validateIntegrity(
    Insertable<DataImport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('import_date')) {
      context.handle(
        _importDateMeta,
        importDate.isAcceptableOrUnknown(data['import_date']!, _importDateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('imported_count')) {
      context.handle(
        _importedCountMeta,
        importedCount.isAcceptableOrUnknown(
          data['imported_count']!,
          _importedCountMeta,
        ),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DataImport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DataImport(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      importDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}import_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      importedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_count'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
    );
  }

  @override
  $DataImportsTable createAlias(String alias) {
    return $DataImportsTable(attachedDatabase, alias);
  }
}

class DataImport extends DataClass implements Insertable<DataImport> {
  final String id;
  final String source;
  final DateTime importDate;
  final String status;
  final int importedCount;
  final String? errorMessage;
  const DataImport({
    required this.id,
    required this.source,
    required this.importDate,
    required this.status,
    required this.importedCount,
    this.errorMessage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source'] = Variable<String>(source);
    map['import_date'] = Variable<DateTime>(importDate);
    map['status'] = Variable<String>(status);
    map['imported_count'] = Variable<int>(importedCount);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    return map;
  }

  DataImportsCompanion toCompanion(bool nullToAbsent) {
    return DataImportsCompanion(
      id: Value(id),
      source: Value(source),
      importDate: Value(importDate),
      status: Value(status),
      importedCount: Value(importedCount),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
    );
  }

  factory DataImport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DataImport(
      id: serializer.fromJson<String>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      importDate: serializer.fromJson<DateTime>(json['importDate']),
      status: serializer.fromJson<String>(json['status']),
      importedCount: serializer.fromJson<int>(json['importedCount']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'source': serializer.toJson<String>(source),
      'importDate': serializer.toJson<DateTime>(importDate),
      'status': serializer.toJson<String>(status),
      'importedCount': serializer.toJson<int>(importedCount),
      'errorMessage': serializer.toJson<String?>(errorMessage),
    };
  }

  DataImport copyWith({
    String? id,
    String? source,
    DateTime? importDate,
    String? status,
    int? importedCount,
    Value<String?> errorMessage = const Value.absent(),
  }) => DataImport(
    id: id ?? this.id,
    source: source ?? this.source,
    importDate: importDate ?? this.importDate,
    status: status ?? this.status,
    importedCount: importedCount ?? this.importedCount,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
  );
  DataImport copyWithCompanion(DataImportsCompanion data) {
    return DataImport(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      importDate: data.importDate.present
          ? data.importDate.value
          : this.importDate,
      status: data.status.present ? data.status.value : this.status,
      importedCount: data.importedCount.present
          ? data.importedCount.value
          : this.importedCount,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DataImport(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('importDate: $importDate, ')
          ..write('status: $status, ')
          ..write('importedCount: $importedCount, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, source, importDate, status, importedCount, errorMessage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DataImport &&
          other.id == this.id &&
          other.source == this.source &&
          other.importDate == this.importDate &&
          other.status == this.status &&
          other.importedCount == this.importedCount &&
          other.errorMessage == this.errorMessage);
}

class DataImportsCompanion extends UpdateCompanion<DataImport> {
  final Value<String> id;
  final Value<String> source;
  final Value<DateTime> importDate;
  final Value<String> status;
  final Value<int> importedCount;
  final Value<String?> errorMessage;
  final Value<int> rowid;
  const DataImportsCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.importDate = const Value.absent(),
    this.status = const Value.absent(),
    this.importedCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DataImportsCompanion.insert({
    required String id,
    required String source,
    this.importDate = const Value.absent(),
    required String status,
    this.importedCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       source = Value(source),
       status = Value(status);
  static Insertable<DataImport> custom({
    Expression<String>? id,
    Expression<String>? source,
    Expression<DateTime>? importDate,
    Expression<String>? status,
    Expression<int>? importedCount,
    Expression<String>? errorMessage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (importDate != null) 'import_date': importDate,
      if (status != null) 'status': status,
      if (importedCount != null) 'imported_count': importedCount,
      if (errorMessage != null) 'error_message': errorMessage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DataImportsCompanion copyWith({
    Value<String>? id,
    Value<String>? source,
    Value<DateTime>? importDate,
    Value<String>? status,
    Value<int>? importedCount,
    Value<String?>? errorMessage,
    Value<int>? rowid,
  }) {
    return DataImportsCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      importDate: importDate ?? this.importDate,
      status: status ?? this.status,
      importedCount: importedCount ?? this.importedCount,
      errorMessage: errorMessage ?? this.errorMessage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (importDate.present) {
      map['import_date'] = Variable<DateTime>(importDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (importedCount.present) {
      map['imported_count'] = Variable<int>(importedCount.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DataImportsCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('importDate: $importDate, ')
          ..write('status: $status, ')
          ..write('importedCount: $importedCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beforeJsonMeta = const VerificationMeta(
    'beforeJson',
  );
  @override
  late final GeneratedColumn<String> beforeJson = GeneratedColumn<String>(
    'before_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _afterJsonMeta = const VerificationMeta(
    'afterJson',
  );
  @override
  late final GeneratedColumn<String> afterJson = GeneratedColumn<String>(
    'after_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    action,
    beforeJson,
    afterJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('before_json')) {
      context.handle(
        _beforeJsonMeta,
        beforeJson.isAcceptableOrUnknown(data['before_json']!, _beforeJsonMeta),
      );
    }
    if (data.containsKey('after_json')) {
      context.handle(
        _afterJsonMeta,
        afterJson.isAcceptableOrUnknown(data['after_json']!, _afterJsonMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      beforeJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}before_json'],
      ),
      afterJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}after_json'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String entityType;
  final String entityId;
  final String action;
  final String? beforeJson;
  final String? afterJson;
  final DateTime createdAt;
  const AuditLog({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.action,
    this.beforeJson,
    this.afterJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || beforeJson != null) {
      map['before_json'] = Variable<String>(beforeJson);
    }
    if (!nullToAbsent || afterJson != null) {
      map['after_json'] = Variable<String>(afterJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      beforeJson: beforeJson == null && nullToAbsent
          ? const Value.absent()
          : Value(beforeJson),
      afterJson: afterJson == null && nullToAbsent
          ? const Value.absent()
          : Value(afterJson),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      beforeJson: serializer.fromJson<String?>(json['beforeJson']),
      afterJson: serializer.fromJson<String?>(json['afterJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'beforeJson': serializer.toJson<String?>(beforeJson),
      'afterJson': serializer.toJson<String?>(afterJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLog copyWith({
    String? id,
    String? entityType,
    String? entityId,
    String? action,
    Value<String?> beforeJson = const Value.absent(),
    Value<String?> afterJson = const Value.absent(),
    DateTime? createdAt,
  }) => AuditLog(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    beforeJson: beforeJson.present ? beforeJson.value : this.beforeJson,
    afterJson: afterJson.present ? afterJson.value : this.afterJson,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      beforeJson: data.beforeJson.present
          ? data.beforeJson.value
          : this.beforeJson,
      afterJson: data.afterJson.present ? data.afterJson.value : this.afterJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeJson: $beforeJson, ')
          ..write('afterJson: $afterJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    action,
    beforeJson,
    afterJson,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.beforeJson == this.beforeJson &&
          other.afterJson == this.afterJson &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> beforeJson;
  final Value<String?> afterJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.beforeJson = const Value.absent(),
    this.afterJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String action,
    this.beforeJson = const Value.absent(),
    this.afterJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityId = Value(entityId),
       action = Value(action);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? beforeJson,
    Expression<String>? afterJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (beforeJson != null) 'before_json': beforeJson,
      if (afterJson != null) 'after_json': afterJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? action,
    Value<String?>? beforeJson,
    Value<String?>? afterJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      beforeJson: beforeJson ?? this.beforeJson,
      afterJson: afterJson ?? this.afterJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (beforeJson.present) {
      map['before_json'] = Variable<String>(beforeJson.value);
    }
    if (afterJson.present) {
      map['after_json'] = Variable<String>(afterJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeJson: $beforeJson, ')
          ..write('afterJson: $afterJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $MileageScalesTable mileageScales = $MileageScalesTable(this);
  late final $MileageScaleBracketsTable mileageScaleBrackets =
      $MileageScaleBracketsTable(this);
  late final $TripsTable trips = $TripsTable(this);
  late final $OperatorsTable operators = $OperatorsTable(this);
  late final $StationsTable stations = $StationsTable(this);
  late final $TariffsTable tariffs = $TariffsTable(this);
  late final $ChargingSessionsTable chargingSessions = $ChargingSessionsTable(
    this,
  );
  late final $FuelSessionsTable fuelSessions = $FuelSessionsTable(this);
  late final $LoyaltyProgramsTable loyaltyPrograms = $LoyaltyProgramsTable(
    this,
  );
  late final $LoyaltyTransactionsTable loyaltyTransactions =
      $LoyaltyTransactionsTable(this);
  late final $VehicleExpensesTable vehicleExpenses = $VehicleExpensesTable(
    this,
  );
  late final $SettingsTable settings = $SettingsTable(this);
  late final $DataImportsTable dataImports = $DataImportsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicles,
    mileageScales,
    mileageScaleBrackets,
    trips,
    operators,
    stations,
    tariffs,
    chargingSessions,
    fuelSessions,
    loyaltyPrograms,
    loyaltyTransactions,
    vehicleExpenses,
    settings,
    dataImports,
    auditLogs,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'mileage_scales',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mileage_scale_brackets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trips', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'operators',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('stations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'stations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tariffs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('charging_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fuel_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'loyalty_programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('loyalty_transactions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_expenses', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      required String id,
      required String name,
      Value<String> brand,
      Value<String> model,
      Value<int?> year,
      Value<String?> registration,
      required String energyType,
      Value<int?> fiscalPower,
      Value<int> currentMileageMeters,
      Value<int?> odometerOffsetMeters,
      Value<int?> currentBatteryPermille,
      Value<bool> professionalUse,
      Value<int?> batteryCapacityWh,
      Value<int?> batteryUsableWh,
      Value<int?> wltpRangeMeters,
      Value<int?> referenceConsumptionWhPerKm,
      Value<int?> tankCapacityMl,
      Value<String?> fuelType,
      Value<int?> batteryDegradationPermille,
      Value<int?> chargingLossPermille,
      Value<double?> temperatureReferenceCelsius,
      Value<bool> hasLease,
      Value<int> leaseMonthlyPaymentCents,
      Value<DateTime?> leaseContractEndDate,
      Value<int?> leaseMileageLimitMeters,
      Value<int?> leasePenaltyCentsPerKm,
      Value<bool> archived,
      Value<DateTime?> serviceDate,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> brand,
      Value<String> model,
      Value<int?> year,
      Value<String?> registration,
      Value<String> energyType,
      Value<int?> fiscalPower,
      Value<int> currentMileageMeters,
      Value<int?> odometerOffsetMeters,
      Value<int?> currentBatteryPermille,
      Value<bool> professionalUse,
      Value<int?> batteryCapacityWh,
      Value<int?> batteryUsableWh,
      Value<int?> wltpRangeMeters,
      Value<int?> referenceConsumptionWhPerKm,
      Value<int?> tankCapacityMl,
      Value<String?> fuelType,
      Value<int?> batteryDegradationPermille,
      Value<int?> chargingLossPermille,
      Value<double?> temperatureReferenceCelsius,
      Value<bool> hasLease,
      Value<int> leaseMonthlyPaymentCents,
      Value<DateTime?> leaseContractEndDate,
      Value<int?> leaseMileageLimitMeters,
      Value<int?> leasePenaltyCentsPerKm,
      Value<bool> archived,
      Value<DateTime?> serviceDate,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$VehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TripsTable, List<Trip>> _tripsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.trips,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.trips.vehicleId),
  );

  $$TripsTableProcessedTableManager get tripsRefs {
    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChargingSessionsTable, List<ChargingSession>>
  _chargingSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chargingSessions,
    aliasName: $_aliasNameGenerator(
      db.vehicles.id,
      db.chargingSessions.vehicleId,
    ),
  );

  $$ChargingSessionsTableProcessedTableManager get chargingSessionsRefs {
    final manager = $$ChargingSessionsTableTableManager(
      $_db,
      $_db.chargingSessions,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chargingSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FuelSessionsTable, List<FuelSession>>
  _fuelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fuelSessions,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.fuelSessions.vehicleId),
  );

  $$FuelSessionsTableProcessedTableManager get fuelSessionsRefs {
    final manager = $$FuelSessionsTableTableManager(
      $_db,
      $_db.fuelSessions,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fuelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VehicleExpensesTable, List<VehicleExpense>>
  _vehicleExpensesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vehicleExpenses,
    aliasName: $_aliasNameGenerator(
      db.vehicles.id,
      db.vehicleExpenses.vehicleId,
    ),
  );

  $$VehicleExpensesTableProcessedTableManager get vehicleExpensesRefs {
    final manager = $$VehicleExpensesTableTableManager(
      $_db,
      $_db.vehicleExpenses,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleExpensesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiscalPower => $composableBuilder(
    column: $table.fiscalPower,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentMileageMeters => $composableBuilder(
    column: $table.currentMileageMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerOffsetMeters => $composableBuilder(
    column: $table.odometerOffsetMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentBatteryPermille => $composableBuilder(
    column: $table.currentBatteryPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get professionalUse => $composableBuilder(
    column: $table.professionalUse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryCapacityWh => $composableBuilder(
    column: $table.batteryCapacityWh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryUsableWh => $composableBuilder(
    column: $table.batteryUsableWh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wltpRangeMeters => $composableBuilder(
    column: $table.wltpRangeMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get referenceConsumptionWhPerKm => $composableBuilder(
    column: $table.referenceConsumptionWhPerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tankCapacityMl => $composableBuilder(
    column: $table.tankCapacityMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryDegradationPermille => $composableBuilder(
    column: $table.batteryDegradationPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chargingLossPermille => $composableBuilder(
    column: $table.chargingLossPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperatureReferenceCelsius => $composableBuilder(
    column: $table.temperatureReferenceCelsius,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasLease => $composableBuilder(
    column: $table.hasLease,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leaseMonthlyPaymentCents => $composableBuilder(
    column: $table.leaseMonthlyPaymentCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get leaseContractEndDate => $composableBuilder(
    column: $table.leaseContractEndDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leaseMileageLimitMeters => $composableBuilder(
    column: $table.leaseMileageLimitMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leasePenaltyCentsPerKm => $composableBuilder(
    column: $table.leasePenaltyCentsPerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> tripsRefs(
    Expression<bool> Function($$TripsTableFilterComposer f) f,
  ) {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chargingSessionsRefs(
    Expression<bool> Function($$ChargingSessionsTableFilterComposer f) f,
  ) {
    final $$ChargingSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableFilterComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fuelSessionsRefs(
    Expression<bool> Function($$FuelSessionsTableFilterComposer f) f,
  ) {
    final $$FuelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.fuelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vehicleExpensesRefs(
    Expression<bool> Function($$VehicleExpensesTableFilterComposer f) f,
  ) {
    final $$VehicleExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleExpenses,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleExpensesTableFilterComposer(
            $db: $db,
            $table: $db.vehicleExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiscalPower => $composableBuilder(
    column: $table.fiscalPower,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentMileageMeters => $composableBuilder(
    column: $table.currentMileageMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerOffsetMeters => $composableBuilder(
    column: $table.odometerOffsetMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentBatteryPermille => $composableBuilder(
    column: $table.currentBatteryPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get professionalUse => $composableBuilder(
    column: $table.professionalUse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryCapacityWh => $composableBuilder(
    column: $table.batteryCapacityWh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryUsableWh => $composableBuilder(
    column: $table.batteryUsableWh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wltpRangeMeters => $composableBuilder(
    column: $table.wltpRangeMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get referenceConsumptionWhPerKm => $composableBuilder(
    column: $table.referenceConsumptionWhPerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tankCapacityMl => $composableBuilder(
    column: $table.tankCapacityMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryDegradationPermille => $composableBuilder(
    column: $table.batteryDegradationPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chargingLossPermille => $composableBuilder(
    column: $table.chargingLossPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperatureReferenceCelsius => $composableBuilder(
    column: $table.temperatureReferenceCelsius,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasLease => $composableBuilder(
    column: $table.hasLease,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leaseMonthlyPaymentCents => $composableBuilder(
    column: $table.leaseMonthlyPaymentCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get leaseContractEndDate => $composableBuilder(
    column: $table.leaseContractEndDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leaseMileageLimitMeters => $composableBuilder(
    column: $table.leaseMileageLimitMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leasePenaltyCentsPerKm => $composableBuilder(
    column: $table.leasePenaltyCentsPerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fiscalPower => $composableBuilder(
    column: $table.fiscalPower,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentMileageMeters => $composableBuilder(
    column: $table.currentMileageMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerOffsetMeters => $composableBuilder(
    column: $table.odometerOffsetMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentBatteryPermille => $composableBuilder(
    column: $table.currentBatteryPermille,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get professionalUse => $composableBuilder(
    column: $table.professionalUse,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batteryCapacityWh => $composableBuilder(
    column: $table.batteryCapacityWh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batteryUsableWh => $composableBuilder(
    column: $table.batteryUsableWh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wltpRangeMeters => $composableBuilder(
    column: $table.wltpRangeMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get referenceConsumptionWhPerKm => $composableBuilder(
    column: $table.referenceConsumptionWhPerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tankCapacityMl => $composableBuilder(
    column: $table.tankCapacityMl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<int> get batteryDegradationPermille => $composableBuilder(
    column: $table.batteryDegradationPermille,
    builder: (column) => column,
  );

  GeneratedColumn<int> get chargingLossPermille => $composableBuilder(
    column: $table.chargingLossPermille,
    builder: (column) => column,
  );

  GeneratedColumn<double> get temperatureReferenceCelsius => $composableBuilder(
    column: $table.temperatureReferenceCelsius,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasLease =>
      $composableBuilder(column: $table.hasLease, builder: (column) => column);

  GeneratedColumn<int> get leaseMonthlyPaymentCents => $composableBuilder(
    column: $table.leaseMonthlyPaymentCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get leaseContractEndDate => $composableBuilder(
    column: $table.leaseContractEndDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leaseMileageLimitMeters => $composableBuilder(
    column: $table.leaseMileageLimitMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leasePenaltyCentsPerKm => $composableBuilder(
    column: $table.leasePenaltyCentsPerKm,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> tripsRefs<T extends Object>(
    Expression<T> Function($$TripsTableAnnotationComposer a) f,
  ) {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chargingSessionsRefs<T extends Object>(
    Expression<T> Function($$ChargingSessionsTableAnnotationComposer a) f,
  ) {
    final $$ChargingSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fuelSessionsRefs<T extends Object>(
    Expression<T> Function($$FuelSessionsTableAnnotationComposer a) f,
  ) {
    final $$FuelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.fuelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vehicleExpensesRefs<T extends Object>(
    Expression<T> Function($$VehicleExpensesTableAnnotationComposer a) f,
  ) {
    final $$VehicleExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleExpenses,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicleExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          Vehicle,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (Vehicle, $$VehiclesTableReferences),
          Vehicle,
          PrefetchHooks Function({
            bool tripsRefs,
            bool chargingSessionsRefs,
            bool fuelSessionsRefs,
            bool vehicleExpensesRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> registration = const Value.absent(),
                Value<String> energyType = const Value.absent(),
                Value<int?> fiscalPower = const Value.absent(),
                Value<int> currentMileageMeters = const Value.absent(),
                Value<int?> odometerOffsetMeters = const Value.absent(),
                Value<int?> currentBatteryPermille = const Value.absent(),
                Value<bool> professionalUse = const Value.absent(),
                Value<int?> batteryCapacityWh = const Value.absent(),
                Value<int?> batteryUsableWh = const Value.absent(),
                Value<int?> wltpRangeMeters = const Value.absent(),
                Value<int?> referenceConsumptionWhPerKm = const Value.absent(),
                Value<int?> tankCapacityMl = const Value.absent(),
                Value<String?> fuelType = const Value.absent(),
                Value<int?> batteryDegradationPermille = const Value.absent(),
                Value<int?> chargingLossPermille = const Value.absent(),
                Value<double?> temperatureReferenceCelsius =
                    const Value.absent(),
                Value<bool> hasLease = const Value.absent(),
                Value<int> leaseMonthlyPaymentCents = const Value.absent(),
                Value<DateTime?> leaseContractEndDate = const Value.absent(),
                Value<int?> leaseMileageLimitMeters = const Value.absent(),
                Value<int?> leasePenaltyCentsPerKm = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<DateTime?> serviceDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                brand: brand,
                model: model,
                year: year,
                registration: registration,
                energyType: energyType,
                fiscalPower: fiscalPower,
                currentMileageMeters: currentMileageMeters,
                odometerOffsetMeters: odometerOffsetMeters,
                currentBatteryPermille: currentBatteryPermille,
                professionalUse: professionalUse,
                batteryCapacityWh: batteryCapacityWh,
                batteryUsableWh: batteryUsableWh,
                wltpRangeMeters: wltpRangeMeters,
                referenceConsumptionWhPerKm: referenceConsumptionWhPerKm,
                tankCapacityMl: tankCapacityMl,
                fuelType: fuelType,
                batteryDegradationPermille: batteryDegradationPermille,
                chargingLossPermille: chargingLossPermille,
                temperatureReferenceCelsius: temperatureReferenceCelsius,
                hasLease: hasLease,
                leaseMonthlyPaymentCents: leaseMonthlyPaymentCents,
                leaseContractEndDate: leaseContractEndDate,
                leaseMileageLimitMeters: leaseMileageLimitMeters,
                leasePenaltyCentsPerKm: leasePenaltyCentsPerKm,
                archived: archived,
                serviceDate: serviceDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> brand = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> registration = const Value.absent(),
                required String energyType,
                Value<int?> fiscalPower = const Value.absent(),
                Value<int> currentMileageMeters = const Value.absent(),
                Value<int?> odometerOffsetMeters = const Value.absent(),
                Value<int?> currentBatteryPermille = const Value.absent(),
                Value<bool> professionalUse = const Value.absent(),
                Value<int?> batteryCapacityWh = const Value.absent(),
                Value<int?> batteryUsableWh = const Value.absent(),
                Value<int?> wltpRangeMeters = const Value.absent(),
                Value<int?> referenceConsumptionWhPerKm = const Value.absent(),
                Value<int?> tankCapacityMl = const Value.absent(),
                Value<String?> fuelType = const Value.absent(),
                Value<int?> batteryDegradationPermille = const Value.absent(),
                Value<int?> chargingLossPermille = const Value.absent(),
                Value<double?> temperatureReferenceCelsius =
                    const Value.absent(),
                Value<bool> hasLease = const Value.absent(),
                Value<int> leaseMonthlyPaymentCents = const Value.absent(),
                Value<DateTime?> leaseContractEndDate = const Value.absent(),
                Value<int?> leaseMileageLimitMeters = const Value.absent(),
                Value<int?> leasePenaltyCentsPerKm = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<DateTime?> serviceDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                brand: brand,
                model: model,
                year: year,
                registration: registration,
                energyType: energyType,
                fiscalPower: fiscalPower,
                currentMileageMeters: currentMileageMeters,
                odometerOffsetMeters: odometerOffsetMeters,
                currentBatteryPermille: currentBatteryPermille,
                professionalUse: professionalUse,
                batteryCapacityWh: batteryCapacityWh,
                batteryUsableWh: batteryUsableWh,
                wltpRangeMeters: wltpRangeMeters,
                referenceConsumptionWhPerKm: referenceConsumptionWhPerKm,
                tankCapacityMl: tankCapacityMl,
                fuelType: fuelType,
                batteryDegradationPermille: batteryDegradationPermille,
                chargingLossPermille: chargingLossPermille,
                temperatureReferenceCelsius: temperatureReferenceCelsius,
                hasLease: hasLease,
                leaseMonthlyPaymentCents: leaseMonthlyPaymentCents,
                leaseContractEndDate: leaseContractEndDate,
                leaseMileageLimitMeters: leaseMileageLimitMeters,
                leasePenaltyCentsPerKm: leasePenaltyCentsPerKm,
                archived: archived,
                serviceDate: serviceDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tripsRefs = false,
                chargingSessionsRefs = false,
                fuelSessionsRefs = false,
                vehicleExpensesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (tripsRefs) db.trips,
                    if (chargingSessionsRefs) db.chargingSessions,
                    if (fuelSessionsRefs) db.fuelSessions,
                    if (vehicleExpensesRefs) db.vehicleExpenses,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (tripsRefs)
                        await $_getPrefetchedData<
                          Vehicle,
                          $VehiclesTable,
                          Trip
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._tripsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).tripsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (chargingSessionsRefs)
                        await $_getPrefetchedData<
                          Vehicle,
                          $VehiclesTable,
                          ChargingSession
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._chargingSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).chargingSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (fuelSessionsRefs)
                        await $_getPrefetchedData<
                          Vehicle,
                          $VehiclesTable,
                          FuelSession
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._fuelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).fuelSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (vehicleExpensesRefs)
                        await $_getPrefetchedData<
                          Vehicle,
                          $VehiclesTable,
                          VehicleExpense
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehicleExpensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleExpensesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      Vehicle,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (Vehicle, $$VehiclesTableReferences),
      Vehicle,
      PrefetchHooks Function({
        bool tripsRefs,
        bool chargingSessionsRefs,
        bool fuelSessionsRefs,
        bool vehicleExpensesRefs,
      })
    >;
typedef $$MileageScalesTableCreateCompanionBuilder =
    MileageScalesCompanion Function({
      required String id,
      required String name,
      required String scaleType,
      Value<int?> fiscalYear,
      required DateTime effectiveFrom,
      Value<DateTime?> effectiveTo,
      Value<String?> vehicleCategory,
      Value<String?> formulaType,
      Value<String> configurationJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$MileageScalesTableUpdateCompanionBuilder =
    MileageScalesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> scaleType,
      Value<int?> fiscalYear,
      Value<DateTime> effectiveFrom,
      Value<DateTime?> effectiveTo,
      Value<String?> vehicleCategory,
      Value<String?> formulaType,
      Value<String> configurationJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$MileageScalesTableReferences
    extends BaseReferences<_$AppDatabase, $MileageScalesTable, MileageScale> {
  $$MileageScalesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $MileageScaleBracketsTable,
    List<MileageScaleBracket>
  >
  _mileageScaleBracketsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mileageScaleBrackets,
        aliasName: $_aliasNameGenerator(
          db.mileageScales.id,
          db.mileageScaleBrackets.scaleId,
        ),
      );

  $$MileageScaleBracketsTableProcessedTableManager
  get mileageScaleBracketsRefs {
    final manager = $$MileageScaleBracketsTableTableManager(
      $_db,
      $_db.mileageScaleBrackets,
    ).filter((f) => f.scaleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mileageScaleBracketsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripsTable, List<Trip>> _tripsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.trips,
    aliasName: $_aliasNameGenerator(db.mileageScales.id, db.trips.scaleId),
  );

  $$TripsTableProcessedTableManager get tripsRefs {
    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.scaleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MileageScalesTableFilterComposer
    extends Composer<_$AppDatabase, $MileageScalesTable> {
  $$MileageScalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scaleType => $composableBuilder(
    column: $table.scaleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiscalYear => $composableBuilder(
    column: $table.fiscalYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleCategory => $composableBuilder(
    column: $table.vehicleCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get formulaType => $composableBuilder(
    column: $table.formulaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get configurationJson => $composableBuilder(
    column: $table.configurationJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mileageScaleBracketsRefs(
    Expression<bool> Function($$MileageScaleBracketsTableFilterComposer f) f,
  ) {
    final $$MileageScaleBracketsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mileageScaleBrackets,
      getReferencedColumn: (t) => t.scaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScaleBracketsTableFilterComposer(
            $db: $db,
            $table: $db.mileageScaleBrackets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripsRefs(
    Expression<bool> Function($$TripsTableFilterComposer f) f,
  ) {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.scaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MileageScalesTableOrderingComposer
    extends Composer<_$AppDatabase, $MileageScalesTable> {
  $$MileageScalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scaleType => $composableBuilder(
    column: $table.scaleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiscalYear => $composableBuilder(
    column: $table.fiscalYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleCategory => $composableBuilder(
    column: $table.vehicleCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get formulaType => $composableBuilder(
    column: $table.formulaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get configurationJson => $composableBuilder(
    column: $table.configurationJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MileageScalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MileageScalesTable> {
  $$MileageScalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get scaleType =>
      $composableBuilder(column: $table.scaleType, builder: (column) => column);

  GeneratedColumn<int> get fiscalYear => $composableBuilder(
    column: $table.fiscalYear,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehicleCategory => $composableBuilder(
    column: $table.vehicleCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get formulaType => $composableBuilder(
    column: $table.formulaType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get configurationJson => $composableBuilder(
    column: $table.configurationJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> mileageScaleBracketsRefs<T extends Object>(
    Expression<T> Function($$MileageScaleBracketsTableAnnotationComposer a) f,
  ) {
    final $$MileageScaleBracketsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mileageScaleBrackets,
          getReferencedColumn: (t) => t.scaleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MileageScaleBracketsTableAnnotationComposer(
                $db: $db,
                $table: $db.mileageScaleBrackets,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tripsRefs<T extends Object>(
    Expression<T> Function($$TripsTableAnnotationComposer a) f,
  ) {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.scaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MileageScalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MileageScalesTable,
          MileageScale,
          $$MileageScalesTableFilterComposer,
          $$MileageScalesTableOrderingComposer,
          $$MileageScalesTableAnnotationComposer,
          $$MileageScalesTableCreateCompanionBuilder,
          $$MileageScalesTableUpdateCompanionBuilder,
          (MileageScale, $$MileageScalesTableReferences),
          MileageScale,
          PrefetchHooks Function({
            bool mileageScaleBracketsRefs,
            bool tripsRefs,
          })
        > {
  $$MileageScalesTableTableManager(_$AppDatabase db, $MileageScalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MileageScalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MileageScalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MileageScalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> scaleType = const Value.absent(),
                Value<int?> fiscalYear = const Value.absent(),
                Value<DateTime> effectiveFrom = const Value.absent(),
                Value<DateTime?> effectiveTo = const Value.absent(),
                Value<String?> vehicleCategory = const Value.absent(),
                Value<String?> formulaType = const Value.absent(),
                Value<String> configurationJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MileageScalesCompanion(
                id: id,
                name: name,
                scaleType: scaleType,
                fiscalYear: fiscalYear,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                vehicleCategory: vehicleCategory,
                formulaType: formulaType,
                configurationJson: configurationJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String scaleType,
                Value<int?> fiscalYear = const Value.absent(),
                required DateTime effectiveFrom,
                Value<DateTime?> effectiveTo = const Value.absent(),
                Value<String?> vehicleCategory = const Value.absent(),
                Value<String?> formulaType = const Value.absent(),
                Value<String> configurationJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MileageScalesCompanion.insert(
                id: id,
                name: name,
                scaleType: scaleType,
                fiscalYear: fiscalYear,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                vehicleCategory: vehicleCategory,
                formulaType: formulaType,
                configurationJson: configurationJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MileageScalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({mileageScaleBracketsRefs = false, tripsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mileageScaleBracketsRefs) db.mileageScaleBrackets,
                    if (tripsRefs) db.trips,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mileageScaleBracketsRefs)
                        await $_getPrefetchedData<
                          MileageScale,
                          $MileageScalesTable,
                          MileageScaleBracket
                        >(
                          currentTable: table,
                          referencedTable: $$MileageScalesTableReferences
                              ._mileageScaleBracketsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MileageScalesTableReferences(
                                db,
                                table,
                                p0,
                              ).mileageScaleBracketsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.scaleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripsRefs)
                        await $_getPrefetchedData<
                          MileageScale,
                          $MileageScalesTable,
                          Trip
                        >(
                          currentTable: table,
                          referencedTable: $$MileageScalesTableReferences
                              ._tripsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MileageScalesTableReferences(
                                db,
                                table,
                                p0,
                              ).tripsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.scaleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MileageScalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MileageScalesTable,
      MileageScale,
      $$MileageScalesTableFilterComposer,
      $$MileageScalesTableOrderingComposer,
      $$MileageScalesTableAnnotationComposer,
      $$MileageScalesTableCreateCompanionBuilder,
      $$MileageScalesTableUpdateCompanionBuilder,
      (MileageScale, $$MileageScalesTableReferences),
      MileageScale,
      PrefetchHooks Function({bool mileageScaleBracketsRefs, bool tripsRefs})
    >;
typedef $$MileageScaleBracketsTableCreateCompanionBuilder =
    MileageScaleBracketsCompanion Function({
      required String id,
      required String scaleId,
      Value<int> lowerBoundMeters,
      Value<int?> upperBoundMeters,
      Value<int?> rateMicroEurosPerKm,
      Value<int?> fixedAmountCents,
      Value<String?> formula,
      Value<int> rowid,
    });
typedef $$MileageScaleBracketsTableUpdateCompanionBuilder =
    MileageScaleBracketsCompanion Function({
      Value<String> id,
      Value<String> scaleId,
      Value<int> lowerBoundMeters,
      Value<int?> upperBoundMeters,
      Value<int?> rateMicroEurosPerKm,
      Value<int?> fixedAmountCents,
      Value<String?> formula,
      Value<int> rowid,
    });

final class $$MileageScaleBracketsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MileageScaleBracketsTable,
          MileageScaleBracket
        > {
  $$MileageScaleBracketsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MileageScalesTable _scaleIdTable(_$AppDatabase db) =>
      db.mileageScales.createAlias(
        $_aliasNameGenerator(
          db.mileageScaleBrackets.scaleId,
          db.mileageScales.id,
        ),
      );

  $$MileageScalesTableProcessedTableManager get scaleId {
    final $_column = $_itemColumn<String>('scale_id')!;

    final manager = $$MileageScalesTableTableManager(
      $_db,
      $_db.mileageScales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MileageScaleBracketsTableFilterComposer
    extends Composer<_$AppDatabase, $MileageScaleBracketsTable> {
  $$MileageScaleBracketsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lowerBoundMeters => $composableBuilder(
    column: $table.lowerBoundMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get upperBoundMeters => $composableBuilder(
    column: $table.upperBoundMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rateMicroEurosPerKm => $composableBuilder(
    column: $table.rateMicroEurosPerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedAmountCents => $composableBuilder(
    column: $table.fixedAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get formula => $composableBuilder(
    column: $table.formula,
    builder: (column) => ColumnFilters(column),
  );

  $$MileageScalesTableFilterComposer get scaleId {
    final $$MileageScalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableFilterComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MileageScaleBracketsTableOrderingComposer
    extends Composer<_$AppDatabase, $MileageScaleBracketsTable> {
  $$MileageScaleBracketsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lowerBoundMeters => $composableBuilder(
    column: $table.lowerBoundMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get upperBoundMeters => $composableBuilder(
    column: $table.upperBoundMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rateMicroEurosPerKm => $composableBuilder(
    column: $table.rateMicroEurosPerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedAmountCents => $composableBuilder(
    column: $table.fixedAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get formula => $composableBuilder(
    column: $table.formula,
    builder: (column) => ColumnOrderings(column),
  );

  $$MileageScalesTableOrderingComposer get scaleId {
    final $$MileageScalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableOrderingComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MileageScaleBracketsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MileageScaleBracketsTable> {
  $$MileageScaleBracketsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lowerBoundMeters => $composableBuilder(
    column: $table.lowerBoundMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get upperBoundMeters => $composableBuilder(
    column: $table.upperBoundMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rateMicroEurosPerKm => $composableBuilder(
    column: $table.rateMicroEurosPerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedAmountCents => $composableBuilder(
    column: $table.fixedAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get formula =>
      $composableBuilder(column: $table.formula, builder: (column) => column);

  $$MileageScalesTableAnnotationComposer get scaleId {
    final $$MileageScalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableAnnotationComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MileageScaleBracketsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MileageScaleBracketsTable,
          MileageScaleBracket,
          $$MileageScaleBracketsTableFilterComposer,
          $$MileageScaleBracketsTableOrderingComposer,
          $$MileageScaleBracketsTableAnnotationComposer,
          $$MileageScaleBracketsTableCreateCompanionBuilder,
          $$MileageScaleBracketsTableUpdateCompanionBuilder,
          (MileageScaleBracket, $$MileageScaleBracketsTableReferences),
          MileageScaleBracket,
          PrefetchHooks Function({bool scaleId})
        > {
  $$MileageScaleBracketsTableTableManager(
    _$AppDatabase db,
    $MileageScaleBracketsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MileageScaleBracketsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MileageScaleBracketsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MileageScaleBracketsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scaleId = const Value.absent(),
                Value<int> lowerBoundMeters = const Value.absent(),
                Value<int?> upperBoundMeters = const Value.absent(),
                Value<int?> rateMicroEurosPerKm = const Value.absent(),
                Value<int?> fixedAmountCents = const Value.absent(),
                Value<String?> formula = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MileageScaleBracketsCompanion(
                id: id,
                scaleId: scaleId,
                lowerBoundMeters: lowerBoundMeters,
                upperBoundMeters: upperBoundMeters,
                rateMicroEurosPerKm: rateMicroEurosPerKm,
                fixedAmountCents: fixedAmountCents,
                formula: formula,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scaleId,
                Value<int> lowerBoundMeters = const Value.absent(),
                Value<int?> upperBoundMeters = const Value.absent(),
                Value<int?> rateMicroEurosPerKm = const Value.absent(),
                Value<int?> fixedAmountCents = const Value.absent(),
                Value<String?> formula = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MileageScaleBracketsCompanion.insert(
                id: id,
                scaleId: scaleId,
                lowerBoundMeters: lowerBoundMeters,
                upperBoundMeters: upperBoundMeters,
                rateMicroEurosPerKm: rateMicroEurosPerKm,
                fixedAmountCents: fixedAmountCents,
                formula: formula,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MileageScaleBracketsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scaleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (scaleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scaleId,
                                referencedTable:
                                    $$MileageScaleBracketsTableReferences
                                        ._scaleIdTable(db),
                                referencedColumn:
                                    $$MileageScaleBracketsTableReferences
                                        ._scaleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MileageScaleBracketsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MileageScaleBracketsTable,
      MileageScaleBracket,
      $$MileageScaleBracketsTableFilterComposer,
      $$MileageScaleBracketsTableOrderingComposer,
      $$MileageScaleBracketsTableAnnotationComposer,
      $$MileageScaleBracketsTableCreateCompanionBuilder,
      $$MileageScaleBracketsTableUpdateCompanionBuilder,
      (MileageScaleBracket, $$MileageScaleBracketsTableReferences),
      MileageScaleBracket,
      PrefetchHooks Function({bool scaleId})
    >;
typedef $$TripsTableCreateCompanionBuilder =
    TripsCompanion Function({
      required String id,
      required String vehicleId,
      Value<String?> scaleId,
      required DateTime tripDate,
      Value<String?> departure,
      Value<String?> destination,
      required int distanceMeters,
      Value<String> tripType,
      Value<String> roadType,
      Value<String> category,
      Value<String> status,
      Value<int> mileageAmountCents,
      Value<int> reimbursedAmountCents,
      Value<String> scaleSnapshotJson,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$TripsTableUpdateCompanionBuilder =
    TripsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String?> scaleId,
      Value<DateTime> tripDate,
      Value<String?> departure,
      Value<String?> destination,
      Value<int> distanceMeters,
      Value<String> tripType,
      Value<String> roadType,
      Value<String> category,
      Value<String> status,
      Value<int> mileageAmountCents,
      Value<int> reimbursedAmountCents,
      Value<String> scaleSnapshotJson,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$TripsTableReferences
    extends BaseReferences<_$AppDatabase, $TripsTable, Trip> {
  $$TripsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) => db.vehicles
      .createAlias($_aliasNameGenerator(db.trips.vehicleId, db.vehicles.id));

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MileageScalesTable _scaleIdTable(_$AppDatabase db) => db.mileageScales
      .createAlias($_aliasNameGenerator(db.trips.scaleId, db.mileageScales.id));

  $$MileageScalesTableProcessedTableManager? get scaleId {
    final $_column = $_itemColumn<String>('scale_id');
    if ($_column == null) return null;
    final manager = $$MileageScalesTableTableManager(
      $_db,
      $_db.mileageScales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripsTableFilterComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tripDate => $composableBuilder(
    column: $table.tripDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departure => $composableBuilder(
    column: $table.departure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripType => $composableBuilder(
    column: $table.tripType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roadType => $composableBuilder(
    column: $table.roadType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mileageAmountCents => $composableBuilder(
    column: $table.mileageAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reimbursedAmountCents => $composableBuilder(
    column: $table.reimbursedAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scaleSnapshotJson => $composableBuilder(
    column: $table.scaleSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MileageScalesTableFilterComposer get scaleId {
    final $$MileageScalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableFilterComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tripDate => $composableBuilder(
    column: $table.tripDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departure => $composableBuilder(
    column: $table.departure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripType => $composableBuilder(
    column: $table.tripType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roadType => $composableBuilder(
    column: $table.roadType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mileageAmountCents => $composableBuilder(
    column: $table.mileageAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reimbursedAmountCents => $composableBuilder(
    column: $table.reimbursedAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scaleSnapshotJson => $composableBuilder(
    column: $table.scaleSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MileageScalesTableOrderingComposer get scaleId {
    final $$MileageScalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableOrderingComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get tripDate =>
      $composableBuilder(column: $table.tripDate, builder: (column) => column);

  GeneratedColumn<String> get departure =>
      $composableBuilder(column: $table.departure, builder: (column) => column);

  GeneratedColumn<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tripType =>
      $composableBuilder(column: $table.tripType, builder: (column) => column);

  GeneratedColumn<String> get roadType =>
      $composableBuilder(column: $table.roadType, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get mileageAmountCents => $composableBuilder(
    column: $table.mileageAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reimbursedAmountCents => $composableBuilder(
    column: $table.reimbursedAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scaleSnapshotJson => $composableBuilder(
    column: $table.scaleSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MileageScalesTableAnnotationComposer get scaleId {
    final $$MileageScalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.mileageScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MileageScalesTableAnnotationComposer(
            $db: $db,
            $table: $db.mileageScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripsTable,
          Trip,
          $$TripsTableFilterComposer,
          $$TripsTableOrderingComposer,
          $$TripsTableAnnotationComposer,
          $$TripsTableCreateCompanionBuilder,
          $$TripsTableUpdateCompanionBuilder,
          (Trip, $$TripsTableReferences),
          Trip,
          PrefetchHooks Function({bool vehicleId, bool scaleId})
        > {
  $$TripsTableTableManager(_$AppDatabase db, $TripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> scaleId = const Value.absent(),
                Value<DateTime> tripDate = const Value.absent(),
                Value<String?> departure = const Value.absent(),
                Value<String?> destination = const Value.absent(),
                Value<int> distanceMeters = const Value.absent(),
                Value<String> tripType = const Value.absent(),
                Value<String> roadType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> mileageAmountCents = const Value.absent(),
                Value<int> reimbursedAmountCents = const Value.absent(),
                Value<String> scaleSnapshotJson = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsCompanion(
                id: id,
                vehicleId: vehicleId,
                scaleId: scaleId,
                tripDate: tripDate,
                departure: departure,
                destination: destination,
                distanceMeters: distanceMeters,
                tripType: tripType,
                roadType: roadType,
                category: category,
                status: status,
                mileageAmountCents: mileageAmountCents,
                reimbursedAmountCents: reimbursedAmountCents,
                scaleSnapshotJson: scaleSnapshotJson,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> scaleId = const Value.absent(),
                required DateTime tripDate,
                Value<String?> departure = const Value.absent(),
                Value<String?> destination = const Value.absent(),
                required int distanceMeters,
                Value<String> tripType = const Value.absent(),
                Value<String> roadType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> mileageAmountCents = const Value.absent(),
                Value<int> reimbursedAmountCents = const Value.absent(),
                Value<String> scaleSnapshotJson = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                scaleId: scaleId,
                tripDate: tripDate,
                departure: departure,
                destination: destination,
                distanceMeters: distanceMeters,
                tripType: tripType,
                roadType: roadType,
                category: category,
                status: status,
                mileageAmountCents: mileageAmountCents,
                reimbursedAmountCents: reimbursedAmountCents,
                scaleSnapshotJson: scaleSnapshotJson,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TripsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, scaleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$TripsTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$TripsTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (scaleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scaleId,
                                referencedTable: $$TripsTableReferences
                                    ._scaleIdTable(db),
                                referencedColumn: $$TripsTableReferences
                                    ._scaleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TripsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripsTable,
      Trip,
      $$TripsTableFilterComposer,
      $$TripsTableOrderingComposer,
      $$TripsTableAnnotationComposer,
      $$TripsTableCreateCompanionBuilder,
      $$TripsTableUpdateCompanionBuilder,
      (Trip, $$TripsTableReferences),
      Trip,
      PrefetchHooks Function({bool vehicleId, bool scaleId})
    >;
typedef $$OperatorsTableCreateCompanionBuilder =
    OperatorsCompanion Function({
      required String id,
      required String name,
      Value<String?> category,
      Value<String?> website,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$OperatorsTableUpdateCompanionBuilder =
    OperatorsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> category,
      Value<String?> website,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$OperatorsTableReferences
    extends BaseReferences<_$AppDatabase, $OperatorsTable, Operator> {
  $$OperatorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StationsTable, List<Station>> _stationsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.stations,
    aliasName: $_aliasNameGenerator(db.operators.id, db.stations.operatorId),
  );

  $$StationsTableProcessedTableManager get stationsRefs {
    final manager = $$StationsTableTableManager(
      $_db,
      $_db.stations,
    ).filter((f) => f.operatorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_stationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LoyaltyProgramsTable, List<LoyaltyProgram>>
  _loyaltyProgramsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loyaltyPrograms,
    aliasName: $_aliasNameGenerator(
      db.operators.id,
      db.loyaltyPrograms.operatorId,
    ),
  );

  $$LoyaltyProgramsTableProcessedTableManager get loyaltyProgramsRefs {
    final manager = $$LoyaltyProgramsTableTableManager(
      $_db,
      $_db.loyaltyPrograms,
    ).filter((f) => f.operatorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loyaltyProgramsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OperatorsTableFilterComposer
    extends Composer<_$AppDatabase, $OperatorsTable> {
  $$OperatorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> stationsRefs(
    Expression<bool> Function($$StationsTableFilterComposer f) f,
  ) {
    final $$StationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.operatorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableFilterComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> loyaltyProgramsRefs(
    Expression<bool> Function($$LoyaltyProgramsTableFilterComposer f) f,
  ) {
    final $$LoyaltyProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loyaltyPrograms,
      getReferencedColumn: (t) => t.operatorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyProgramsTableFilterComposer(
            $db: $db,
            $table: $db.loyaltyPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OperatorsTableOrderingComposer
    extends Composer<_$AppDatabase, $OperatorsTable> {
  $$OperatorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperatorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OperatorsTable> {
  $$OperatorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> stationsRefs<T extends Object>(
    Expression<T> Function($$StationsTableAnnotationComposer a) f,
  ) {
    final $$StationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.operatorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableAnnotationComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> loyaltyProgramsRefs<T extends Object>(
    Expression<T> Function($$LoyaltyProgramsTableAnnotationComposer a) f,
  ) {
    final $$LoyaltyProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loyaltyPrograms,
      getReferencedColumn: (t) => t.operatorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.loyaltyPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OperatorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OperatorsTable,
          Operator,
          $$OperatorsTableFilterComposer,
          $$OperatorsTableOrderingComposer,
          $$OperatorsTableAnnotationComposer,
          $$OperatorsTableCreateCompanionBuilder,
          $$OperatorsTableUpdateCompanionBuilder,
          (Operator, $$OperatorsTableReferences),
          Operator,
          PrefetchHooks Function({bool stationsRefs, bool loyaltyProgramsRefs})
        > {
  $$OperatorsTableTableManager(_$AppDatabase db, $OperatorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperatorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperatorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperatorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperatorsCompanion(
                id: id,
                name: name,
                category: category,
                website: website,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> category = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperatorsCompanion.insert(
                id: id,
                name: name,
                category: category,
                website: website,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OperatorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({stationsRefs = false, loyaltyProgramsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stationsRefs) db.stations,
                    if (loyaltyProgramsRefs) db.loyaltyPrograms,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stationsRefs)
                        await $_getPrefetchedData<
                          Operator,
                          $OperatorsTable,
                          Station
                        >(
                          currentTable: table,
                          referencedTable: $$OperatorsTableReferences
                              ._stationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OperatorsTableReferences(
                                db,
                                table,
                                p0,
                              ).stationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.operatorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (loyaltyProgramsRefs)
                        await $_getPrefetchedData<
                          Operator,
                          $OperatorsTable,
                          LoyaltyProgram
                        >(
                          currentTable: table,
                          referencedTable: $$OperatorsTableReferences
                              ._loyaltyProgramsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OperatorsTableReferences(
                                db,
                                table,
                                p0,
                              ).loyaltyProgramsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.operatorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OperatorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OperatorsTable,
      Operator,
      $$OperatorsTableFilterComposer,
      $$OperatorsTableOrderingComposer,
      $$OperatorsTableAnnotationComposer,
      $$OperatorsTableCreateCompanionBuilder,
      $$OperatorsTableUpdateCompanionBuilder,
      (Operator, $$OperatorsTableReferences),
      Operator,
      PrefetchHooks Function({bool stationsRefs, bool loyaltyProgramsRefs})
    >;
typedef $$StationsTableCreateCompanionBuilder =
    StationsCompanion Function({
      required String id,
      Value<String?> operatorId,
      required String name,
      Value<String?> address,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> stationType,
      Value<String> energyTypes,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$StationsTableUpdateCompanionBuilder =
    StationsCompanion Function({
      Value<String> id,
      Value<String?> operatorId,
      Value<String> name,
      Value<String?> address,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> stationType,
      Value<String> energyTypes,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$StationsTableReferences
    extends BaseReferences<_$AppDatabase, $StationsTable, Station> {
  $$StationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OperatorsTable _operatorIdTable(_$AppDatabase db) =>
      db.operators.createAlias(
        $_aliasNameGenerator(db.stations.operatorId, db.operators.id),
      );

  $$OperatorsTableProcessedTableManager? get operatorId {
    final $_column = $_itemColumn<String>('operator_id');
    if ($_column == null) return null;
    final manager = $$OperatorsTableTableManager(
      $_db,
      $_db.operators,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_operatorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TariffsTable, List<Tariff>> _tariffsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tariffs,
    aliasName: $_aliasNameGenerator(db.stations.id, db.tariffs.stationId),
  );

  $$TariffsTableProcessedTableManager get tariffsRefs {
    final manager = $$TariffsTableTableManager(
      $_db,
      $_db.tariffs,
    ).filter((f) => f.stationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tariffsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChargingSessionsTable, List<ChargingSession>>
  _chargingSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chargingSessions,
    aliasName: $_aliasNameGenerator(
      db.stations.id,
      db.chargingSessions.stationId,
    ),
  );

  $$ChargingSessionsTableProcessedTableManager get chargingSessionsRefs {
    final manager = $$ChargingSessionsTableTableManager(
      $_db,
      $_db.chargingSessions,
    ).filter((f) => f.stationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chargingSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FuelSessionsTable, List<FuelSession>>
  _fuelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fuelSessions,
    aliasName: $_aliasNameGenerator(db.stations.id, db.fuelSessions.stationId),
  );

  $$FuelSessionsTableProcessedTableManager get fuelSessionsRefs {
    final manager = $$FuelSessionsTableTableManager(
      $_db,
      $_db.fuelSessions,
    ).filter((f) => f.stationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fuelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StationsTableFilterComposer
    extends Composer<_$AppDatabase, $StationsTable> {
  $$StationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stationType => $composableBuilder(
    column: $table.stationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyTypes => $composableBuilder(
    column: $table.energyTypes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OperatorsTableFilterComposer get operatorId {
    final $$OperatorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableFilterComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> tariffsRefs(
    Expression<bool> Function($$TariffsTableFilterComposer f) f,
  ) {
    final $$TariffsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tariffs,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TariffsTableFilterComposer(
            $db: $db,
            $table: $db.tariffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chargingSessionsRefs(
    Expression<bool> Function($$ChargingSessionsTableFilterComposer f) f,
  ) {
    final $$ChargingSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableFilterComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fuelSessionsRefs(
    Expression<bool> Function($$FuelSessionsTableFilterComposer f) f,
  ) {
    final $$FuelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelSessions,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.fuelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StationsTableOrderingComposer
    extends Composer<_$AppDatabase, $StationsTable> {
  $$StationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stationType => $composableBuilder(
    column: $table.stationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyTypes => $composableBuilder(
    column: $table.energyTypes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OperatorsTableOrderingComposer get operatorId {
    final $$OperatorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableOrderingComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StationsTable> {
  $$StationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get stationType => $composableBuilder(
    column: $table.stationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get energyTypes => $composableBuilder(
    column: $table.energyTypes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OperatorsTableAnnotationComposer get operatorId {
    final $$OperatorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableAnnotationComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> tariffsRefs<T extends Object>(
    Expression<T> Function($$TariffsTableAnnotationComposer a) f,
  ) {
    final $$TariffsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tariffs,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TariffsTableAnnotationComposer(
            $db: $db,
            $table: $db.tariffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chargingSessionsRefs<T extends Object>(
    Expression<T> Function($$ChargingSessionsTableAnnotationComposer a) f,
  ) {
    final $$ChargingSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fuelSessionsRefs<T extends Object>(
    Expression<T> Function($$FuelSessionsTableAnnotationComposer a) f,
  ) {
    final $$FuelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelSessions,
      getReferencedColumn: (t) => t.stationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.fuelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StationsTable,
          Station,
          $$StationsTableFilterComposer,
          $$StationsTableOrderingComposer,
          $$StationsTableAnnotationComposer,
          $$StationsTableCreateCompanionBuilder,
          $$StationsTableUpdateCompanionBuilder,
          (Station, $$StationsTableReferences),
          Station,
          PrefetchHooks Function({
            bool operatorId,
            bool tariffsRefs,
            bool chargingSessionsRefs,
            bool fuelSessionsRefs,
          })
        > {
  $$StationsTableTableManager(_$AppDatabase db, $StationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> operatorId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> stationType = const Value.absent(),
                Value<String> energyTypes = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StationsCompanion(
                id: id,
                operatorId: operatorId,
                name: name,
                address: address,
                latitude: latitude,
                longitude: longitude,
                stationType: stationType,
                energyTypes: energyTypes,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> operatorId = const Value.absent(),
                required String name,
                Value<String?> address = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> stationType = const Value.absent(),
                Value<String> energyTypes = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StationsCompanion.insert(
                id: id,
                operatorId: operatorId,
                name: name,
                address: address,
                latitude: latitude,
                longitude: longitude,
                stationType: stationType,
                energyTypes: energyTypes,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                operatorId = false,
                tariffsRefs = false,
                chargingSessionsRefs = false,
                fuelSessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (tariffsRefs) db.tariffs,
                    if (chargingSessionsRefs) db.chargingSessions,
                    if (fuelSessionsRefs) db.fuelSessions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (operatorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.operatorId,
                                    referencedTable: $$StationsTableReferences
                                        ._operatorIdTable(db),
                                    referencedColumn: $$StationsTableReferences
                                        ._operatorIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (tariffsRefs)
                        await $_getPrefetchedData<
                          Station,
                          $StationsTable,
                          Tariff
                        >(
                          currentTable: table,
                          referencedTable: $$StationsTableReferences
                              ._tariffsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StationsTableReferences(
                                db,
                                table,
                                p0,
                              ).tariffsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (chargingSessionsRefs)
                        await $_getPrefetchedData<
                          Station,
                          $StationsTable,
                          ChargingSession
                        >(
                          currentTable: table,
                          referencedTable: $$StationsTableReferences
                              ._chargingSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StationsTableReferences(
                                db,
                                table,
                                p0,
                              ).chargingSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (fuelSessionsRefs)
                        await $_getPrefetchedData<
                          Station,
                          $StationsTable,
                          FuelSession
                        >(
                          currentTable: table,
                          referencedTable: $$StationsTableReferences
                              ._fuelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StationsTableReferences(
                                db,
                                table,
                                p0,
                              ).fuelSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stationId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StationsTable,
      Station,
      $$StationsTableFilterComposer,
      $$StationsTableOrderingComposer,
      $$StationsTableAnnotationComposer,
      $$StationsTableCreateCompanionBuilder,
      $$StationsTableUpdateCompanionBuilder,
      (Station, $$StationsTableReferences),
      Station,
      PrefetchHooks Function({
        bool operatorId,
        bool tariffsRefs,
        bool chargingSessionsRefs,
        bool fuelSessionsRefs,
      })
    >;
typedef $$TariffsTableCreateCompanionBuilder =
    TariffsCompanion Function({
      required String id,
      required String stationId,
      required String energyType,
      Value<int?> priceMicroEurosPerUnit,
      Value<int> sessionFeeCents,
      Value<int?> pricePerMinuteMicroEuros,
      Value<int?> occupancyFeeCents,
      Value<int?> subscriptionFeeCents,
      Value<int?> discountPermille,
      required DateTime validFrom,
      Value<DateTime?> validTo,
      Value<DateTime?> collectedAt,
      Value<DateTime?> verifiedAt,
      Value<String> source,
      Value<String> verificationStatus,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$TariffsTableUpdateCompanionBuilder =
    TariffsCompanion Function({
      Value<String> id,
      Value<String> stationId,
      Value<String> energyType,
      Value<int?> priceMicroEurosPerUnit,
      Value<int> sessionFeeCents,
      Value<int?> pricePerMinuteMicroEuros,
      Value<int?> occupancyFeeCents,
      Value<int?> subscriptionFeeCents,
      Value<int?> discountPermille,
      Value<DateTime> validFrom,
      Value<DateTime?> validTo,
      Value<DateTime?> collectedAt,
      Value<DateTime?> verifiedAt,
      Value<String> source,
      Value<String> verificationStatus,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$TariffsTableReferences
    extends BaseReferences<_$AppDatabase, $TariffsTable, Tariff> {
  $$TariffsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StationsTable _stationIdTable(_$AppDatabase db) => db.stations
      .createAlias($_aliasNameGenerator(db.tariffs.stationId, db.stations.id));

  $$StationsTableProcessedTableManager get stationId {
    final $_column = $_itemColumn<String>('station_id')!;

    final manager = $$StationsTableTableManager(
      $_db,
      $_db.stations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChargingSessionsTable, List<ChargingSession>>
  _chargingSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chargingSessions,
    aliasName: $_aliasNameGenerator(
      db.tariffs.id,
      db.chargingSessions.tariffId,
    ),
  );

  $$ChargingSessionsTableProcessedTableManager get chargingSessionsRefs {
    final manager = $$ChargingSessionsTableTableManager(
      $_db,
      $_db.chargingSessions,
    ).filter((f) => f.tariffId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chargingSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TariffsTableFilterComposer
    extends Composer<_$AppDatabase, $TariffsTable> {
  $$TariffsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceMicroEurosPerUnit => $composableBuilder(
    column: $table.priceMicroEurosPerUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionFeeCents => $composableBuilder(
    column: $table.sessionFeeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePerMinuteMicroEuros => $composableBuilder(
    column: $table.pricePerMinuteMicroEuros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get occupancyFeeCents => $composableBuilder(
    column: $table.occupancyFeeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subscriptionFeeCents => $composableBuilder(
    column: $table.subscriptionFeeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountPermille => $composableBuilder(
    column: $table.discountPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get validTo => $composableBuilder(
    column: $table.validTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get collectedAt => $composableBuilder(
    column: $table.collectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StationsTableFilterComposer get stationId {
    final $$StationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableFilterComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chargingSessionsRefs(
    Expression<bool> Function($$ChargingSessionsTableFilterComposer f) f,
  ) {
    final $$ChargingSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.tariffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableFilterComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TariffsTableOrderingComposer
    extends Composer<_$AppDatabase, $TariffsTable> {
  $$TariffsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceMicroEurosPerUnit => $composableBuilder(
    column: $table.priceMicroEurosPerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionFeeCents => $composableBuilder(
    column: $table.sessionFeeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePerMinuteMicroEuros => $composableBuilder(
    column: $table.pricePerMinuteMicroEuros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get occupancyFeeCents => $composableBuilder(
    column: $table.occupancyFeeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subscriptionFeeCents => $composableBuilder(
    column: $table.subscriptionFeeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountPermille => $composableBuilder(
    column: $table.discountPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get validTo => $composableBuilder(
    column: $table.validTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get collectedAt => $composableBuilder(
    column: $table.collectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StationsTableOrderingComposer get stationId {
    final $$StationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableOrderingComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TariffsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TariffsTable> {
  $$TariffsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get energyType => $composableBuilder(
    column: $table.energyType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priceMicroEurosPerUnit => $composableBuilder(
    column: $table.priceMicroEurosPerUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionFeeCents => $composableBuilder(
    column: $table.sessionFeeCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pricePerMinuteMicroEuros => $composableBuilder(
    column: $table.pricePerMinuteMicroEuros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get occupancyFeeCents => $composableBuilder(
    column: $table.occupancyFeeCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subscriptionFeeCents => $composableBuilder(
    column: $table.subscriptionFeeCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountPermille => $composableBuilder(
    column: $table.discountPermille,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get validFrom =>
      $composableBuilder(column: $table.validFrom, builder: (column) => column);

  GeneratedColumn<DateTime> get validTo =>
      $composableBuilder(column: $table.validTo, builder: (column) => column);

  GeneratedColumn<DateTime> get collectedAt => $composableBuilder(
    column: $table.collectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StationsTableAnnotationComposer get stationId {
    final $$StationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableAnnotationComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chargingSessionsRefs<T extends Object>(
    Expression<T> Function($$ChargingSessionsTableAnnotationComposer a) f,
  ) {
    final $$ChargingSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingSessions,
      getReferencedColumn: (t) => t.tariffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargingSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.chargingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TariffsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TariffsTable,
          Tariff,
          $$TariffsTableFilterComposer,
          $$TariffsTableOrderingComposer,
          $$TariffsTableAnnotationComposer,
          $$TariffsTableCreateCompanionBuilder,
          $$TariffsTableUpdateCompanionBuilder,
          (Tariff, $$TariffsTableReferences),
          Tariff,
          PrefetchHooks Function({bool stationId, bool chargingSessionsRefs})
        > {
  $$TariffsTableTableManager(_$AppDatabase db, $TariffsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TariffsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TariffsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TariffsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> stationId = const Value.absent(),
                Value<String> energyType = const Value.absent(),
                Value<int?> priceMicroEurosPerUnit = const Value.absent(),
                Value<int> sessionFeeCents = const Value.absent(),
                Value<int?> pricePerMinuteMicroEuros = const Value.absent(),
                Value<int?> occupancyFeeCents = const Value.absent(),
                Value<int?> subscriptionFeeCents = const Value.absent(),
                Value<int?> discountPermille = const Value.absent(),
                Value<DateTime> validFrom = const Value.absent(),
                Value<DateTime?> validTo = const Value.absent(),
                Value<DateTime?> collectedAt = const Value.absent(),
                Value<DateTime?> verifiedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TariffsCompanion(
                id: id,
                stationId: stationId,
                energyType: energyType,
                priceMicroEurosPerUnit: priceMicroEurosPerUnit,
                sessionFeeCents: sessionFeeCents,
                pricePerMinuteMicroEuros: pricePerMinuteMicroEuros,
                occupancyFeeCents: occupancyFeeCents,
                subscriptionFeeCents: subscriptionFeeCents,
                discountPermille: discountPermille,
                validFrom: validFrom,
                validTo: validTo,
                collectedAt: collectedAt,
                verifiedAt: verifiedAt,
                source: source,
                verificationStatus: verificationStatus,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String stationId,
                required String energyType,
                Value<int?> priceMicroEurosPerUnit = const Value.absent(),
                Value<int> sessionFeeCents = const Value.absent(),
                Value<int?> pricePerMinuteMicroEuros = const Value.absent(),
                Value<int?> occupancyFeeCents = const Value.absent(),
                Value<int?> subscriptionFeeCents = const Value.absent(),
                Value<int?> discountPermille = const Value.absent(),
                required DateTime validFrom,
                Value<DateTime?> validTo = const Value.absent(),
                Value<DateTime?> collectedAt = const Value.absent(),
                Value<DateTime?> verifiedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TariffsCompanion.insert(
                id: id,
                stationId: stationId,
                energyType: energyType,
                priceMicroEurosPerUnit: priceMicroEurosPerUnit,
                sessionFeeCents: sessionFeeCents,
                pricePerMinuteMicroEuros: pricePerMinuteMicroEuros,
                occupancyFeeCents: occupancyFeeCents,
                subscriptionFeeCents: subscriptionFeeCents,
                discountPermille: discountPermille,
                validFrom: validFrom,
                validTo: validTo,
                collectedAt: collectedAt,
                verifiedAt: verifiedAt,
                source: source,
                verificationStatus: verificationStatus,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TariffsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({stationId = false, chargingSessionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chargingSessionsRefs) db.chargingSessions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (stationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.stationId,
                                    referencedTable: $$TariffsTableReferences
                                        ._stationIdTable(db),
                                    referencedColumn: $$TariffsTableReferences
                                        ._stationIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chargingSessionsRefs)
                        await $_getPrefetchedData<
                          Tariff,
                          $TariffsTable,
                          ChargingSession
                        >(
                          currentTable: table,
                          referencedTable: $$TariffsTableReferences
                              ._chargingSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TariffsTableReferences(
                                db,
                                table,
                                p0,
                              ).chargingSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tariffId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TariffsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TariffsTable,
      Tariff,
      $$TariffsTableFilterComposer,
      $$TariffsTableOrderingComposer,
      $$TariffsTableAnnotationComposer,
      $$TariffsTableCreateCompanionBuilder,
      $$TariffsTableUpdateCompanionBuilder,
      (Tariff, $$TariffsTableReferences),
      Tariff,
      PrefetchHooks Function({bool stationId, bool chargingSessionsRefs})
    >;
typedef $$ChargingSessionsTableCreateCompanionBuilder =
    ChargingSessionsCompanion Function({
      required String id,
      required String vehicleId,
      Value<String?> stationId,
      Value<String?> tariffId,
      required DateTime sessionDate,
      Value<int?> energyWh,
      Value<int?> batteryStartPermille,
      Value<int?> batteryEndPermille,
      Value<int?> amountPaidCents,
      Value<int?> estimatedAmountCents,
      Value<int> loyaltyValueCents,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ChargingSessionsTableUpdateCompanionBuilder =
    ChargingSessionsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String?> stationId,
      Value<String?> tariffId,
      Value<DateTime> sessionDate,
      Value<int?> energyWh,
      Value<int?> batteryStartPermille,
      Value<int?> batteryEndPermille,
      Value<int?> amountPaidCents,
      Value<int?> estimatedAmountCents,
      Value<int> loyaltyValueCents,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ChargingSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ChargingSessionsTable, ChargingSession> {
  $$ChargingSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.chargingSessions.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StationsTable _stationIdTable(_$AppDatabase db) =>
      db.stations.createAlias(
        $_aliasNameGenerator(db.chargingSessions.stationId, db.stations.id),
      );

  $$StationsTableProcessedTableManager? get stationId {
    final $_column = $_itemColumn<String>('station_id');
    if ($_column == null) return null;
    final manager = $$StationsTableTableManager(
      $_db,
      $_db.stations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TariffsTable _tariffIdTable(_$AppDatabase db) =>
      db.tariffs.createAlias(
        $_aliasNameGenerator(db.chargingSessions.tariffId, db.tariffs.id),
      );

  $$TariffsTableProcessedTableManager? get tariffId {
    final $_column = $_itemColumn<String>('tariff_id');
    if ($_column == null) return null;
    final manager = $$TariffsTableTableManager(
      $_db,
      $_db.tariffs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tariffIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChargingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ChargingSessionsTable> {
  $$ChargingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energyWh => $composableBuilder(
    column: $table.energyWh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryStartPermille => $composableBuilder(
    column: $table.batteryStartPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryEndPermille => $composableBuilder(
    column: $table.batteryEndPermille,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaidCents => $composableBuilder(
    column: $table.amountPaidCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedAmountCents => $composableBuilder(
    column: $table.estimatedAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loyaltyValueCents => $composableBuilder(
    column: $table.loyaltyValueCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableFilterComposer get stationId {
    final $$StationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableFilterComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TariffsTableFilterComposer get tariffId {
    final $$TariffsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tariffId,
      referencedTable: $db.tariffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TariffsTableFilterComposer(
            $db: $db,
            $table: $db.tariffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChargingSessionsTable> {
  $$ChargingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energyWh => $composableBuilder(
    column: $table.energyWh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryStartPermille => $composableBuilder(
    column: $table.batteryStartPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryEndPermille => $composableBuilder(
    column: $table.batteryEndPermille,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaidCents => $composableBuilder(
    column: $table.amountPaidCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedAmountCents => $composableBuilder(
    column: $table.estimatedAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loyaltyValueCents => $composableBuilder(
    column: $table.loyaltyValueCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableOrderingComposer get stationId {
    final $$StationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableOrderingComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TariffsTableOrderingComposer get tariffId {
    final $$TariffsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tariffId,
      referencedTable: $db.tariffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TariffsTableOrderingComposer(
            $db: $db,
            $table: $db.tariffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChargingSessionsTable> {
  $$ChargingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energyWh =>
      $composableBuilder(column: $table.energyWh, builder: (column) => column);

  GeneratedColumn<int> get batteryStartPermille => $composableBuilder(
    column: $table.batteryStartPermille,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batteryEndPermille => $composableBuilder(
    column: $table.batteryEndPermille,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaidCents => $composableBuilder(
    column: $table.amountPaidCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedAmountCents => $composableBuilder(
    column: $table.estimatedAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get loyaltyValueCents => $composableBuilder(
    column: $table.loyaltyValueCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableAnnotationComposer get stationId {
    final $$StationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableAnnotationComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TariffsTableAnnotationComposer get tariffId {
    final $$TariffsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tariffId,
      referencedTable: $db.tariffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TariffsTableAnnotationComposer(
            $db: $db,
            $table: $db.tariffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChargingSessionsTable,
          ChargingSession,
          $$ChargingSessionsTableFilterComposer,
          $$ChargingSessionsTableOrderingComposer,
          $$ChargingSessionsTableAnnotationComposer,
          $$ChargingSessionsTableCreateCompanionBuilder,
          $$ChargingSessionsTableUpdateCompanionBuilder,
          (ChargingSession, $$ChargingSessionsTableReferences),
          ChargingSession,
          PrefetchHooks Function({
            bool vehicleId,
            bool stationId,
            bool tariffId,
          })
        > {
  $$ChargingSessionsTableTableManager(
    _$AppDatabase db,
    $ChargingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChargingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChargingSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChargingSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> stationId = const Value.absent(),
                Value<String?> tariffId = const Value.absent(),
                Value<DateTime> sessionDate = const Value.absent(),
                Value<int?> energyWh = const Value.absent(),
                Value<int?> batteryStartPermille = const Value.absent(),
                Value<int?> batteryEndPermille = const Value.absent(),
                Value<int?> amountPaidCents = const Value.absent(),
                Value<int?> estimatedAmountCents = const Value.absent(),
                Value<int> loyaltyValueCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChargingSessionsCompanion(
                id: id,
                vehicleId: vehicleId,
                stationId: stationId,
                tariffId: tariffId,
                sessionDate: sessionDate,
                energyWh: energyWh,
                batteryStartPermille: batteryStartPermille,
                batteryEndPermille: batteryEndPermille,
                amountPaidCents: amountPaidCents,
                estimatedAmountCents: estimatedAmountCents,
                loyaltyValueCents: loyaltyValueCents,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> stationId = const Value.absent(),
                Value<String?> tariffId = const Value.absent(),
                required DateTime sessionDate,
                Value<int?> energyWh = const Value.absent(),
                Value<int?> batteryStartPermille = const Value.absent(),
                Value<int?> batteryEndPermille = const Value.absent(),
                Value<int?> amountPaidCents = const Value.absent(),
                Value<int?> estimatedAmountCents = const Value.absent(),
                Value<int> loyaltyValueCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChargingSessionsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                stationId: stationId,
                tariffId: tariffId,
                sessionDate: sessionDate,
                energyWh: energyWh,
                batteryStartPermille: batteryStartPermille,
                batteryEndPermille: batteryEndPermille,
                amountPaidCents: amountPaidCents,
                estimatedAmountCents: estimatedAmountCents,
                loyaltyValueCents: loyaltyValueCents,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChargingSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehicleId = false, stationId = false, tariffId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$ChargingSessionsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$ChargingSessionsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (stationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.stationId,
                                    referencedTable:
                                        $$ChargingSessionsTableReferences
                                            ._stationIdTable(db),
                                    referencedColumn:
                                        $$ChargingSessionsTableReferences
                                            ._stationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (tariffId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tariffId,
                                    referencedTable:
                                        $$ChargingSessionsTableReferences
                                            ._tariffIdTable(db),
                                    referencedColumn:
                                        $$ChargingSessionsTableReferences
                                            ._tariffIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$ChargingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChargingSessionsTable,
      ChargingSession,
      $$ChargingSessionsTableFilterComposer,
      $$ChargingSessionsTableOrderingComposer,
      $$ChargingSessionsTableAnnotationComposer,
      $$ChargingSessionsTableCreateCompanionBuilder,
      $$ChargingSessionsTableUpdateCompanionBuilder,
      (ChargingSession, $$ChargingSessionsTableReferences),
      ChargingSession,
      PrefetchHooks Function({bool vehicleId, bool stationId, bool tariffId})
    >;
typedef $$FuelSessionsTableCreateCompanionBuilder =
    FuelSessionsCompanion Function({
      required String id,
      required String vehicleId,
      Value<String?> stationId,
      required DateTime sessionDate,
      required String fuelType,
      required int quantityMl,
      required int unitPriceMicroEurosPerLiter,
      required int totalPaidCents,
      required int mileageMeters,
      Value<bool> isCompleteFill,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$FuelSessionsTableUpdateCompanionBuilder =
    FuelSessionsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String?> stationId,
      Value<DateTime> sessionDate,
      Value<String> fuelType,
      Value<int> quantityMl,
      Value<int> unitPriceMicroEurosPerLiter,
      Value<int> totalPaidCents,
      Value<int> mileageMeters,
      Value<bool> isCompleteFill,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$FuelSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $FuelSessionsTable, FuelSession> {
  $$FuelSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.fuelSessions.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StationsTable _stationIdTable(_$AppDatabase db) =>
      db.stations.createAlias(
        $_aliasNameGenerator(db.fuelSessions.stationId, db.stations.id),
      );

  $$StationsTableProcessedTableManager? get stationId {
    final $_column = $_itemColumn<String>('station_id');
    if ($_column == null) return null;
    final manager = $$StationsTableTableManager(
      $_db,
      $_db.stations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FuelSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FuelSessionsTable> {
  $$FuelSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMl => $composableBuilder(
    column: $table.quantityMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceMicroEurosPerLiter => $composableBuilder(
    column: $table.unitPriceMicroEurosPerLiter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPaidCents => $composableBuilder(
    column: $table.totalPaidCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleteFill => $composableBuilder(
    column: $table.isCompleteFill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableFilterComposer get stationId {
    final $$StationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableFilterComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FuelSessionsTable> {
  $$FuelSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMl => $composableBuilder(
    column: $table.quantityMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceMicroEurosPerLiter => $composableBuilder(
    column: $table.unitPriceMicroEurosPerLiter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPaidCents => $composableBuilder(
    column: $table.totalPaidCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleteFill => $composableBuilder(
    column: $table.isCompleteFill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableOrderingComposer get stationId {
    final $$StationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableOrderingComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FuelSessionsTable> {
  $$FuelSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<int> get quantityMl => $composableBuilder(
    column: $table.quantityMl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPriceMicroEurosPerLiter => $composableBuilder(
    column: $table.unitPriceMicroEurosPerLiter,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPaidCents => $composableBuilder(
    column: $table.totalPaidCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleteFill => $composableBuilder(
    column: $table.isCompleteFill,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StationsTableAnnotationComposer get stationId {
    final $$StationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.stations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StationsTableAnnotationComposer(
            $db: $db,
            $table: $db.stations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FuelSessionsTable,
          FuelSession,
          $$FuelSessionsTableFilterComposer,
          $$FuelSessionsTableOrderingComposer,
          $$FuelSessionsTableAnnotationComposer,
          $$FuelSessionsTableCreateCompanionBuilder,
          $$FuelSessionsTableUpdateCompanionBuilder,
          (FuelSession, $$FuelSessionsTableReferences),
          FuelSession,
          PrefetchHooks Function({bool vehicleId, bool stationId})
        > {
  $$FuelSessionsTableTableManager(_$AppDatabase db, $FuelSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FuelSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FuelSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FuelSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> stationId = const Value.absent(),
                Value<DateTime> sessionDate = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<int> quantityMl = const Value.absent(),
                Value<int> unitPriceMicroEurosPerLiter = const Value.absent(),
                Value<int> totalPaidCents = const Value.absent(),
                Value<int> mileageMeters = const Value.absent(),
                Value<bool> isCompleteFill = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FuelSessionsCompanion(
                id: id,
                vehicleId: vehicleId,
                stationId: stationId,
                sessionDate: sessionDate,
                fuelType: fuelType,
                quantityMl: quantityMl,
                unitPriceMicroEurosPerLiter: unitPriceMicroEurosPerLiter,
                totalPaidCents: totalPaidCents,
                mileageMeters: mileageMeters,
                isCompleteFill: isCompleteFill,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> stationId = const Value.absent(),
                required DateTime sessionDate,
                required String fuelType,
                required int quantityMl,
                required int unitPriceMicroEurosPerLiter,
                required int totalPaidCents,
                required int mileageMeters,
                Value<bool> isCompleteFill = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FuelSessionsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                stationId: stationId,
                sessionDate: sessionDate,
                fuelType: fuelType,
                quantityMl: quantityMl,
                unitPriceMicroEurosPerLiter: unitPriceMicroEurosPerLiter,
                totalPaidCents: totalPaidCents,
                mileageMeters: mileageMeters,
                isCompleteFill: isCompleteFill,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FuelSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, stationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$FuelSessionsTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$FuelSessionsTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (stationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.stationId,
                                referencedTable: $$FuelSessionsTableReferences
                                    ._stationIdTable(db),
                                referencedColumn: $$FuelSessionsTableReferences
                                    ._stationIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FuelSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FuelSessionsTable,
      FuelSession,
      $$FuelSessionsTableFilterComposer,
      $$FuelSessionsTableOrderingComposer,
      $$FuelSessionsTableAnnotationComposer,
      $$FuelSessionsTableCreateCompanionBuilder,
      $$FuelSessionsTableUpdateCompanionBuilder,
      (FuelSession, $$FuelSessionsTableReferences),
      FuelSession,
      PrefetchHooks Function({bool vehicleId, bool stationId})
    >;
typedef $$LoyaltyProgramsTableCreateCompanionBuilder =
    LoyaltyProgramsCompanion Function({
      required String id,
      Value<String?> operatorId,
      required String name,
      Value<String> currencyType,
      Value<int?> conversionRateMicroUnitsPerEuro,
      Value<String> rulesJson,
      required DateTime effectiveFrom,
      Value<DateTime?> effectiveTo,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$LoyaltyProgramsTableUpdateCompanionBuilder =
    LoyaltyProgramsCompanion Function({
      Value<String> id,
      Value<String?> operatorId,
      Value<String> name,
      Value<String> currencyType,
      Value<int?> conversionRateMicroUnitsPerEuro,
      Value<String> rulesJson,
      Value<DateTime> effectiveFrom,
      Value<DateTime?> effectiveTo,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$LoyaltyProgramsTableReferences
    extends
        BaseReferences<_$AppDatabase, $LoyaltyProgramsTable, LoyaltyProgram> {
  $$LoyaltyProgramsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OperatorsTable _operatorIdTable(_$AppDatabase db) =>
      db.operators.createAlias(
        $_aliasNameGenerator(db.loyaltyPrograms.operatorId, db.operators.id),
      );

  $$OperatorsTableProcessedTableManager? get operatorId {
    final $_column = $_itemColumn<String>('operator_id');
    if ($_column == null) return null;
    final manager = $$OperatorsTableTableManager(
      $_db,
      $_db.operators,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_operatorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $LoyaltyTransactionsTable,
    List<LoyaltyTransaction>
  >
  _loyaltyTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.loyaltyTransactions,
        aliasName: $_aliasNameGenerator(
          db.loyaltyPrograms.id,
          db.loyaltyTransactions.programId,
        ),
      );

  $$LoyaltyTransactionsTableProcessedTableManager get loyaltyTransactionsRefs {
    final manager = $$LoyaltyTransactionsTableTableManager(
      $_db,
      $_db.loyaltyTransactions,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loyaltyTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoyaltyProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $LoyaltyProgramsTable> {
  $$LoyaltyProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyType => $composableBuilder(
    column: $table.currencyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionRateMicroUnitsPerEuro => $composableBuilder(
    column: $table.conversionRateMicroUnitsPerEuro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rulesJson => $composableBuilder(
    column: $table.rulesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OperatorsTableFilterComposer get operatorId {
    final $$OperatorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableFilterComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loyaltyTransactionsRefs(
    Expression<bool> Function($$LoyaltyTransactionsTableFilterComposer f) f,
  ) {
    final $$LoyaltyTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loyaltyTransactions,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.loyaltyTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoyaltyProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoyaltyProgramsTable> {
  $$LoyaltyProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyType => $composableBuilder(
    column: $table.currencyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionRateMicroUnitsPerEuro =>
      $composableBuilder(
        column: $table.conversionRateMicroUnitsPerEuro,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<String> get rulesJson => $composableBuilder(
    column: $table.rulesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OperatorsTableOrderingComposer get operatorId {
    final $$OperatorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableOrderingComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoyaltyProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoyaltyProgramsTable> {
  $$LoyaltyProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get currencyType => $composableBuilder(
    column: $table.currencyType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionRateMicroUnitsPerEuro =>
      $composableBuilder(
        column: $table.conversionRateMicroUnitsPerEuro,
        builder: (column) => column,
      );

  GeneratedColumn<String> get rulesJson =>
      $composableBuilder(column: $table.rulesJson, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OperatorsTableAnnotationComposer get operatorId {
    final $$OperatorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operatorId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableAnnotationComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loyaltyTransactionsRefs<T extends Object>(
    Expression<T> Function($$LoyaltyTransactionsTableAnnotationComposer a) f,
  ) {
    final $$LoyaltyTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.loyaltyTransactions,
          getReferencedColumn: (t) => t.programId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoyaltyTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.loyaltyTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LoyaltyProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoyaltyProgramsTable,
          LoyaltyProgram,
          $$LoyaltyProgramsTableFilterComposer,
          $$LoyaltyProgramsTableOrderingComposer,
          $$LoyaltyProgramsTableAnnotationComposer,
          $$LoyaltyProgramsTableCreateCompanionBuilder,
          $$LoyaltyProgramsTableUpdateCompanionBuilder,
          (LoyaltyProgram, $$LoyaltyProgramsTableReferences),
          LoyaltyProgram,
          PrefetchHooks Function({
            bool operatorId,
            bool loyaltyTransactionsRefs,
          })
        > {
  $$LoyaltyProgramsTableTableManager(
    _$AppDatabase db,
    $LoyaltyProgramsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoyaltyProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoyaltyProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoyaltyProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> operatorId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> currencyType = const Value.absent(),
                Value<int?> conversionRateMicroUnitsPerEuro =
                    const Value.absent(),
                Value<String> rulesJson = const Value.absent(),
                Value<DateTime> effectiveFrom = const Value.absent(),
                Value<DateTime?> effectiveTo = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoyaltyProgramsCompanion(
                id: id,
                operatorId: operatorId,
                name: name,
                currencyType: currencyType,
                conversionRateMicroUnitsPerEuro:
                    conversionRateMicroUnitsPerEuro,
                rulesJson: rulesJson,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> operatorId = const Value.absent(),
                required String name,
                Value<String> currencyType = const Value.absent(),
                Value<int?> conversionRateMicroUnitsPerEuro =
                    const Value.absent(),
                Value<String> rulesJson = const Value.absent(),
                required DateTime effectiveFrom,
                Value<DateTime?> effectiveTo = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoyaltyProgramsCompanion.insert(
                id: id,
                operatorId: operatorId,
                name: name,
                currencyType: currencyType,
                conversionRateMicroUnitsPerEuro:
                    conversionRateMicroUnitsPerEuro,
                rulesJson: rulesJson,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LoyaltyProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({operatorId = false, loyaltyTransactionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loyaltyTransactionsRefs) db.loyaltyTransactions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (operatorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.operatorId,
                                    referencedTable:
                                        $$LoyaltyProgramsTableReferences
                                            ._operatorIdTable(db),
                                    referencedColumn:
                                        $$LoyaltyProgramsTableReferences
                                            ._operatorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loyaltyTransactionsRefs)
                        await $_getPrefetchedData<
                          LoyaltyProgram,
                          $LoyaltyProgramsTable,
                          LoyaltyTransaction
                        >(
                          currentTable: table,
                          referencedTable: $$LoyaltyProgramsTableReferences
                              ._loyaltyTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LoyaltyProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).loyaltyTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.programId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LoyaltyProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoyaltyProgramsTable,
      LoyaltyProgram,
      $$LoyaltyProgramsTableFilterComposer,
      $$LoyaltyProgramsTableOrderingComposer,
      $$LoyaltyProgramsTableAnnotationComposer,
      $$LoyaltyProgramsTableCreateCompanionBuilder,
      $$LoyaltyProgramsTableUpdateCompanionBuilder,
      (LoyaltyProgram, $$LoyaltyProgramsTableReferences),
      LoyaltyProgram,
      PrefetchHooks Function({bool operatorId, bool loyaltyTransactionsRefs})
    >;
typedef $$LoyaltyTransactionsTableCreateCompanionBuilder =
    LoyaltyTransactionsCompanion Function({
      required String id,
      required String programId,
      required String transactionType,
      Value<String?> sourceType,
      Value<String?> sourceId,
      required int amountMicroUnits,
      Value<int> valueCents,
      required DateTime transactionDate,
      Value<DateTime?> expirationDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$LoyaltyTransactionsTableUpdateCompanionBuilder =
    LoyaltyTransactionsCompanion Function({
      Value<String> id,
      Value<String> programId,
      Value<String> transactionType,
      Value<String?> sourceType,
      Value<String?> sourceId,
      Value<int> amountMicroUnits,
      Value<int> valueCents,
      Value<DateTime> transactionDate,
      Value<DateTime?> expirationDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$LoyaltyTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LoyaltyTransactionsTable,
          LoyaltyTransaction
        > {
  $$LoyaltyTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LoyaltyProgramsTable _programIdTable(_$AppDatabase db) =>
      db.loyaltyPrograms.createAlias(
        $_aliasNameGenerator(
          db.loyaltyTransactions.programId,
          db.loyaltyPrograms.id,
        ),
      );

  $$LoyaltyProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<String>('program_id')!;

    final manager = $$LoyaltyProgramsTableTableManager(
      $_db,
      $_db.loyaltyPrograms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoyaltyTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $LoyaltyTransactionsTable> {
  $$LoyaltyTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMicroUnits => $composableBuilder(
    column: $table.amountMicroUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valueCents => $composableBuilder(
    column: $table.valueCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LoyaltyProgramsTableFilterComposer get programId {
    final $$LoyaltyProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.loyaltyPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyProgramsTableFilterComposer(
            $db: $db,
            $table: $db.loyaltyPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoyaltyTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoyaltyTransactionsTable> {
  $$LoyaltyTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMicroUnits => $composableBuilder(
    column: $table.amountMicroUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valueCents => $composableBuilder(
    column: $table.valueCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LoyaltyProgramsTableOrderingComposer get programId {
    final $$LoyaltyProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.loyaltyPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.loyaltyPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoyaltyTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoyaltyTransactionsTable> {
  $$LoyaltyTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<int> get amountMicroUnits => $composableBuilder(
    column: $table.amountMicroUnits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get valueCents => $composableBuilder(
    column: $table.valueCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LoyaltyProgramsTableAnnotationComposer get programId {
    final $$LoyaltyProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.loyaltyPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoyaltyProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.loyaltyPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoyaltyTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoyaltyTransactionsTable,
          LoyaltyTransaction,
          $$LoyaltyTransactionsTableFilterComposer,
          $$LoyaltyTransactionsTableOrderingComposer,
          $$LoyaltyTransactionsTableAnnotationComposer,
          $$LoyaltyTransactionsTableCreateCompanionBuilder,
          $$LoyaltyTransactionsTableUpdateCompanionBuilder,
          (LoyaltyTransaction, $$LoyaltyTransactionsTableReferences),
          LoyaltyTransaction,
          PrefetchHooks Function({bool programId})
        > {
  $$LoyaltyTransactionsTableTableManager(
    _$AppDatabase db,
    $LoyaltyTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoyaltyTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoyaltyTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LoyaltyTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> programId = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<int> amountMicroUnits = const Value.absent(),
                Value<int> valueCents = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoyaltyTransactionsCompanion(
                id: id,
                programId: programId,
                transactionType: transactionType,
                sourceType: sourceType,
                sourceId: sourceId,
                amountMicroUnits: amountMicroUnits,
                valueCents: valueCents,
                transactionDate: transactionDate,
                expirationDate: expirationDate,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String programId,
                required String transactionType,
                Value<String?> sourceType = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                required int amountMicroUnits,
                Value<int> valueCents = const Value.absent(),
                required DateTime transactionDate,
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoyaltyTransactionsCompanion.insert(
                id: id,
                programId: programId,
                transactionType: transactionType,
                sourceType: sourceType,
                sourceId: sourceId,
                amountMicroUnits: amountMicroUnits,
                valueCents: valueCents,
                transactionDate: transactionDate,
                expirationDate: expirationDate,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LoyaltyTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (programId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.programId,
                                referencedTable:
                                    $$LoyaltyTransactionsTableReferences
                                        ._programIdTable(db),
                                referencedColumn:
                                    $$LoyaltyTransactionsTableReferences
                                        ._programIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoyaltyTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoyaltyTransactionsTable,
      LoyaltyTransaction,
      $$LoyaltyTransactionsTableFilterComposer,
      $$LoyaltyTransactionsTableOrderingComposer,
      $$LoyaltyTransactionsTableAnnotationComposer,
      $$LoyaltyTransactionsTableCreateCompanionBuilder,
      $$LoyaltyTransactionsTableUpdateCompanionBuilder,
      (LoyaltyTransaction, $$LoyaltyTransactionsTableReferences),
      LoyaltyTransaction,
      PrefetchHooks Function({bool programId})
    >;
typedef $$VehicleExpensesTableCreateCompanionBuilder =
    VehicleExpensesCompanion Function({
      required String id,
      required String vehicleId,
      required String expenseType,
      required int amountCents,
      required DateTime expenseDate,
      Value<int?> mileageMeters,
      Value<String?> description,
      Value<String?> sourceType,
      Value<String?> sourceId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$VehicleExpensesTableUpdateCompanionBuilder =
    VehicleExpensesCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> expenseType,
      Value<int> amountCents,
      Value<DateTime> expenseDate,
      Value<int?> mileageMeters,
      Value<String?> description,
      Value<String?> sourceType,
      Value<String?> sourceId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$VehicleExpensesTableReferences
    extends
        BaseReferences<_$AppDatabase, $VehicleExpensesTable, VehicleExpense> {
  $$VehicleExpensesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.vehicleExpenses.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VehicleExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleExpensesTable> {
  $$VehicleExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expenseType => $composableBuilder(
    column: $table.expenseType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleExpensesTable> {
  $$VehicleExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expenseType => $composableBuilder(
    column: $table.expenseType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleExpensesTable> {
  $$VehicleExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get expenseType => $composableBuilder(
    column: $table.expenseType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mileageMeters => $composableBuilder(
    column: $table.mileageMeters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleExpensesTable,
          VehicleExpense,
          $$VehicleExpensesTableFilterComposer,
          $$VehicleExpensesTableOrderingComposer,
          $$VehicleExpensesTableAnnotationComposer,
          $$VehicleExpensesTableCreateCompanionBuilder,
          $$VehicleExpensesTableUpdateCompanionBuilder,
          (VehicleExpense, $$VehicleExpensesTableReferences),
          VehicleExpense,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$VehicleExpensesTableTableManager(
    _$AppDatabase db,
    $VehicleExpensesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> expenseType = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<DateTime> expenseDate = const Value.absent(),
                Value<int?> mileageMeters = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleExpensesCompanion(
                id: id,
                vehicleId: vehicleId,
                expenseType: expenseType,
                amountCents: amountCents,
                expenseDate: expenseDate,
                mileageMeters: mileageMeters,
                description: description,
                sourceType: sourceType,
                sourceId: sourceId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String expenseType,
                required int amountCents,
                required DateTime expenseDate,
                Value<int?> mileageMeters = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleExpensesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                expenseType: expenseType,
                amountCents: amountCents,
                expenseDate: expenseDate,
                mileageMeters: mileageMeters,
                description: description,
                sourceType: sourceType,
                sourceId: sourceId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehicleExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable:
                                    $$VehicleExpensesTableReferences
                                        ._vehicleIdTable(db),
                                referencedColumn:
                                    $$VehicleExpensesTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VehicleExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleExpensesTable,
      VehicleExpense,
      $$VehicleExpensesTableFilterComposer,
      $$VehicleExpensesTableOrderingComposer,
      $$VehicleExpensesTableAnnotationComposer,
      $$VehicleExpensesTableCreateCompanionBuilder,
      $$VehicleExpensesTableUpdateCompanionBuilder,
      (VehicleExpense, $$VehicleExpensesTableReferences),
      VehicleExpense,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      required String key,
      Value<String> valueJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> key,
      Value<String> valueJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get valueJson =>
      $composableBuilder(column: $table.valueJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> valueJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(
                key: key,
                valueJson: valueJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                Value<String> valueJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                key: key,
                valueJson: valueJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$DataImportsTableCreateCompanionBuilder =
    DataImportsCompanion Function({
      required String id,
      required String source,
      Value<DateTime> importDate,
      required String status,
      Value<int> importedCount,
      Value<String?> errorMessage,
      Value<int> rowid,
    });
typedef $$DataImportsTableUpdateCompanionBuilder =
    DataImportsCompanion Function({
      Value<String> id,
      Value<String> source,
      Value<DateTime> importDate,
      Value<String> status,
      Value<int> importedCount,
      Value<String?> errorMessage,
      Value<int> rowid,
    });

class $$DataImportsTableFilterComposer
    extends Composer<_$AppDatabase, $DataImportsTable> {
  $$DataImportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importDate => $composableBuilder(
    column: $table.importDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedCount => $composableBuilder(
    column: $table.importedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DataImportsTableOrderingComposer
    extends Composer<_$AppDatabase, $DataImportsTable> {
  $$DataImportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importDate => $composableBuilder(
    column: $table.importDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedCount => $composableBuilder(
    column: $table.importedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DataImportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DataImportsTable> {
  $$DataImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get importDate => $composableBuilder(
    column: $table.importDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get importedCount => $composableBuilder(
    column: $table.importedCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );
}

class $$DataImportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DataImportsTable,
          DataImport,
          $$DataImportsTableFilterComposer,
          $$DataImportsTableOrderingComposer,
          $$DataImportsTableAnnotationComposer,
          $$DataImportsTableCreateCompanionBuilder,
          $$DataImportsTableUpdateCompanionBuilder,
          (
            DataImport,
            BaseReferences<_$AppDatabase, $DataImportsTable, DataImport>,
          ),
          DataImport,
          PrefetchHooks Function()
        > {
  $$DataImportsTableTableManager(_$AppDatabase db, $DataImportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DataImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DataImportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DataImportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> importDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> importedCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DataImportsCompanion(
                id: id,
                source: source,
                importDate: importDate,
                status: status,
                importedCount: importedCount,
                errorMessage: errorMessage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String source,
                Value<DateTime> importDate = const Value.absent(),
                required String status,
                Value<int> importedCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DataImportsCompanion.insert(
                id: id,
                source: source,
                importDate: importDate,
                status: status,
                importedCount: importedCount,
                errorMessage: errorMessage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DataImportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DataImportsTable,
      DataImport,
      $$DataImportsTableFilterComposer,
      $$DataImportsTableOrderingComposer,
      $$DataImportsTableAnnotationComposer,
      $$DataImportsTableCreateCompanionBuilder,
      $$DataImportsTableUpdateCompanionBuilder,
      (
        DataImport,
        BaseReferences<_$AppDatabase, $DataImportsTable, DataImport>,
      ),
      DataImport,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder =
    AuditLogsCompanion Function({
      required String id,
      required String entityType,
      required String entityId,
      required String action,
      Value<String?> beforeJson,
      Value<String?> afterJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$AuditLogsTableUpdateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<String> id,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> action,
      Value<String?> beforeJson,
      Value<String?> afterJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get afterJson => $composableBuilder(
    column: $table.afterJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get afterJson => $composableBuilder(
    column: $table.afterJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get afterJson =>
      $composableBuilder(column: $table.afterJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> beforeJson = const Value.absent(),
                Value<String?> afterJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                beforeJson: beforeJson,
                afterJson: afterJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityId,
                required String action,
                Value<String?> beforeJson = const Value.absent(),
                Value<String?> afterJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                beforeJson: beforeJson,
                afterJson: afterJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$MileageScalesTableTableManager get mileageScales =>
      $$MileageScalesTableTableManager(_db, _db.mileageScales);
  $$MileageScaleBracketsTableTableManager get mileageScaleBrackets =>
      $$MileageScaleBracketsTableTableManager(_db, _db.mileageScaleBrackets);
  $$TripsTableTableManager get trips =>
      $$TripsTableTableManager(_db, _db.trips);
  $$OperatorsTableTableManager get operators =>
      $$OperatorsTableTableManager(_db, _db.operators);
  $$StationsTableTableManager get stations =>
      $$StationsTableTableManager(_db, _db.stations);
  $$TariffsTableTableManager get tariffs =>
      $$TariffsTableTableManager(_db, _db.tariffs);
  $$ChargingSessionsTableTableManager get chargingSessions =>
      $$ChargingSessionsTableTableManager(_db, _db.chargingSessions);
  $$FuelSessionsTableTableManager get fuelSessions =>
      $$FuelSessionsTableTableManager(_db, _db.fuelSessions);
  $$LoyaltyProgramsTableTableManager get loyaltyPrograms =>
      $$LoyaltyProgramsTableTableManager(_db, _db.loyaltyPrograms);
  $$LoyaltyTransactionsTableTableManager get loyaltyTransactions =>
      $$LoyaltyTransactionsTableTableManager(_db, _db.loyaltyTransactions);
  $$VehicleExpensesTableTableManager get vehicleExpenses =>
      $$VehicleExpensesTableTableManager(_db, _db.vehicleExpenses);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$DataImportsTableTableManager get dataImports =>
      $$DataImportsTableTableManager(_db, _db.dataImports);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
}
