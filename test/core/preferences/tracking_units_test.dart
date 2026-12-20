import 'package:flutter_test/flutter_test.dart';
import 'package:wisp_car/core/preferences/tracking_units.dart';

void main() {
  test('converts displayed miles, watt-hours and gallons to stored units', () {
    const units = TrackingUnits(distance: 'mi', energy: 'Wh', volume: 'gal');
    expect(units.toKm(10), closeTo(16.09344, 0.00001));
    expect(units.toKwh(25000), 25);
    expect(units.toLitres(10), closeTo(37.8541, 0.0001));
    expect(units.fromKm(16.09344), closeTo(10, 0.00001));
  });
}
