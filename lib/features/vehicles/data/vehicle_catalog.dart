import 'dart:convert';
import 'dart:io';

/// Combines the European EVDB variants with the global NHTSA make catalogue.
/// Search is accent-insensitive so `e-C3` and `ë-C3` resolve identically.
class VehicleCatalog {
  static const _evDbUrl = 'https://gaia-charge.github.io/evdb/v1/vehicles.json';
  static const _brandLogoIndexUrl =
      'https://raw.githubusercontent.com/vehiclespecs/brand-logos/main/brands.json';
  static List<VehicleModel>? _electricVehicles;
  static List<String>? _makes;
  static Map<String, String>? _brandLogoFiles;
  static Future<void>? _brandLogoLoad;

  static Future<void> ensureBrandLogoIndex() async {
    if (_brandLogoFiles != null) return;
    final pending = _brandLogoLoad ??= _loadLogoBrands().then((_) {});
    try {
      await pending;
    } catch (_) {
      if (identical(_brandLogoLoad, pending)) _brandLogoLoad = null;
    }
  }

  static String? brandLogoUrl(String brand, {Map<String, String>? logoFiles}) {
    final normalized = normalize(brand);
    final index = logoFiles ?? _brandLogoFiles;
    if (index == null) return null;
    for (final entry in index.entries) {
      if (normalize(entry.key) == normalized) {
        return 'https://cdn.jsdelivr.net/gh/vehiclespecs/brand-logos@main/${Uri.encodeComponent(entry.value)}';
      }
    }
    return null;
  }

  static String normalize(String value) => value
      .toLowerCase()
      .replaceAll('ë', 'e')
      .replaceAll('é', 'e')
      .replaceAll('è', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('ï', 'i')
      .replaceAll('î', 'i')
      .replaceAll('ö', 'o')
      .replaceAll('ü', 'u')
      .replaceAll('ç', 'c')
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  static Future<List<String>> makes({String energyType = 'all'}) async {
    if (_makes != null) {
      if (_brandLogoFiles == null) {
        try {
          final logoBrands = await _loadLogoBrands();
          _makes = {..._makes!, ...logoBrands.keys}.toList()
            ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
        } catch (_) {
          // Keep the cached catalogue; a later call can retry the logo index.
        }
      }
      return _makes!;
    }
    final results = <String>{..._fallbackMakes};
    try {
      final vehicles = await _loadElectricVehicles();
      results.addAll(vehicles.map((item) => item.make));
    } catch (_) {}
    try {
      results.addAll((await _loadLogoBrands()).keys);
    } catch (_) {
      // EVDB and the curated fallback list keep setup useful offline.
    }
    _makes = results.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return _makes!;
  }

  static Future<List<VehicleModel>> search(
    String query, {
    String energyType = 'all',
  }) async {
    final term = normalize(query);
    if (term.length < 2) return const [];
    final directCuratedMatch = _curatedElectricModels.where((item) {
      final searchable = normalize('${item.model} ${item.variant}');
      return searchable == term || searchable.startsWith('$term ');
    }).toList();
    if (directCuratedMatch.isNotEmpty) return directCuratedMatch;
    final results = <VehicleModel>[];
    try {
      final vehicles = await _loadElectricVehicles();
      results.addAll(
        vehicles.where((item) {
          final searchable = normalize(
            '${item.make} ${item.model} ${item.variant}',
          );
          return searchable.contains(term);
        }),
      );
    } catch (_) {}
    results.addAll(
      _curatedElectricModels.where((item) {
        final searchable = normalize(
          '${item.make} ${item.model} ${item.variant}',
        );
        return searchable.contains(term);
      }),
    );

    final knownMakes = <String>{
      ..._fallbackMakes,
      ...?_makes,
      ...?_brandLogoFiles?.keys,
    };
    final isKnownMake = knownMakes.any((make) {
      final normalized = normalize(make);
      return normalized == term ||
          normalized.contains(term) ||
          term.contains(normalized);
    });
    if (results.isNotEmpty && !isKnownMake) {
      results.sort((a, b) {
        final aName = normalize('${a.make} ${a.displayName}');
        final bName = normalize('${b.make} ${b.displayName}');
        final aExact = normalize(a.displayName) == term ? 0 : 1;
        final bExact = normalize(b.displayName) == term ? 0 : 1;
        final exactOrder = aExact.compareTo(bExact);
        if (exactOrder != 0) return exactOrder;
        final aStarts = aName.startsWith(term) ? 0 : 1;
        final bStarts = bName.startsWith(term) ? 0 : 1;
        final prefixOrder = aStarts.compareTo(bStarts);
        return prefixOrder != 0 ? prefixOrder : aName.compareTo(bName);
      });
      return results.take(60).toList();
    }

    // vPIC is a useful all-fuel fallback when the query is a make name.
    final makesList = await makes();
    final matchingMakes = makesList
        .where((make) {
          final normalized = normalize(make);
          return normalized == term ||
              normalized.contains(term) ||
              term.contains(normalized);
        })
        .take(3);
    for (final make in matchingMakes) {
      try {
        results.addAll(await _searchVpic(make));
      } catch (_) {}
    }

    final unique = <String, VehicleModel>{};
    for (final item in results) {
      final key = normalize('${item.make} ${item.displayName}');
      unique.putIfAbsent(key, () => item);
    }
    final sorted = unique.values.toList()
      ..sort((a, b) {
        final aName = normalize('${a.make} ${a.displayName}');
        final bName = normalize('${b.make} ${b.displayName}');
        final aStarts = aName.startsWith(term) ? 0 : 1;
        final bStarts = bName.startsWith(term) ? 0 : 1;
        final byMatch = aStarts.compareTo(bStarts);
        return byMatch != 0 ? byMatch : aName.compareTo(bName);
      });
    return sorted.take(60).toList();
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

  static Future<List<VehicleModel>> _searchVpic(String make) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https(
        'vpic.nhtsa.dot.gov',
        '/api/vehicles/GetModelsForMake/${Uri.encodeComponent(make)}',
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
              make: '${row['Make_Name'] ?? make}',
              model: '${row['Model_Name'] ?? ''}',
              energyType: 'thermal',
            ),
          )
          .where((item) => item.model.isNotEmpty)
          .toList();
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }

  static Future<Map<String, String>> _loadLogoBrands() async {
    if (_brandLogoFiles != null) return _brandLogoFiles!;
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final request = await client.getUrl(Uri.parse(_brandLogoIndexUrl));
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 vehicle-brand-index',
      );
      final response = await request.close();
      if (response.statusCode != 200) {
        throw HttpException('Brand index HTTP ${response.statusCode}');
      }
      final payload =
          jsonDecode(await response.transform(utf8.decoder).join())
              as Map<String, dynamic>;
      _brandLogoFiles = parseLogoIndex(payload);
      return _brandLogoFiles!;
    } finally {
      client.close(force: true);
    }
  }

  static Map<String, String> parseLogoIndex(Map<String, dynamic> payload) =>
      payload.map((brand, file) => MapEntry(brand, file as String));

  static const _fallbackMakes = <String>{
    'Abarth',
    'Acura',
    'Aiways',
    'Alfa Romeo',
    'Alpine',
    'Aston Martin',
    'Audi',
    'Bentley',
    'BMW',
    'BYD',
    'Cadillac',
    'Chery',
    'Chevrolet',
    'Chrysler',
    'Citroën',
    'Cupra',
    'Dacia',
    'Daewoo',
    'Daihatsu',
    'Dodge',
    'DS Automobiles',
    'Ferrari',
    'Fiat',
    'Fisker',
    'Ford',
    'Genesis',
    'GMC',
    'Honda',
    'Hyundai',
    'Infiniti',
    'Isuzu',
    'Jaguar',
    'Jeep',
    'Kia',
    'Lamborghini',
    'Lancia',
    'Land Rover',
    'Leapmotor',
    'Lexus',
    'Lincoln',
    'Lotus',
    'Lucid',
    'Lynk & Co',
    'Maserati',
    'Mazda',
    'McLaren',
    'Mercedes-Benz',
    'MG',
    'Mini',
    'Mitsubishi',
    'Nissan',
    'Opel',
    'Peugeot',
    'Polestar',
    'Porsche',
    'Renault',
    'Rivian',
    'Rolls-Royce',
    'Saab',
    'Seat',
    'Škoda',
    'Smart',
    'Subaru',
    'Suzuki',
    'Tesla',
    'Toyota',
    'Volkswagen',
    'Volvo',
    'XPeng',
  };

  // The upstream EV catalogue can lag newly introduced European trims.
  // Keep the French ë-C3 entry available for direct model search and offline use.
  static const _curatedElectricModels = <VehicleModel>[
    VehicleModel(
      make: 'Citroën',
      model: 'ë-C3',
      variant: 'Base',
      year: 2024,
      wltpRangeKm: 320,
      batteryCapacityKwh: 44.2,
      batteryUsableKwh: 43.8,
      consumptionWhPerKm: 138,
      fiscalPower: 4,
    ),
  ];
}

class VehicleModel {
  const VehicleModel({
    required this.make,
    required this.model,
    this.variant = '',
    this.year,
    this.wltpRangeKm,
    this.batteryUsableKwh,
    this.batteryCapacityKwh,
    this.consumptionWhPerKm,
    this.fiscalPower,
    this.energyType = 'electric',
  });

  final String make;
  final String model;
  final String variant;
  final int? year;
  final int? wltpRangeKm;
  final double? batteryUsableKwh;
  final double? batteryCapacityKwh;
  final int? consumptionWhPerKm;
  final int? fiscalPower;
  final String energyType;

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
      batteryCapacityKwh: (item['battery_gross_kwh'] as num?)?.toDouble(),
      consumptionWhPerKm: range != null && range > 0 && usableKwh != null
          ? (usableKwh * 1000 / range).round()
          : null,
      energyType: 'electric',
      fiscalPower: null,
    );
  }

  String get displayName => variant.isEmpty ? model : '$model · $variant';
}
