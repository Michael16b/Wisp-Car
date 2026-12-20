import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:wisp_car/app/app.dart';
import 'package:wisp_car/core/database/app_database.dart';
import 'package:wisp_car/core/database/database_providers.dart';
import 'package:wisp_car/core/database/energy_repositories.dart';
import 'package:wisp_car/core/database/repositories.dart';
import 'package:wisp_car/core/database/trip_repositories.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => initializeDateFormatting('fr_FR'));

  testWidgets('settings, vehicle, trip and charge journeys persist data', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const WispCarApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    // Theme controls persist and apply; experimental mode unlocks manual setup.
    await tester.tap(find.text('Réglages').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clair'));
    await tester.pumpAndSettle();
    expect(
      await SettingsRepository(database).getJson('theme_mode'),
      contains('light'),
    );
    await tester.scrollUntilVisible(
      find.text('Créer un véhicule manuellement'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Créer un véhicule manuellement'));
    await tester.pumpAndSettle();
    expect(
      await SettingsRepository(
        database,
      ).getJson('experimental_manual_vehicles'),
      contains('true'),
    );

    await tester.scrollUntilVisible(
      find.text('Configurer un véhicule'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Configurer un véhicule'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Marque'),
      'Renault',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Modèle'),
      'Megane E-Tech',
    );
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Continuer'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Créer le véhicule'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Créer le véhicule'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Créer le véhicule'));
    await tester.pumpAndSettle();
    expect((await VehicleRepository(database).watchAll().first), hasLength(1));

    await tester.tap(find.text('Trajets').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nouveau trajet'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Renault Megane E-Tech').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Distance aller (km)'),
      '42',
    );
    await tester.scrollUntilVisible(
      find.widgetWithText(TextFormField, 'Tarif manuel (€/km)'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Tarif manuel (€/km)'),
      '0.5',
    );
    await tester.scrollUntilVisible(
      find.text('Enregistrer le trajet'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Enregistrer le trajet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enregistrer le trajet'));
    await tester.pumpAndSettle();
    expect((await TripRepository(database).watchAll().first), hasLength(1));

    await tester.tap(find.text('Ajouter').first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Énergie (kWh)'),
      '24',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Montant payé (€)'),
      '8.40',
    );
    await tester.tap(find.text('Enregistrer').last);
    await tester.pumpAndSettle();
    expect((await ChargingRepository(database).watchAll().first), hasLength(1));
  });
}
