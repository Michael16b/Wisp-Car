import 'dart:convert';
import 'dart:io';

class OpenChargeMapStation {
  const OpenChargeMapStation({
    required this.id,
    required this.name,
    this.address,
    this.latitude,
    this.longitude,
    this.powerOptions = const [],
    this.usageCost,
  });

  final int id;
  final String name;
  final String? address;
  final double? latitude;
  final double? longitude;
  final List<double> powerOptions;
  double? get powerKw => powerOptions.isEmpty
      ? null
      : powerOptions.reduce((a, b) => a > b ? a : b);
  final String? usageCost;

  factory OpenChargeMapStation.fromJson(Map<String, dynamic> json) {
    final address = json['AddressInfo'] as Map<String, dynamic>? ?? const {};
    final connections = json['Connections'] as List? ?? const [];
    final powers = connections
        .whereType<Map<String, dynamic>>()
        .map((item) => (item['PowerKW'] as num?)?.toDouble() ?? 0)
        .where((power) => power > 0)
        .toList();
    final cost = json['UsageCost']?.toString().trim();
    return OpenChargeMapStation(
      id: (json['ID'] as num?)?.toInt() ?? 0,
      name: '${address['Title'] ?? 'Borne de recharge'}',
      address: [
        address['AddressLine1'],
        address['Town'],
        address['Postcode'],
      ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', '),
      latitude: (address['Latitude'] as num?)?.toDouble(),
      longitude: (address['Longitude'] as num?)?.toDouble(),
      powerOptions: powers.toSet().toList()..sort(),
      usageCost: cost == null || cost.isEmpty ? null : cost,
    );
  }
}

class OpenChargeMapService {
  const OpenChargeMapService();

  Future<List<OpenChargeMapStation>> search(String query, String apiKey) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final uri = Uri.https('api.openchargemap.io', '/v3/poi/', {
        'output': 'json',
        'countrycode': 'FR',
        'maxresults': '25',
        'query': query,
        'compact': 'true',
        'verbose': 'false',
      });
      final request = await client.getUrl(uri);
      request.headers.set('X-API-Key', apiKey);
      request.headers.set(HttpHeaders.userAgentHeader, 'WispCar/1.0');
      final response = await request.close();
      if (response.statusCode != 200) {
        throw HttpException('Open Charge Map HTTP ${response.statusCode}');
      }
      final rows =
          jsonDecode(await response.transform(utf8.decoder).join()) as List;
      return rows
          .whereType<Map<String, dynamic>>()
          .map(OpenChargeMapStation.fromJson)
          .where((station) => station.id > 0)
          .toList();
    } finally {
      client.close(force: true);
    }
  }
}
