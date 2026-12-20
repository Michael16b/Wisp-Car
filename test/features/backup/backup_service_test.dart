import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/features/backup/domain/backup_service.dart';

void main() {
  test('exports and restores a complete versioned backup', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database
        .into(database.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'backup-vehicle',
            name: 'VÃƒÂ©hicule sauvegardÃƒÂ©',
            energyType: 'electric',
          ),
        );

    final backupService = BackupService(database);
    final exported = await backupService.exportJson();
    expect(exported['format'], 'wisp-car-backup');
    expect(exported['version'], BackupService.formatVersion);

    final source = jsonEncode(exported);
    final validated = backupService.validateBackup(source);
    expect(validated['tables'], isA<Map<String, dynamic>>());

    await backupService.restoreBackup(source);
    final vehicles = await database.select(database.vehicles).get();
    expect(vehicles, hasLength(1));
    expect(vehicles.single.id, 'backup-vehicle');
  });

  test('rejects invalid backup format and version', () {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final backupService = BackupService(database);

    expect(
      () => backupService.validateBackup('{"format":"other","version":1}'),
      throwsA(isA<BackupFormatException>()),
    );
    expect(
      () => backupService.validateBackup('{broken'),
      throwsA(isA<BackupFormatException>()),
    );
    expect(
      () => backupService.validateBackup(
        '{"format":"wisp-car-backup","version":99,"tables":{}}',
      ),
      throwsA(isA<BackupFormatException>()),
    );
  });

  test('exports trip CSV with quoted French values', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database
        .into(database.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'csv-vehicle',
            name: 'CSV',
            energyType: 'electric',
          ),
        );
    await database
        .into(database.trips)
        .insert(
          TripsCompanion.insert(
            id: 'csv-trip',
            vehicleId: 'csv-vehicle',
            tripDate: DateTime(2026, 12, 20),
            departure: const Value('Paris, centre'),
            destination: const Value('Versailles'),
            distanceMeters: 22000,
            mileageAmountCents: const Value(550),
            reimbursedAmountCents: const Value(550),
          ),
        );

    final csv = await BackupService(database).buildTripsCsv();
    expect(csv, contains('trip_date'));
    expect(csv, contains('"Paris, centre"'));
  });
}
