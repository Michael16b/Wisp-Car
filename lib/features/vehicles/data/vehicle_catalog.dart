import 'dart:convert';
import 'dart:io';

/// Catalogue public vPIC. Les caractéristiques du catalogue sont indicatives:
/// la couverture est meilleure pour les véhicules du marché nord-américain.
class VehicleCatalog {
  static Future<List<VehicleModel>> search(String query) async {
    final term = query.trim();
    if (term.length < 2) return const [];
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https(
        'vpic.nhtsa.dot.gov',
        '/api/vehicles/GetModelsForMake/$term',
        {'format': 'json'},
      );
      final request = await client.getUrl(uri);
      final response = await request.close();
      if (response.statusCode != 200) return const [];
      final body = await response.transform(utf8.decoder).join();
      final rows =
          (jsonDecode(body) as Map<String, dynamic>)['Results'] as List? ??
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
  const VehicleModel({required this.make, required this.model});
  final String make;
  final String model;
}
