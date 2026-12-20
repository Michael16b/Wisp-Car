import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/features/energy/data/open_charge_map_service.dart';

void main() {
  test(
    'maps station address, all available connector powers and tariff text',
    () {
      final station = OpenChargeMapStation.fromJson({
        'ID': 42,
        'UsageCost': '€0.35 per kWh',
        'AddressInfo': {
          'Title': 'Le Plein Nantes',
          'AddressLine1': '1 rue du Port',
          'Town': 'Nantes',
          'Postcode': '44000',
          'Latitude': 47.2,
          'Longitude': -1.5,
        },
        'Connections': [
          {'PowerKW': 7.4},
          {'PowerKW': 22},
          {'PowerKW': 7.4},
        ],
      });

      expect(station.id, 42);
      expect(station.name, 'Le Plein Nantes');
      expect(station.address, '1 rue du Port, Nantes, 44000');
      expect(station.powerOptions, [7.4, 22]);
      expect(station.usageCost, '€0.35 per kWh');
    },
  );
}
