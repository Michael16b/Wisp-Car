import 'dart:convert';
import 'dart:io';

/// Searches Wikimedia Commons for a shop logo without requiring an API key.
class LoyaltyLogoSearch {
  static Future<List<LoyaltyLogoResult>> search(String companyName) async {
    final query = companyName.trim();
    if (query.isEmpty) return const [];

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
        'action': 'query',
        'generator': 'search',
        'gsrsearch': '"$query" logo',
        'gsrnamespace': '6',
        'gsrlimit': '12',
        'prop': 'imageinfo',
        'iiprop': 'url|mime',
        'iiurlwidth': '256',
        'format': 'json',
      });
      final request = await client.getUrl(uri);
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'WispCar/1.0 (loyalty logo search)',
      );
      final response = await request.close();
      if (response.statusCode != HttpStatus.ok) return const [];

      final payload =
          jsonDecode(await response.transform(utf8.decoder).join())
              as Map<String, dynamic>;
      final pages =
          (payload['query'] as Map<String, dynamic>?)?['pages']
              as Map<String, dynamic>?;
      if (pages == null) return const [];

      final tokens = query
          .toLowerCase()
          .split(RegExp(r'[^a-z0-9]+'))
          .where((token) => token.length > 1)
          .toList();
      final byUrl = <String, LoyaltyLogoResult>{};
      for (final rawPage in pages.values) {
        final page = rawPage as Map<String, dynamic>;
        final title = '${page['title'] ?? ''}';
        final info = page['imageinfo'] as List?;
        if (info == null || info.isEmpty) continue;
        final image = info.first as Map<String, dynamic>;
        final imageUrl = image['thumburl'] ?? image['url'];
        final mime = '${image['mime'] ?? ''}';
        if (imageUrl is! String ||
            !imageUrl.startsWith('https://') ||
            !mime.startsWith('image/')) {
          continue;
        }

        final lowerTitle = title.toLowerCase();
        final matchedTokens = tokens.where(lowerTitle.contains).length;
        final logoWord = RegExp(
          r'logo|brand|wordmark|emblem',
        ).hasMatch(lowerTitle);
        final score = matchedTokens * 3 + (logoWord ? 2 : 0);
        byUrl[imageUrl] = LoyaltyLogoResult(
          title: title.replaceFirst(RegExp(r'^(File|Image):'), ''),
          imageUrl: imageUrl,
          score: score,
        );
      }

      final results = byUrl.values.toList()
        ..sort((a, b) {
          final byScore = b.score.compareTo(a.score);
          return byScore != 0 ? byScore : a.title.compareTo(b.title);
        });
      return results.take(8).toList();
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }
}

class LoyaltyLogoResult {
  const LoyaltyLogoResult({
    required this.title,
    required this.imageUrl,
    required this.score,
  });

  final String title;
  final String imageUrl;
  final int score;
}
