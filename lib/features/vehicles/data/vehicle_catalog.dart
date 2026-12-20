import 'dart:convert';
import 'dart:io';

/// European EV variants and WLTP data from the CC-BY-SA-4.0 EVDB dataset.
/// Legacy NHTSA vPIC models remain a fallback for non-electric vehicles.
class VehicleCatalog {
  static const _evDbUrl = 'https://gaia-charge.github.io/evdb/v1/vehicles.json';
  static List<VehicleModel>? _electricVehicles;

  static Future<List<String>> makes({String energyType = 'electric'}) async {
    if (energyType == 'electric') {
      try {
        final all = await _loadElectricVehicles();
        return all.map((item) => item.make).toSet().toList()..sort();
      } catch (_) {
        // Continue with the public make catalogue if EVDB is unavailable.
      }
    }
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final response = await (await client.getUrl(
        Uri.https('vpic.nhtsa.dot.gov', '/api/vehicles/GetAllMakes', {
          'format': 'json',
        }),
      )).close();
      if (response.statusCode != 200) return const [];
      final rows =
          (jsonDecode(await response.transform(utf8.decoder).join())
                  as Map<String, dynamic>)['Results']
              as List? ??
          const [];
      return rows
          .map((row) => '${row['MakeName'] ?? ''}'.trim())
          .where((name) => name.isNotEmpty)
          .toSet()
          .toList()
        ..sort();
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }

  static Future<List<VehicleModel>> search(
    String query, {
    String energyType = 'electric',
  }) async {
    final term = query.trim().toLowerCase();
    if (term.length < 2) return const [];
    if (energyType == 'electric') {
      try {
        final vehicles = await _loadElectricVehicles();
        final matches = vehicles.where(
          (item) => '${item.make} ${item.model} ${item.variant}'
              .toLowerCase()
              .contains(term),
        );
        final results = matches.take(40).toList();
        if (results.isNotEmpty) return results;
      } catch (_) {
        // If the open EV dataset is temporarily unavailable, continue with
        // the general make/model catalog below.
      }
    }
    return _searchVpic(query.trim());
  }

  static Future<List<VehicleModel>> _loadElectricVehicles() async {
    if (_electricVehicles != null) return _electricVehicles!;
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.getUrl(Uri.parse(_evDbUrl));
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 vehicle-catalog',
      );
      final response = await request.close();
      if (response.statusCode != 200) {
        throw HttpException('EV catalog HTTP ${response.statusCode}');
      }
      final payload =
          jsonDecode(await response.transform(utf8.decoder).join())
              as Map<String, dynamic>;
      final rows = payload['results'] as List? ?? const [];
      _electricVehicles = rows
          .map((row) => VehicleModel.fromEvDbJson(row as Map<String, dynamic>))
          .where((item) => item.make.isNotEmpty && item.model.isNotEmpty)
          .toList();
      return _electricVehicles!;
    } finally {
      client.close(force: true);
    }
  }

  static Future<List<VehicleModel>> _searchVpic(String query) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https(
        'vpic.nhtsa.dot.gov',
        '/api/vehicles/GetModelsForMake/$query',
        {'format': 'json'},
      );
      final response = await (await client.getUrl(uri)).close();
      if (response.statusCode != 200) return const [];
      final rows =
          (jsonDecode(await response.transform(utf8.decoder).join())
                  as Map<String, dynamic>)['Results']
              as List? ??
          const [];
      return rows
          .map(
            (row) => VehicleModel(
              make: '${row['Make_Name'] ?? ''}',
              model: '${row['Model_Name'] ?? ''}',
            ),
          )
          .where((item) => item.model.isNotEmpty)
          .take(30)
          .toList();
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }
}

class VehicleModel {
  const VehicleModel({
    required this.make,
    required this.model,
    this.variant = '',
    this.year,
    this.wltpRangeKm,
    this.batteryUsableKwh,
    this.consumptionWhPerKm,
  });
  final String make;
  final String model;
  final String variant;
  final int? year;
  final int? wltpRangeKm;
  final double? batteryUsableKwh;
  final int? consumptionWhPerKm;

  factory VehicleModel.fromEvDbJson(Map<String, dynamic> item) {
    final range = (item['range_wltp_km'] as num?)?.round();
    final usableKwh = (item['battery_usable_kwh'] as num?)?.toDouble();
    return VehicleModel(
      make: '${item['brand'] ?? ''}',
      model: '${item['model'] ?? ''}',
      variant: '${item['variant_name'] ?? ''}',
      year: (item['model_year'] as num?)?.toInt(),
      wltpRangeKm: range,
      batteryUsableKwh: usableKwh,
      consumptionWhPerKm: range != null && range > 0 && usableKwh != null
          ? (usableKwh * 1000 / range).round()
          : null,
    );
  }

  String get displayName => variant.isEmpty ? model : '$model · $variant';
}
