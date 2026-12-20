import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

/// Finds an openly licensed reference image for the selected vehicle model.
/// Images are fetched only when the user chooses the 2D presentation.
class VehicleImageSearch {
  static Future<String?> find(String query) async {
    final trimmed = query.split('·').first.trim();
    if (trimmed.isEmpty) return null;
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final ascii = trimmed
          .replaceAll('ë', 'e')
          .replaceAll('Ë', 'E')
          .replaceAll('é', 'e')
          .replaceAll('É', 'E')
          .replaceAll('è', 'e')
          .replaceAll('ê', 'e')
          .replaceAll('ï', 'i')
          .replaceAll('ö', 'o')
          .replaceAll('ü', 'u')
          .replaceAll('ç', 'c');
      final queries = <String>{
        'intitle:"$ascii" mime:png',
        '"$ascii" car transparent png',
        '$ascii automobile mime:png',
      };
      for (final search in queries) {
        final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
          'action': 'query',
          'generator': 'search',
          'gsrsearch': 'filetype:bitmap $search',
          'gsrnamespace': '6',
          'gsrlimit': '12',
          'prop': 'imageinfo',
          'iiprop': 'url|mime',
          'iiurlwidth': '900',
          'format': 'json',
        });
        final request = await client.getUrl(uri);
        request.headers.set(
          HttpHeaders.userAgentHeader,
          'WispCar/1.0 (vehicle image search)',
        );
        final response = await request.close();
        if (response.statusCode != 200) continue;
        final payload =
            jsonDecode(await response.transform(utf8.decoder).join())
                as Map<String, dynamic>;
        final pages =
            (payload['query'] as Map<String, dynamic>?)?['pages']
                as Map<String, dynamic>?;
        if (pages == null) continue;
        final candidates = <({int score, String url})>[];
        for (final raw in pages.values) {
          final page = raw as Map<String, dynamic>;
          final info = page['imageinfo'] as List?;
          if (info == null || info.isEmpty) continue;
          final item = info.first as Map<String, dynamic>;
          final url = item['thumburl'] ?? item['url'];
          final mime = '${item['mime'] ?? ''}';
          if (url is! String ||
              !url.startsWith('https://') ||
              mime != 'image/png') {
            continue;
          }
          final title = '${page['title'] ?? ''}'.toLowerCase();
          final tokens = ascii
              .toLowerCase()
              .split(RegExp(r'[^a-z0-9]+'))
              .where((token) => token.length > 1);
          final score = tokens.where(title.contains).length;
          candidates.add((score: score, url: url));
        }
        if (candidates.isNotEmpty) {
          candidates.sort((a, b) => b.score.compareTo(a.score));
          for (final candidate in candidates.take(5)) {
            if (await _hasTransparentBackground(client, candidate.url)) {
              return candidate.url;
            }
          }
        }
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  static Future<bool> _hasTransparentBackground(
    HttpClient client,
    String url,
  ) async {
    try {
      final request = await client.getUrl(Uri.parse(url));
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 (transparent vehicle image check)',
      );
      final response = await request.close();
      if (response.statusCode != 200 ||
          (response.contentLength > 8 * 1024 * 1024)) {
        return false;
      }
      final bytes = await response.fold<List<int>>(
        <int>[],
        (buffer, chunk) => buffer..addAll(chunk),
      );
      final codec = await ui.instantiateImageCodec(
        Uint8List.fromList(bytes),
        targetWidth: 32,
        targetHeight: 32,
      );
      final frame = await codec.getNextFrame();
      final pixels = await frame.image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );
      frame.image.dispose();
      codec.dispose();
      if (pixels == null) return false;
      var transparentPixels = 0;
      var visiblePixels = 0;
      for (var index = 3; index < pixels.lengthInBytes; index += 4) {
        final alpha = pixels.getUint8(index);
        if (alpha < 245) transparentPixels++;
        if (alpha > 10) visiblePixels++;
      }
      return transparentPixels > 8 && visiblePixels > 16;
    } catch (_) {
      return false;
    }
  }
}
