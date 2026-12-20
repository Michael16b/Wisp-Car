import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/database/loyalty_repositories.dart';

final loyaltyRepositoryProvider = Provider<LoyaltyRepository>((ref) {
  return LoyaltyRepository(ref.watch(appDatabaseProvider));
});

final loyaltyProgramsProvider = StreamProvider<List<LoyaltyProgram>>((ref) {
  return ref.watch(loyaltyRepositoryProvider).watchPrograms();
});

final loyaltyTransactionsProvider = StreamProvider<List<LoyaltyTransaction>>((
  ref,
) {
  return ref.watch(loyaltyRepositoryProvider).watchTransactions();
});

final vehicleExpensesProvider = StreamProvider<List<VehicleExpense>>((ref) {
  return ref.watch(loyaltyRepositoryProvider).watchExpenses();
});
