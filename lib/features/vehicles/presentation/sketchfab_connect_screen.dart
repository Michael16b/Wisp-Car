import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';

class SketchfabConnectScreen extends ConsumerStatefulWidget {
  const SketchfabConnectScreen({super.key});
  @override
  ConsumerState<SketchfabConnectScreen> createState() =>
      _SketchfabConnectScreenState();
}

class _SketchfabConnectScreenState
    extends ConsumerState<SketchfabConnectScreen> {
  WebViewController? _controller;
  String? _state;
  String _clientId = '';
  String _redirectUri = '';
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _configure();
  }

  Future<void> _configure() async {
    final saved = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('sketchfab_oauth');
    final apiConfig = await SettingsRepository(
      ref.read(appDatabaseProvider),
    ).getJson('sketchfab_api_config');
    if (!mounted) return;
    if (apiConfig != null) {
      try {
        final values = jsonDecode(apiConfig) as Map<String, dynamic>;
        _clientId = values['clientId'] as String? ?? '';
        _redirectUri = values['redirectUri'] as String? ?? '';
      } catch (_) {
        _clientId = '';
        _redirectUri = '';
      }
    }
    if (saved != null) {
      try {
        _connected =
            (jsonDecode(saved) as Map<String, dynamic>)['accessToken']
                is String;
      } catch (_) {}
    }
    final supported =
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    if (_clientId.isEmpty || _redirectUri.isEmpty || _connected || !supported) {
      setState(() {});
      return;
    }
    _state = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(onNavigationRequest: _interceptRedirect),
      );
    setState(() => _controller = controller);
    final authorize = Uri.https('sketchfab.com', '/oauth2/authorize/', {
      'response_type': 'token',
      'client_id': _clientId,
      'redirect_uri': _redirectUri,
      'state': _state!,
    });
    await controller.loadRequest(authorize);
  }

  Future<void> _openApiSettings() async {
    await context.push<void>('/settings/apis');
    if (mounted) await _configure();
  }

  NavigationDecision _interceptRedirect(NavigationRequest request) {
    if (_redirectUri.isNotEmpty && request.url.startsWith(_redirectUri)) {
      final uri = Uri.tryParse(request.url);
      if (uri != null) {
        final values = Uri.splitQueryString(uri.fragment);
        final token = values['access_token'];
        if (token != null && values['state'] == _state) _saveToken(token);
      }
      return NavigationDecision.prevent;
    }
    return NavigationDecision.navigate;
  }

  Future<void> _saveToken(String token) async {
    await SettingsRepository(ref.read(appDatabaseProvider)).setJson(
      'sketchfab_oauth',
      jsonEncode({
        'accessToken': token,
        'connectedAt': DateTime.now().toIso8601String(),
      }),
    );
    if (mounted) {
      setState(() {
        _connected = true;
        _controller = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Connexion Sketchfab')),
    body: _connected
        ? const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_rounded, size: 52),
                SizedBox(height: 12),
                Text('Compte Sketchfab connecté'),
              ],
            ),
          )
        : _clientId.isEmpty || _redirectUri.isEmpty
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.key_off_rounded, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    'Ajoutez le Client ID et l’URI de redirection Sketchfab dans Réglages · Services connectés.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _openApiSettings,
                    icon: const Icon(Icons.settings_outlined),
                    label: const Text('Configurer Sketchfab'),
                  ),
                ],
              ),
            ),
          )
        : ![
            TargetPlatform.android,
            TargetPlatform.iOS,
            TargetPlatform.macOS,
          ].contains(defaultTargetPlatform)
        ? const Center(
            child: Text(
              'La connexion Sketchfab intégrée est disponible sur Android, iOS et macOS.',
            ),
          )
        : _controller == null
        ? const Center(child: CircularProgressIndicator())
        : WebViewWidget(controller: _controller!),
  );
}
