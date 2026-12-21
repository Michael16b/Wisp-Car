import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Vehicles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get brand => text().withDefault(const Constant(''))();
  TextColumn get model => text().withDefault(const Constant(''))();
  IntColumn get year => integer().nullable()();
  TextColumn get registration => text().nullable()();
  TextColumn get energyType => text()();
  IntColumn get fiscalPower => integer().nullable()();
  IntColumn get currentMileageMeters =>
      integer().withDefault(const Constant(0))();
  IntColumn get odometerOffsetMeters => integer().nullable()();
  IntColumn get currentBatteryPermille => integer().nullable()();
  BoolColumn get professionalUse =>
      boolean().withDefault(const Constant(false))();
  IntColumn get batteryCapacityWh => integer().nullable()();
  IntColumn get batteryUsableWh => integer().nullable()();
  IntColumn get wltpRangeMeters => integer().nullable()();
  IntColumn get referenceConsumptionWhPerKm => integer().nullable()();
  IntColumn get tankCapacityMl => integer().nullable()();
  TextColumn get fuelType => text().nullable()();
  IntColumn get batteryDegradationPermille => integer().nullable()();
  IntColumn get chargingLossPermille => integer().nullable()();
  RealColumn get temperatureReferenceCelsius => real().nullable()();
  BoolColumn get hasLease => boolean().withDefault(const Constant(false))();
  IntColumn get leaseMonthlyPaymentCents =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get leaseContractEndDate => dateTime().nullable()();
  IntColumn get leaseMileageLimitMeters => integer().nullable()();
  IntColumn get leasePenaltyCentsPerKm => integer().nullable()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get serviceDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'vehicles';
}

class MileageScales extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get scaleType => text()();
  IntColumn get fiscalYear => integer().nullable()();
  DateTimeColumn get effectiveFrom => dateTime()();
  DateTimeColumn get effectiveTo => dateTime().nullable()();
  TextColumn get vehicleCategory => text().nullable()();
  TextColumn get formulaType => text().nullable()();
  TextColumn get configurationJson =>
      text().withDefault(const Constant('{}'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'mileage_scales';
}

class MileageScaleBrackets extends Table {
  TextColumn get id => text()();
  TextColumn get scaleId =>
      text().references(MileageScales, #id, onDelete: KeyAction.cascade)();
  IntColumn get lowerBoundMeters => integer().withDefault(const Constant(0))();
  IntColumn get upperBoundMeters => integer().nullable()();
  IntColumn get rateMicroEurosPerKm => integer().nullable()();
  IntColumn get fixedAmountCents => integer().nullable()();
  TextColumn get formula => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'mileage_scale_brackets';
}

class Trips extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get scaleId => text().nullable().references(MileageScales, #id)();
  DateTimeColumn get tripDate => dateTime()();
  TextColumn get departure => text().nullable()();
  TextColumn get destination => text().nullable()();
  IntColumn get distanceMeters => integer()();
  TextColumn get tripType =>
      text().withDefault(const Constant('professional'))();
  TextColumn get roadType => text().withDefault(const Constant('road'))();
  TextColumn get category => text().withDefault(const Constant('other'))();
  TextColumn get status => text().withDefault(const Constant('completed'))();
  IntColumn get mileageAmountCents =>
      integer().withDefault(const Constant(0))();
  IntColumn get reimbursedAmountCents =>
      integer().withDefault(const Constant(0))();
  TextColumn get scaleSnapshotJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'trips';
}

class Operators extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text().nullable()();
  TextColumn get website => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'operators';
}

class Stations extends Table {
  TextColumn get id => text()();
  TextColumn get operatorId => text().nullable().references(
    Operators,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get stationType => text().nullable()();
  TextColumn get energyTypes => text().withDefault(const Constant(''))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'stations';
}

class Tariffs extends Table {
  TextColumn get id => text()();
  TextColumn get stationId =>
      text().references(Stations, #id, onDelete: KeyAction.cascade)();
  TextColumn get energyType => text()();
  IntColumn get priceMicroEurosPerUnit => integer().nullable()();
  IntColumn get sessionFeeCents => integer().withDefault(const Constant(0))();
  IntColumn get pricePerMinuteMicroEuros => integer().nullable()();
  IntColumn get occupancyFeeCents => integer().nullable()();
  IntColumn get subscriptionFeeCents => integer().nullable()();
  IntColumn get discountPermille => integer().nullable()();
  DateTimeColumn get validFrom => dateTime()();
  DateTimeColumn get validTo => dateTime().nullable()();
  DateTimeColumn get collectedAt => dateTime().nullable()();
  DateTimeColumn get verifiedAt => dateTime().nullable()();
  TextColumn get source => text().withDefault(const Constant('manual'))();
  TextColumn get verificationStatus =>
      text().withDefault(const Constant('unverified'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'tariffs';
}

class ChargingSessions extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get stationId => text().nullable().references(Stations, #id)();
  TextColumn get tariffId => text().nullable().references(Tariffs, #id)();
  DateTimeColumn get sessionDate => dateTime()();
  IntColumn get energyWh => integer().nullable()();
  IntColumn get batteryStartPermille => integer().nullable()();
  IntColumn get batteryEndPermille => integer().nullable()();
  IntColumn get amountPaidCents => integer().nullable()();
  IntColumn get estimatedAmountCents => integer().nullable()();
  IntColumn get loyaltyValueCents => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'charging_sessions';
}

class FuelSessions extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get stationId => text().nullable().references(Stations, #id)();
  DateTimeColumn get sessionDate => dateTime()();
  TextColumn get fuelType => text()();
  IntColumn get quantityMl => integer()();
  IntColumn get unitPriceMicroEurosPerLiter => integer()();
  IntColumn get totalPaidCents => integer()();
  IntColumn get mileageMeters => integer()();
  BoolColumn get isCompleteFill =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'fuel_sessions';
}

class LoyaltyPrograms extends Table {
  TextColumn get id => text()();
  TextColumn get operatorId => text().nullable().references(Operators, #id)();
  TextColumn get name => text()();
  TextColumn get currencyType => text().withDefault(const Constant('eur'))();
  IntColumn get conversionRateMicroUnitsPerEuro => integer().nullable()();
  TextColumn get rulesJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get effectiveFrom => dateTime()();
  DateTimeColumn get effectiveTo => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'loyalty_programs';
}

class LoyaltyTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get programId =>
      text().references(LoyaltyPrograms, #id, onDelete: KeyAction.cascade)();
  TextColumn get transactionType => text()();
  TextColumn get sourceType => text().nullable()();
  TextColumn get sourceId => text().nullable()();
  IntColumn get amountMicroUnits => integer()();
  IntColumn get valueCents => integer().withDefault(const Constant(0))();
  DateTimeColumn get transactionDate => dateTime()();
  DateTimeColumn get expirationDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'loyalty_transactions';
}

class VehicleExpenses extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get expenseType => text()();
  IntColumn get amountCents => integer()();
  DateTimeColumn get expenseDate => dateTime()();
  IntColumn get mileageMeters => integer().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get sourceType => text().nullable()();
  TextColumn get sourceId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'vehicle_expenses';
}

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get valueJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {key};

  @override
  String get tableName => 'settings';
}

class DataImports extends Table {
  TextColumn get id => text()();
  TextColumn get source => text()();
  DateTimeColumn get importDate => dateTime().withDefault(currentDateAndTime)();
  TextColumn get status => text()();
  IntColumn get importedCount => integer().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'data_imports';
}

class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get beforeJson => text().nullable()();
  TextColumn get afterJson => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'audit_logs';
}

@DriftDatabase(
  tables: [
    Vehicles,
    MileageScales,
    MileageScaleBrackets,
    Trips,
    Operators,
    Stations,
    Tariffs,
    ChargingSessions,
    FuelSessions,
    LoyaltyPrograms,
    LoyaltyTransactions,
    VehicleExpenses,
    Settings,
    DataImports,
    AuditLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(vehicles, vehicles.hasLease);
        await migrator.addColumn(vehicles, vehicles.leaseMonthlyPaymentCents);
        await migrator.addColumn(vehicles, vehicles.leaseContractEndDate);
        await migrator.addColumn(vehicles, vehicles.leaseMileageLimitMeters);
        await migrator.addColumn(vehicles, vehicles.leasePenaltyCentsPerKm);
      }
      if (from < 3) {
        // Store lease penalties in milli-euros/km so rates such as 0.064 are
        // not rounded to 0.06 when the form is saved.
        await customStatement(
          'UPDATE vehicles SET lease_penalty_cents_per_km = lease_penalty_cents_per_km * 10 WHERE lease_penalty_cents_per_km IS NOT NULL',
        );
      }
      if (from < 4) {
        await migrator.addColumn(vehicles, vehicles.odometerOffsetMeters);
        final vehicleColumns = await customSelect(
          'PRAGMA table_info(vehicles)',
        ).get();
        final hasCurrentMileage = vehicleColumns.any(
          (column) => column.read<String>('name') == 'current_mileage_meters',
        );
        if (hasCurrentMileage) {
          await customStatement(
            'UPDATE vehicles SET odometer_offset_meters = current_mileage_meters',
          );
        }
        final tripsTable = await customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'trips'",
        ).getSingleOrNull();
        if (hasCurrentMileage && tripsTable != null) {
          await customStatement('''
            UPDATE vehicles
            SET current_mileage_meters = current_mileage_meters + (
              SELECT COALESCE(SUM(distance_meters), 0)
              FROM trips
              WHERE trips.vehicle_id = vehicles.id
            )
          ''');
        }
      }
      if (from < 5) {
        await migrator.addColumn(vehicles, vehicles.currentBatteryPermille);
        await migrator.addColumn(vehicles, vehicles.professionalUse);
        final tripsTable = await customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'trips'",
        ).getSingleOrNull();
        if (tripsTable != null) {
          await migrator.addColumn(trips, trips.roadType);
        }
      }
    },
  );

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(
        '${directory.path}${Platform.pathSeparator}wisp_car.sqlite',
      );
      return NativeDatabase.createInBackground(file);
    });
  }
}
