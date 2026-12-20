import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/energy_repositories.dart';

final stationRepositoryProvider = Provider(
  (ref) => StationRepository(ref.watch(appDatabaseProvider)),
);
final tariffRepositoryProvider = Provider(
  (ref) => TariffRepository(ref.watch(appDatabaseProvider)),
);
final operatorRepositoryProvider = Provider(
  (ref) => OperatorRepository(ref.watch(appDatabaseProvider)),
);
final chargingRepositoryProvider = Provider(
  (ref) => ChargingRepository(ref.watch(appDatabaseProvider)),
);
final fuelSessionRepositoryProvider = Provider(
  (ref) => FuelSessionRepository(ref.watch(appDatabaseProvider)),
);

final stationsProvider = StreamProvider<List<Station>>((ref) {
  return ref.watch(stationRepositoryProvider).watchAll();
});

final chargingSessionsProvider = StreamProvider<List<ChargingSession>>((ref) {
  return ref.watch(chargingRepositoryProvider).watchAll();
});

final fuelSessionsProvider = StreamProvider<List<FuelSession>>((ref) {
  return ref.watch(fuelSessionRepositoryProvider).watchAll();
});
