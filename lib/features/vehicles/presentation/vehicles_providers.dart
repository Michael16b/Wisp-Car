import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/repositories.dart';
import '../data/vehicle_image_search.dart';

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  return VehicleRepository(ref.watch(appDatabaseProvider));
});

final activeVehiclesProvider = StreamProvider<List<Vehicle>>((ref) {
  return ref.watch(vehicleRepositoryProvider).watchAll();
});

final allVehiclesProvider = StreamProvider<List<Vehicle>>((ref) {
  return ref.watch(vehicleRepositoryProvider).watchAll(includeArchived: true);
});

final vehicleVisual3dProvider = StateProvider<bool>((ref) => true);

final vehicleImageProvider = FutureProvider.family<String?, String>((
  ref,
  query,
) {
  return VehicleImageSearch.find(query);
});
