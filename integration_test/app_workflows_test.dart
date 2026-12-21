import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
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
import 'package:wisp_car/core/database/loyalty_repositories.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => initializeDateFormatting('fr_FR'));

  testWidgets('settings, vehicle, trip and charge journeys persist data', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await VehicleRepository(database).insert(
      VehiclesCompanion.insert(
        id: 'existing-car',
        name: 'Voiture existante',
        brand: const Value('Peugeot'),
        model: const Value('e-208'),
        energyType: 'electric',
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const WispCarApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    // Theme controls persist and apply; experimental mode unlocks manual setup.
    await tester.tap(find.text('Réglages').last);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Clair'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      await SettingsRepository(database).getJson('theme_mode'),
      contains('light'),
    );
    await _scrollTileIntoTapArea(tester, 'Barème kilométrique');
    await tester.tap(find.text('Barème kilométrique'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await tester.tap(find.text('Usage professionnel'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Entreprise'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.enterText(
      find.widgetWithText(
        TextFormField,
        'Taux convenu avec l’entreprise (€/km)',
      ),
      '0.55',
    );
    await tester.enterText(
      find.widgetWithText(
        TextFormField,
        'Cumul professionnel déjà parcouru cette année (km)',
      ),
      '12000',
    );
    await tester.scrollUntilVisible(
      find.text('Enregistrer le barème'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Enregistrer le barème'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Enregistrer le barème'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      await SettingsRepository(database).getJson('mileage_preferences'),
      contains('12000'),
    );
    await tester.pageBack();
    await tester.pump(const Duration(milliseconds: 450));

    await _scrollTileIntoTapArea(tester, 'Cartes de fidélité');
    await tester.tap(find.text('Cartes de fidélité'));
    await tester.pump(const Duration(milliseconds: 450));
    await _scrollTileIntoTapArea(tester, 'TotalEnergies');
    await tester.tap(find.text('TotalEnergies').last);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Créer la carte'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      (await LoyaltyRepository(database).watchPrograms().first),
      hasLength(1),
    );
    await tester.pageBack();
    await tester.pump(const Duration(milliseconds: 450));

    await _scrollTileIntoTapArea(tester, 'Créer un véhicule manuellement');
    await tester.tap(find.text('Créer un véhicule manuellement'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      await SettingsRepository(
        database,
      ).getJson('experimental_manual_vehicles'),
      contains('true'),
    );

    await _scrollTileIntoTapArea(tester, 'Configurer un véhicule');
    await tester.tap(find.text('Configurer un véhicule'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Marque'),
      'Renault',
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 250));
    await _scrollTileIntoTapArea(tester, 'Modèle');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Modèle'),
      'Megane E-Tech',
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Continuer'));
    await tester.pump(const Duration(milliseconds: 450));
    await _scrollTileIntoTapArea(tester, 'LOA, loyer et kilométrage');
    await tester.tap(find.text('LOA, loyer et kilométrage'));
    await tester.pump(const Duration(milliseconds: 250));
    await _scrollTileIntoTapArea(tester, 'Véhicule en LOA / LLD');
    await tester.tap(find.byType(Switch).last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Kilométrage actuel (km)'),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Kilométrage actuel (km)'),
      '60250',
    );
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Loyer mensuel (€)'),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Loyer mensuel (€)'),
      '459',
    );
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Kilométrage prévu au contrat'),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Kilométrage prévu au contrat'),
      '60000',
    );
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Pénalité par km dépassé (€ / km)'),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Pénalité par km dépassé (€ / km)'),
      '1.20',
    );
    await tester.scrollUntilVisible(
      find.text('Continuer'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Continuer'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Continuer'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.scrollUntilVisible(
      find.text('Créer le véhicule'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Créer le véhicule'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Créer le véhicule'));
    await tester.pump(const Duration(milliseconds: 450));
    expect((await VehicleRepository(database).watchAll().first), hasLength(2));
    final leasedVehicle = (await VehicleRepository(database).watchAll().first)
        .singleWhere((vehicle) => vehicle.name == 'Renault Megane E-Tech');
    expect(leasedVehicle.hasLease, isTrue);
    expect(leasedVehicle.leaseMonthlyPaymentCents, 45900);
    expect(leasedVehicle.leaseMileageLimitMeters, 60000000);
    expect(leasedVehicle.leasePenaltyCentsPerKm, 1200);
    expect(leasedVehicle.professionalUse, isTrue);

    await tester.tap(find.text('Trajets').last);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Nouveau trajet'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Renault Megane E-Tech').last);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Distance aller (km)'),
      '42',
    );
    final tripFormList = find.byType(ListView).last;
    final tripFormScrollable = find
        .descendant(of: tripFormList, matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(
      find.text('Enregistrer le trajet'),
      240,
      scrollable: tripFormScrollable,
    );
    await tester.tap(find.text('Enregistrer le trajet'));
    await tester.pump(const Duration(milliseconds: 450));
    final savedTrips = await TripRepository(database).watchAll().first;
    expect(savedTrips, hasLength(1));
    expect(savedTrips.single.mileageAmountCents, 2310);

    // A saved trip can be edited from the activity list, and its mileage
    // allowance is recalculated from the updated distance.
    final activityList = find.byType(ListView).last;
    final activityScrollable = find
        .descendant(of: activityList, matching: find.byType(Scrollable))
        .first;
    final activityPosition = tester
        .state<ScrollableState>(activityScrollable)
        .position;
    activityPosition.jumpTo(activityPosition.maxScrollExtent);
    await tester.pump();
    await tester.tap(find.byType(PopupMenuButton<String>).last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Modifier').last);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('Modifier le trajet'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Distance aller (km)'),
      '60',
    );
    final editTripList = find.byType(ListView).last;
    final editTripScrollable = find
        .descendant(of: editTripList, matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(
      find.text('Mettre à jour'),
      240,
      scrollable: editTripScrollable,
    );
    await tester.ensureVisible(find.text('Mettre à jour'));
    await tester.tap(find.text('Mettre à jour'));
    await tester.pump(const Duration(milliseconds: 450));
    final editedTrip = (await TripRepository(database).watchAll().first).single;
    expect(editedTrip.distanceMeters, 60000);
    expect(editedTrip.mileageAmountCents, 3300);

    await tester.tap(find.text('Ajouter').first);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.text('Choisir une borne'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Ajouter une borne'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.enterText(
      find.widgetWithText(TextField, 'Nom / réseau de la borne'),
      'Charge test',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Prix de base (€ / kWh)'),
      '0.35',
    );
    final loyaltyProgramPicker = find
        .byType(DropdownButtonFormField<String?>)
        .last;
    await tester.ensureVisible(loyaltyProgramPicker);
    await tester.tap(loyaltyProgramPicker);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('TotalEnergies').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.enterText(
      find.widgetWithText(TextField, 'Cagnotte (€ / kWh)'),
      '0.23',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Plafond éligible par jour (kWh)'),
      '80',
    );
    await tester.ensureVisible(find.text('Enregistrer la borne'));
    await tester.tap(find.text('Enregistrer la borne'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Énergie (kWh)'),
      '24',
    );
    await tester.ensureVisible(find.text('Enregistrer').last);
    await tester.tap(find.text('Enregistrer').last);
    await tester.pump(const Duration(milliseconds: 450));
    final charges = await ChargingRepository(database).watchAll().first;
    expect(charges, hasLength(1));
    expect(charges.single.stationId, isNotNull);
    expect(charges.single.amountPaidCents, 840);
    expect(charges.single.loyaltyValueCents, 552);
    expect(
      await LoyaltyRepository(database).watchTransactions().first,
      hasLength(1),
    );
    await tester.tap(find.byTooltip('Actions sur cette opération').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(await ChargingRepository(database).watchAll().first, isEmpty);
    expect(
      await LoyaltyRepository(database).watchTransactions().first,
      isEmpty,
    );

    // Monthly statistics reflect saved activity. Tracking units are persisted
    // and used by later reports and entry forms.
    await tester.tap(find.text('Statistiques').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Votre activité'), findsOneWidget);
    expect(find.text('60 km'), findsOneWidget);
    expect(find.text('-798.00 €'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Coûts véhicule déduits des IK'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Loyers 459.00 €'), findsOneWidget);

    // Trip deletion is available from the same recent-activity list and
    // removes the record from storage after confirmation.
    await tester.tap(find.text('Trajets').last);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.ensureVisible(find.text('Déplacement'));
    await tester.tap(find.byType(PopupMenuButton<String>).last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(await TripRepository(database).watchAll().first, isEmpty);

    await tester.tap(find.text('Réglages').last);
    await tester.pump(const Duration(milliseconds: 450));
    await _scrollTileIntoTapArea(tester, 'Devise et unités');
    await tester.tap(find.text('Devise et unités'));
    await tester.pump(const Duration(milliseconds: 450));
    final distanceUnits = find.byType(DropdownButtonFormField<String>).first;
    await tester.tap(distanceUnits);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Miles (mi)').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Enregistrer les unités'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      await SettingsRepository(database).getJson('tracking_units'),
      contains('mi'),
    );
    await tester.pageBack();
    await tester.pump(const Duration(milliseconds: 450));

    // Garage design and compact layouts both render, and archive/restore/delete
    // actions update the actual vehicle records.
    await tester.tap(find.text('Réglages').last);
    await tester.pump(const Duration(milliseconds: 250));
    final settingsScrollable = find.byType(Scrollable).first;
    tester.state<ScrollableState>(settingsScrollable).position.jumpTo(0);
    await tester.pump();
    await _scrollTileIntoTapArea(tester, 'Mes véhicules');
    await tester.tap(find.text('Mes véhicules'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Design'), findsOneWidget);
    await tester.tap(find.text('Compact'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Renault Megane E-Tech'), findsAtLeastNWidgets(1));
    await tester.tap(find.byTooltip('Actions véhicule').last);
    await tester.pump(const Duration(milliseconds: 200));
    final vehicleActionsScroll = find
        .descendant(
          of: find.byType(SingleChildScrollView).last,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Archiver le véhicule'),
      120,
      scrollable: vehicleActionsScroll,
    );
    await tester.tap(find.text('Archiver le véhicule'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(
      (await VehicleRepository(database).watchAll(includeArchived: true).first)
          .where((vehicle) => vehicle.archived),
      hasLength(1),
    );
    await tester.tap(find.byTooltip('Actions véhicule').last);
    await tester.pump(const Duration(milliseconds: 200));
    final vehicleActionsRestoreScroll = find
        .descendant(
          of: find.byType(SingleChildScrollView).last,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Restaurer du garage'),
      120,
      scrollable: vehicleActionsRestoreScroll,
    );
    await tester.tap(find.text('Restaurer du garage'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(
      (await VehicleRepository(database).watchAll(includeArchived: true).first)
          .where((vehicle) => vehicle.archived),
      isEmpty,
    );

    // Editing a vehicle persists its new display name; deletion is confirmed
    // and removes that vehicle from the garage.
    await tester.tap(find.text('Renault Megane E-Tech').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Modifier le véhicule'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom du véhicule'),
      'Renault Megane de test',
    );
    await tester.tap(find.text('Enregistrer').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(
      (await VehicleRepository(database).watchAll().first).any(
        (vehicle) => vehicle.name == 'Renault Megane de test',
      ),
      isTrue,
    );
    await tester.tap(find.byTooltip('Actions véhicule').first);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Supprimer').last);
    await tester.pump(const Duration(milliseconds: 450));
    expect(await VehicleRepository(database).watchAll().first, hasLength(1));
  });
}

Future<void> _scrollTileIntoTapArea(WidgetTester tester, String title) async {
  final tile = find.text(title);
  final tileScrollables = find.ancestor(
    of: tile,
    matching: find.byType(Scrollable),
  );
  final activeScaffold = find
      .ancestor(of: find.byType(AppBar).last, matching: find.byType(Scaffold))
      .first;
  final scrollable = tileScrollables.evaluate().isNotEmpty
      ? tileScrollables.first
      : find
            .descendant(of: activeScaffold, matching: find.byType(Scrollable))
            .first;
  await tester.scrollUntilVisible(tile, 240, scrollable: scrollable);
  await tester.pump();
}
