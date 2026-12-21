import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/features/settings/presentation/api_settings_screen.dart';

void main() {
  testWidgets('service API credentials are saved from settings', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const MaterialApp(home: ApiSettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('open-charge-map-api-key')),
      'ocm-test-key',
    );
    await tester.enterText(
      find.byKey(const ValueKey('sketchfab-client-id')),
      'sketchfab-client',
    );
    await tester.enterText(
      find.byKey(const ValueKey('sketchfab-redirect-uri')),
      'wisp-car://oauth/sketchfab',
    );
    final saveButton = find.byKey(const ValueKey('save-api-settings'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    final settings = SettingsRepository(database);
    final chargeMap =
        jsonDecode((await settings.getJson('open_charge_map_api'))!)
            as Map<String, dynamic>;
    final sketchfab =
        jsonDecode((await settings.getJson('sketchfab_api_config'))!)
            as Map<String, dynamic>;
    expect(chargeMap['key'], 'ocm-test-key');
    expect(sketchfab['clientId'], 'sketchfab-client');
    expect(sketchfab['redirectUri'], 'wisp-car://oauth/sketchfab');
  });
}
