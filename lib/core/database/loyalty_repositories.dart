import 'package:drift/drift.dart';

import 'app_database.dart';

class LoyaltyRepository {
  LoyaltyRepository(this.database);

  final AppDatabase database;

  Stream<List<LoyaltyProgram>> watchPrograms() {
    final query = database.select(database.loyaltyPrograms)
      ..orderBy([(table) => OrderingTerm.desc(table.effectiveFrom)]);
    return query.watch();
  }

  Stream<List<LoyaltyTransaction>> watchTransactions() {
    final query = database.select(database.loyaltyTransactions)
      ..orderBy([(table) => OrderingTerm.desc(table.transactionDate)]);
    return query.watch();
  }

  Future<int> insertProgram(LoyaltyProgramsCompanion companion) {
    return database.into(database.loyaltyPrograms).insert(companion);
  }

  Future<int> insertTransaction(LoyaltyTransactionsCompanion companion) {
    return database.into(database.loyaltyTransactions).insert(companion);
  }

  Future<int> deleteTransactionsForSource(String sourceType, String sourceId) {
    return (database.delete(database.loyaltyTransactions)..where(
          (table) =>
              table.sourceType.equals(sourceType) &
              table.sourceId.equals(sourceId),
        ))
        .go();
  }

  Future<int> insertExpense(VehicleExpensesCompanion companion) {
    return database.into(database.vehicleExpenses).insert(companion);
  }

  Stream<List<VehicleExpense>> watchExpenses() {
    final query = database.select(database.vehicleExpenses)
      ..orderBy([(table) => OrderingTerm.desc(table.expenseDate)]);
    return query.watch();
  }
}
