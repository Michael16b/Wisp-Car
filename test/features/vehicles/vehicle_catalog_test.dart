import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/vehicles/data/vehicle_catalog.dart';

void main() {
  test(
    'maps an EV variant to WLTP, usable battery and estimated consumption',
    () {
      final vehicle = VehicleModel.fromEvDbJson({
        'brand': 'Renault',
        'model': 'Megane E-Tech',
        'variant_name': 'EV60 220 ch',
        'model_year': 2024,
        'battery_usable_kwh': 60.0,
        'range_wltp_km': 450,
      });
      expect(vehicle.make, 'Renault');
      expect(vehicle.model, 'Megane E-Tech');
      expect(vehicle.variant, 'EV60 220 ch');
      expect(vehicle.year, 2024);
      expect(vehicle.wltpRangeKm, 450);
      expect(vehicle.batteryUsableKwh, 60);
      expect(vehicle.consumptionWhPerKm, 133);
    },
  );

  test('normalizes accented model names such as ë-C3 for search', () {
    expect(VehicleCatalog.normalize('ë-C3'), VehicleCatalog.normalize('e-C3'));
  });

  test('uses the exact logo file and format from the catalogue index', () {
    final index = VehicleCatalog.parseLogoIndex({
      'Citroen': 'citroen-logo.svg',
      'Ford': 'ford-logo.png',
    });

    expect(
      VehicleCatalog.brandLogoUrl('Citroën', logoFiles: index),
      'https://cdn.jsdelivr.net/gh/vehiclespecs/brand-logos@main/citroen-logo.svg',
    );
    expect(
      VehicleCatalog.brandLogoUrl('Ford', logoFiles: index),
      'https://cdn.jsdelivr.net/gh/vehiclespecs/brand-logos@main/ford-logo.png',
    );
  });

  test(
    'finds the Citroën ë-C3 directly when the live catalogue omits it',
    () async {
      final models = await VehicleCatalog.search('ë-C3');
      final eC3 = models.where(
        (item) => item.make == 'Citroën' && item.model == 'ë-C3',
      );

      expect(eC3, isNotEmpty);
      expect(eC3.first.energyType, 'electric');
      expect(eC3.first.fiscalPower, 4);
      expect(eC3.first.batteryCapacityKwh, 44.2);
      expect(eC3.first.batteryUsableKwh, 43.8);
    },
  );
}
