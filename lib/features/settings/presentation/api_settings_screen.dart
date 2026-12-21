import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';

class ApiSettingsScreen extends ConsumerStatefulWidget {
  const ApiSettingsScreen({super.key});

  @override
  ConsumerState<ApiSettingsScreen> createState() => _ApiSettingsScreenState();
}

class _ApiSettingsScreenState extends ConsumerState<ApiSettingsScreen> {
  final _chargeMapKey = TextEditingController();
  final _sketchfabClientId = TextEditingController();
  final _sketchfabRedirectUri = TextEditingController();
  bool _loading = true;
  bool _saving = false;
  bool _showChargeMapKey = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = SettingsRepository(ref.read(appDatabaseProvider));
    final values = await Future.wait([
      settings.getJson('open_charge_map_api'),
      settings.getJson('sketchfab_api_config'),
    ]);
    if (!mounted) return;
    try {
      final chargeMap = values[0] == null
          ? null
          : jsonDecode(values[0]!) as Map<String, dynamic>;
      final sketchfab = values[1] == null
          ? null
          : jsonDecode(values[1]!) as Map<String, dynamic>;
      _chargeMapKey.text = chargeMap?['key'] as String? ?? '';
      _sketchfabClientId.text = sketchfab?['clientId'] as String? ?? '';
      _sketchfabRedirectUri.text = sketchfab?['redirectUri'] as String? ?? '';
    } catch (_) {
      // Invalid settings leave the fields empty and editable.
    }
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final settings = SettingsRepository(ref.read(appDatabaseProvider));
    await settings.setJson(
      'open_charge_map_api',
      jsonEncode({'key': _chargeMapKey.text.trim()}),
    );
    await settings.setJson(
      'sketchfab_api_config',
      jsonEncode({
        'clientId': _sketchfabClientId.text.trim(),
        'redirectUri': _sketchfabRedirectUri.text.trim(),
      }),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Connexions enregistrées sur cet appareil')),
    );
  }

  @override
  void dispose() {
    _chargeMapKey.dispose();
    _sketchfabClientId.dispose();
    _sketchfabRedirectUri.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Services et API')),
    body: _loading
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              const Text(
                'Renseignez ici les accès aux services externes. Ils sont conservés localement sur cet appareil.',
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Open Charge Map',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Utilisé pour rechercher des bornes autour de vous. La création de clé est gratuite sur openchargemap.org.',
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const ValueKey('open-charge-map-api-key'),
                        controller: _chargeMapKey,
                        obscureText: !_showChargeMapKey,
                        autocorrect: false,
                        decoration: InputDecoration(
                          labelText: 'Clé API',
                          suffixIcon: IconButton(
                            tooltip: _showChargeMapKey
                                ? 'Masquer la clé'
                                : 'Afficher la clé',
                            onPressed: () => setState(
                              () => _showChargeMapKey = !_showChargeMapKey,
                            ),
                            icon: Icon(
                              _showChargeMapKey
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sketchfab',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Pour OAuth, créez une application dans votre compte Sketchfab et recopiez son identifiant et son URI de redirection.',
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const ValueKey('sketchfab-client-id'),
                        controller: _sketchfabClientId,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: 'Client ID',
                        ),
                      ),
                      TextField(
                        key: const ValueKey('sketchfab-redirect-uri'),
                        controller: _sketchfabRedirectUri,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: 'URI de redirection',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                key: const ValueKey('save-api-settings'),
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: const Text('Enregistrer les connexions'),
              ),
            ],
          ),
  );
}
