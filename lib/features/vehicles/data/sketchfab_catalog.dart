import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/repositories.dart';

final sketchfabModelProvider = FutureProvider.family<SketchfabModel?, String>((
  ref,
  vehicle,
) async {
  final raw = await SettingsRepository(
    ref.watch(appDatabaseProvider),
  ).getJson('sketchfab_oauth');
  String? token;
  if (raw != null) {
    try {
      token =
          (jsonDecode(raw) as Map<String, dynamic>)['accessToken'] as String?;
    } catch (_) {}
  }
  return SketchfabCatalog.search(vehicle, accessToken: token);
});

class SketchfabModel {
  const SketchfabModel({
    required this.uid,
    required this.name,
    this.author,
    this.thumbnailUrl,
  });
  final String uid;
  final String name;
  final String? author;
  final String? thumbnailUrl;
  Uri get embedUri => Uri.https('sketchfab.com', '/models/$uid/embed', {
    'autostart': '1',
    'autospin': '0.25',
    'ui_infos': '0',
    'ui_controls': '1',
    'ui_watermark': '1',
    'dnt': '1',
  });
}

class SketchfabCatalog {
  static final Map<String, Future<SketchfabModel?>> _cache = {};

  static Future<SketchfabModel?> search(String vehicle, {String? accessToken}) {
    final key = vehicle.trim().toLowerCase();
    if (key.isEmpty) return Future.value(null);
    return _cache.putIfAbsent(key, () => _search(key, accessToken));
  }

  static Future<SketchfabModel?> _search(
    String vehicle,
    String? accessToken,
  ) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      if (accessToken != null) {
        final own = await _request(
          client,
          Uri.https('api.sketchfab.com', '/v3/me/models', {'count': '100'}),
          accessToken,
        );
        final personal = _bestMatch(own, vehicle);
        if (personal != null) return personal;
      }
      final query = '$vehicle car';
      final uri = Uri.https('api.sketchfab.com', '/v3/search', {
        'type': 'models',
        'q': query,
        'count': '12',
      });
      final payload = await _request(client, uri, null);
      return _bestMatch(payload, vehicle);
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  static Future<Map<String, dynamic>?> _request(
    HttpClient client,
    Uri uri,
    String? accessToken,
  ) async {
    final request = await client.getUrl(uri);
    request.headers.set(
      HttpHeaders.userAgentHeader,
      'WispCar/1.0 Sketchfab model search',
    );
    if (accessToken != null) {
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer $accessToken',
      );
    }
    final response = await request.close();
    if (response.statusCode != 200) return null;
    return jsonDecode(await response.transform(utf8.decoder).join())
        as Map<String, dynamic>;
  }

  static SketchfabModel? _bestMatch(
    Map<String, dynamic>? payload,
    String vehicle,
  ) {
    if (payload == null) return null;
    final results = payload['results'] as List? ?? const [];
    final meaningful = vehicle
        .toLowerCase()
        .split(RegExp(r'[^a-z0-9]+'))
        .where(
          (token) =>
              token.length > 2 &&
              !{'car', 'vehicle', 'electric'}.contains(token),
        )
        .toList();
    Map<String, dynamic>? best;
    var bestScore = 0;
    for (final raw in results) {
      final row = raw as Map<String, dynamic>;
      final name = '${row['name'] ?? ''}'.toLowerCase();
      final score = meaningful.where(name.contains).length;
      if (score > bestScore) {
        best = row;
        bestScore = score;
      }
    }
    if (best == null || bestScore == 0) return null;
    final thumbnails = best['thumbnails'] as Map<String, dynamic>?;
    final images = thumbnails?['images'] as List? ?? const [];
    final image = images.isEmpty ? null : images.last as Map<String, dynamic>;
    final user = best['user'] as Map<String, dynamic>?;
    return SketchfabModel(
      uid: '${best['uid']}',
      name: '${best['name']}',
      author: user == null
          ? null
          : '${user['displayName'] ?? user['username'] ?? ''}',
      thumbnailUrl: image?['url'] as String?,
    );
  }
}
