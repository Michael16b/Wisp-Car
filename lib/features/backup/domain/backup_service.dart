import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/database/app_database.dart';

class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

class BackupService {
  const BackupService(this.database);

  final AppDatabase database;

  static const formatVersion = 1;

  static const tableNames = <String>[
    'vehicles',
    'mileage_scales',
    'mileage_scale_brackets',
    'trips',
    'operators',
    'stations',
    'tariffs',
    'charging_sessions',
    'fuel_sessions',
    'loyalty_programs',
    'loyalty_transactions',
    'vehicle_expenses',
    'settings',
    'data_imports',
    'audit_logs',
  ];

  Future<Map<String, dynamic>> exportJson() async {
    final tables = <String, List<Map<String, dynamic>>>{};

    for (final tableName in tableNames) {
      final rows = await database
          .customSelect('SELECT * FROM $tableName')
          .get();
      tables[tableName] = rows.map((row) => _jsonSafe(row.data)).toList();
    }

    return {
      'format': 'wisp-car-backup',
      'version': formatVersion,
      'createdAt': DateTime.now().toIso8601String(),
      'tables': tables,
    };
  }

  Future<File> saveJsonBackup() async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .split('.')
        .first;
    final file = File(
      '${directory.path}${Platform.pathSeparator}wisp-car-backup-$timestamp.json',
    );
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(await exportJson()),
      flush: true,
    );
    return file;
  }

  Map<String, dynamic> validateBackup(String source) {
    Map<String, dynamic> document;
    try {
      final decoded = jsonDecode(source);
      if (decoded is! Map<String, dynamic>) {
        throw const BackupFormatException('La racine JSON doit être un objet');
      }
      document = decoded;
    } on FormatException {
      throw const BackupFormatException('JSON invalide');
    }

    if (document['format'] != 'wisp-car-backup') {
      throw const BackupFormatException('Format de sauvegarde Wisp Car requis');
    }
    if (document['version'] != formatVersion) {
      throw BackupFormatException(
        'Version de sauvegarde incompatible: ${document['version']}',
      );
    }

    final tables = document['tables'];
    if (tables is! Map<String, dynamic>) {
      throw const BackupFormatException('La section tables est invalide');
    }

    for (final tableName in tableNames) {
      if (tables[tableName] is! List) {
        throw BackupFormatException('Table manquante ou invalide: $tableName');
      }
    }

    return document;
  }

  Future<void> restoreBackup(String source) async {
    final document = validateBackup(source);
    final tables = document['tables'] as Map<String, dynamic>;
    final legacyOdometerIds = <String>[];
    for (final row in tables['vehicles'] as List<dynamic>) {
      if (row is Map && row['odometer_offset_meters'] == null) {
        final id = row['id'];
        if (id is String) legacyOdometerIds.add(id);
      }
    }

    await database.transaction(() async {
      for (final tableName in tableNames.reversed) {
        await database.customStatement('DELETE FROM $tableName');
      }

      for (final tableName in tableNames) {
        final rows = tables[tableName] as List<dynamic>;
        for (final row in rows) {
          if (row is! Map) {
            throw const BackupFormatException(
              'Une ligne de sauvegarde est invalide',
            );
          }
          final values = row.map(
            (key, value) => MapEntry(key.toString(), value),
          );
          final columns = values.keys.toList();
          if (columns.isEmpty) continue;

          final placeholders = List<String>.filled(
            columns.length,
            '?',
          ).join(', ');
          await database.customStatement(
            'INSERT INTO $tableName (${columns.join(', ')}) VALUES ($placeholders)',
            columns.map((column) => _databaseValue(values[column])).toList(),
          );
        }
      }
      for (final id in legacyOdometerIds) {
        final row = await database
            .customSelect(
              'SELECT current_mileage_meters, (SELECT COALESCE(SUM(distance_meters), 0) FROM trips WHERE trips.vehicle_id = vehicles.id) AS trip_meters FROM vehicles WHERE id = ?',
              variables: [Variable.withString(id)],
            )
            .getSingleOrNull();
        if (row == null) continue;
        final startingMileage = row.read<int>('current_mileage_meters');
        final tripMeters = row.read<int>('trip_meters');
        await database.customStatement(
          'UPDATE vehicles SET odometer_offset_meters = ?, current_mileage_meters = ? WHERE id = ?',
          [startingMileage, startingMileage + tripMeters, id],
        );
      }
    });
  }

  Future<String> buildTripsCsv() async {
    final rows = await database
        .customSelect('SELECT * FROM trips ORDER BY trip_date DESC')
        .get();
    final csv = _csv([
      [
        'id',
        'trip_date',
        'departure',
        'destination',
        'distance_meters',
        'trip_type',
        'mileage_amount_cents',
        'reimbursed_amount_cents',
      ],
      for (final row in rows)
        [
          row.data['id'],
          row.data['trip_date'],
          row.data['departure'],
          row.data['destination'],
          row.data['distance_meters'],
          row.data['trip_type'],
          row.data['mileage_amount_cents'],
          row.data['reimbursed_amount_cents'],
        ],
    ]);
    return csv;
  }

  Future<File> exportTripsCsv() async {
    return _saveCsv('trips', await buildTripsCsv());
  }

  Future<File> exportExpensesCsv() async {
    final rows = await database
        .customSelect(
          'SELECT * FROM vehicle_expenses ORDER BY expense_date DESC',
        )
        .get();
    final csv = _csv([
      [
        'id',
        'vehicle_id',
        'expense_type',
        'amount_cents',
        'expense_date',
        'description',
      ],
      for (final row in rows)
        [
          row.data['id'],
          row.data['vehicle_id'],
          row.data['expense_type'],
          row.data['amount_cents'],
          row.data['expense_date'],
          row.data['description'],
        ],
    ]);
    return _saveCsv('expenses', csv);
  }

  Future<File> exportLoyaltyCsv() async {
    final rows = await database
        .customSelect(
          'SELECT * FROM loyalty_transactions ORDER BY transaction_date DESC',
        )
        .get();
    final csv = _csv([
      [
        'id',
        'program_id',
        'transaction_type',
        'amount_micro_units',
        'value_cents',
        'transaction_date',
        'expiration_date',
        'notes',
      ],
      for (final row in rows)
        [
          row.data['id'],
          row.data['program_id'],
          row.data['transaction_type'],
          row.data['amount_micro_units'],
          row.data['value_cents'],
          row.data['transaction_date'],
          row.data['expiration_date'],
          row.data['notes'],
        ],
    ]);
    return _saveCsv('loyalty', csv);
  }

  Map<String, dynamic> _jsonSafe(Map<String, Object?> row) {
    return row.map((key, value) {
      if (value is DateTime) return MapEntry(key, value.toIso8601String());
      if (value is bool) return MapEntry(key, value ? 1 : 0);
      if (value is BigInt) return MapEntry(key, value.toString());
      return MapEntry(key, value);
    });
  }

  Object? _databaseValue(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    if (value is String) {
      final timestamp = DateTime.tryParse(value);
      if (timestamp != null && value.contains('T')) {
        return timestamp.millisecondsSinceEpoch;
      }
      return value;
    }
    if (value is bool) return value ? 1 : 0;
    if (value is Map || value is List) return jsonEncode(value);
    return value.toString();
  }

  String _csv(List<List<dynamic>> rows) {
    return rows
        .map(
          (row) => row
              .map((value) {
                final text = value?.toString() ?? '';
                if (text.contains(',') ||
                    text.contains('"') ||
                    text.contains('\n')) {
                  return '"${text.replaceAll('"', '""')}"';
                }
                return text;
              })
              .join(','),
        )
        .join('\n');
  }

  Future<File> _saveCsv(String name, String csv) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .split('.')
        .first;
    final file = File(
      '${directory.path}${Platform.pathSeparator}wisp-car-$name-$timestamp.csv',
    );
    await file.writeAsString(csv, flush: true);
    return file;
  }
}
