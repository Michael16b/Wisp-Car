import 'dart:convert';
import 'dart:io';

/// Finds an openly licensed reference image for the selected vehicle model.
/// Images are fetched only when the user chooses the 2D presentation.
class VehicleImageSearch {
  static Future<String?> find(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return null;
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
        'action': 'query',
        'generator': 'search',
        'gsrsearch': 'filetype:bitmap "$trimmed" car',
        'gsrnamespace': '6',
        'gsrlimit': '8',
        'prop': 'imageinfo',
        'iiprop': 'url',
        'iiurlwidth': '900',
        'format': 'json',
      });
      final request = await client.getUrl(uri);
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 (vehicle image search)',
      );
      final response = await request.close();
      if (response.statusCode != 200) return null;
      final payload =
          jsonDecode(await response.transform(utf8.decoder).join())
              as Map<String, dynamic>;
      final pages =
          (payload['query'] as Map<String, dynamic>?)?['pages']
              as Map<String, dynamic>?;
      if (pages == null) return null;
      for (final page in pages.values) {
        final info = (page as Map<String, dynamic>)['imageinfo'] as List?;
        if (info == null || info.isEmpty) continue;
        final item = info.first as Map<String, dynamic>;
        final url = item['thumburl'] ?? item['url'];
        if (url is String &&
            (url.endsWith('.jpg') ||
                url.endsWith('.jpeg') ||
                url.endsWith('.png') ||
                url.endsWith('.webp'))) {
          return url;
        }
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }
}
