import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/preferences/tracking_units.dart';
import '../../energy/presentation/energy_providers.dart';
import '../../trips/presentation/trips_providers.dart';
import '../../vehicles/presentation/vehicles_providers.dart';
import '../../vehicles/domain/lease_cost_calculator.dart';
import '../../loyalty/presentation/loyalty_providers.dart';
import 'statistics_providers.dart';

class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});
  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen> {
  int _monthOffset = 0;
  String? _vehicleId;

  @override
  Widget build(BuildContext context) {
    final trips = ref.watch(tripsProvider);
    final charges = ref.watch(chargingSessionsProvider);
    final fuels = ref.watch(fuelSessionsProvider);
    final expenses = ref.watch(vehicleExpensesProvider);
    final vehicles = ref.watch(activeVehiclesProvider);
    final units =
        ref.watch(trackingUnitsProvider).valueOrNull ?? const TrackingUnits();
    final mileagePreferences =
        ref.watch(mileageSettingsProvider).valueOrNull ??
        const <String, dynamic>{};
    if ([
      trips,
      charges,
      fuels,
      expenses,
      vehicles,
    ].any((value) => value.isLoading && !value.hasValue)) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final allTrips = trips.valueOrNull ?? const <Trip>[];
    final allCharges = charges.valueOrNull ?? const <ChargingSession>[];
    final allFuels = fuels.valueOrNull ?? const <FuelSession>[];
    final allExpenses = expenses.valueOrNull ?? const <VehicleExpense>[];
    final cars = vehicles.valueOrNull ?? const <Vehicle>[];
    final now = DateTime.now();
    final month = DateTime(now.year, now.month + _monthOffset);
    final start = DateTime(month.year, month.month);
    final end = DateTime(month.year, month.month + 1);
    if (_vehicleId != null && !cars.any((car) => car.id == _vehicleId)) {
      _vehicleId = null;
    }
    final monthTrips = allTrips
        .where(
          (item) =>
              !item.tripDate.isBefore(start) &&
              item.tripDate.isBefore(end) &&
              (_vehicleId == null || item.vehicleId == _vehicleId),
        )
        .toList();
    final monthCharges = allCharges
        .where(
          (item) =>
              !item.sessionDate.isBefore(start) &&
              item.sessionDate.isBefore(end) &&
              (_vehicleId == null || item.vehicleId == _vehicleId),
        )
        .toList();
    final monthFuels = allFuels
        .where(
          (item) =>
              !item.sessionDate.isBefore(start) &&
              item.sessionDate.isBefore(end) &&
              (_vehicleId == null || item.vehicleId == _vehicleId),
        )
        .toList();
    final monthExpenses = allExpenses
        .where(
          (item) =>
              !item.expenseDate.isBefore(start) &&
              item.expenseDate.isBefore(end) &&
              (_vehicleId == null || item.vehicleId == _vehicleId),
        )
        .toList();
    final km = units.fromKm(
      monthTrips.fold<int>(0, (sum, item) => sum + item.distanceMeters) / 1000,
    );
    final earnedCents = monthTrips.fold<int>(
      0,
      (sum, item) => sum + item.reimbursedAmountCents,
    );
    final calculatedCents = monthTrips.fold<int>(
      0,
      (sum, item) => sum + item.mileageAmountCents,
    );
    final energyCents =
        monthCharges.fold<int>(
          0,
          (sum, item) =>
              sum + (item.amountPaidCents ?? item.estimatedAmountCents ?? 0),
        ) +
        monthFuels.fold<int>(0, (sum, item) => sum + item.totalPaidCents);
    final loyaltyCents = monthCharges.fold<int>(
      0,
      (sum, item) => sum + item.loyaltyValueCents,
    );
    final kwh = units.fromKwh(
      monthCharges.fold<int>(0, (sum, item) => sum + (item.energyWh ?? 0)) /
          1000,
    );
    const leaseCalculator = LeaseCostCalculator();
    final reportCars = cars
        .where((car) => _vehicleId == null || car.id == _vehicleId)
        .toList();
    final monthlyLeaseByVehicle = <String, int>{};
    for (final car in reportCars) {
      final rent = leaseCalculator.monthlyRentCents(
        hasLease: car.hasLease,
        rentCents: car.leaseMonthlyPaymentCents,
        vehicleCreatedAt: car.createdAt,
        month: month,
        contractEndDate: car.leaseContractEndDate,
      );
      if (rent > 0) monthlyLeaseByVehicle[car.id] = rent;
    }
    final actualLeaseByVehicle = <String, int>{};
    for (final expense in monthExpenses.where(
      (item) => item.expenseType == 'lease',
    )) {
      actualLeaseByVehicle.update(
        expense.vehicleId,
        (value) => value + expense.amountCents,
        ifAbsent: () => expense.amountCents,
      );
    }
    // Prefer a payment recorded for the month over the planned monthly amount.
    monthlyLeaseByVehicle.addAll(actualLeaseByVehicle);
    final actualPenaltyByVehicle = <String, int>{};
    for (final expense in monthExpenses.where(
      (item) => item.expenseType == 'mileage_penalty',
    )) {
      actualPenaltyByVehicle.update(
        expense.vehicleId,
        (value) => value + expense.amountCents,
        ifAbsent: () => expense.amountCents,
      );
    }
    final estimatedPenaltyByVehicle = <String, int>{};
    final nowMonth = DateTime(now.year, now.month);
    final isSelectedCurrentMonth =
        month.year == now.year && month.month == now.month;
    for (final car in reportCars.where((item) => item.hasLease)) {
      final endDate = car.leaseContractEndDate;
      final deadlineReached = endDate != null && !endDate.isAfter(now);
      final deadlineMonth =
          endDate != null && DateTime(endDate.year, endDate.month) == nowMonth;
      final mileageReached =
          car.leaseMileageLimitMeters != null &&
          car.currentMileageMeters > car.leaseMileageLimitMeters!;
      final triggerReached =
          deadlineReached && deadlineMonth ||
          mileageReached && isSelectedCurrentMonth;
      final estimate = leaseCalculator.estimatedMileagePenaltyCents(
        currentMileageMeters: car.currentMileageMeters,
        contractMileageLimitMeters: car.leaseMileageLimitMeters,
        penaltyCentsPerKm: car.leasePenaltyCentsPerKm,
        triggerReached: triggerReached,
      );
      final actual = actualPenaltyByVehicle[car.id] ?? 0;
      if (estimate > actual) {
        estimatedPenaltyByVehicle[car.id] = estimate - actual;
      }
    }
    final monthlyLeaseCents = monthlyLeaseByVehicle.values.fold<int>(
      0,
      (sum, amount) => sum + amount,
    );
    final monthlyPenaltyCents = actualPenaltyByVehicle.values.fold<int>(
      0,
      (sum, amount) => sum + amount,
    );
    final estimatedPenaltyCents = estimatedPenaltyByVehicle.values.fold<int>(
      0,
      (sum, amount) => sum + amount,
    );
    final otherVehicleCostsCents = monthExpenses
        .where(
          (item) =>
              item.expenseType != 'lease' &&
              item.expenseType != 'mileage_penalty',
        )
        .fold<int>(0, (sum, item) => sum + item.amountCents);
    final deductLeaseFromNet =
        mileagePreferences['deductLeaseFromNet'] as bool? ?? true;
    final leaseDeductionPercent =
        ((mileagePreferences['leaseDeductionPercent'] as num?)?.toInt() ?? 100)
            .clamp(0, 100);
    final deductibleLeaseCents = reportCars
        .where((car) => car.professionalUse)
        .fold<int>(0, (sum, car) {
          return sum +
              leaseCalculator.deductibleRentCents(
                rentCents: monthlyLeaseByVehicle[car.id] ?? 0,
                professionalUse: car.professionalUse,
                deductFromIkNet: deductLeaseFromNet,
                deductionPercent: leaseDeductionPercent,
              );
        });
    final contractCostsCents =
        deductibleLeaseCents +
        monthlyPenaltyCents +
        estimatedPenaltyCents +
        otherVehicleCostsCents;
    final netMileageCents = calculatedCents - contractCostsCents;
    final entries = <_MonthlyEntry>[
      ...monthTrips.map(
        (trip) => _MonthlyEntry(
          date: trip.tripDate,
          title: _routeName(trip),
          subtitle:
              '${units.fromKm(trip.distanceMeters / 1000).toStringAsFixed(1)} ${units.distance} · ${trip.tripType == 'professional' ? 'Professionnel' : 'Personnel'}',
          icon: Icons.route_rounded,
          accent: const Color(0xFF61D8C3),
          paidCents: 0,
          earnedCents: trip.reimbursedAmountCents,
          details:
              'Indemnité calculée : ${(trip.mileageAmountCents / 100).toStringAsFixed(2)} €\nRemboursé : ${(trip.reimbursedAmountCents / 100).toStringAsFixed(2)} €',
        ),
      ),
      ...monthCharges.map(
        (charge) => _MonthlyEntry(
          date: charge.sessionDate,
          title: 'Recharge',
          subtitle:
              '${units.fromKwh((charge.energyWh ?? 0) / 1000).toStringAsFixed(1)} ${units.energy}',
          icon: Icons.bolt_rounded,
          accent: const Color(0xFF66C9EC),
          paidCents: charge.amountPaidCents ?? charge.estimatedAmountCents ?? 0,
          earnedCents: charge.loyaltyValueCents,
          details:
              'Payé : ${((charge.amountPaidCents ?? charge.estimatedAmountCents ?? 0) / 100).toStringAsFixed(2)} €\nCagnotte : ${(charge.loyaltyValueCents / 100).toStringAsFixed(2)} €',
        ),
      ),
      ...monthFuels.map(
        (fuel) => _MonthlyEntry(
          date: fuel.sessionDate,
          title: 'Plein de carburant',
          subtitle:
              '${units.fromLitres(fuel.quantityMl / 1000).toStringAsFixed(1)} ${units.volume}',
          icon: Icons.local_gas_station_rounded,
          accent: const Color(0xFFFFC56E),
          paidCents: fuel.totalPaidCents,
          earnedCents: 0,
          details: 'Payé : ${(fuel.totalPaidCents / 100).toStringAsFixed(2)} €',
        ),
      ),
    ];
    for (final car in reportCars) {
      final rent = monthlyLeaseByVehicle[car.id] ?? 0;
      if (rent > 0 && !actualLeaseByVehicle.containsKey(car.id)) {
        entries.add(
          _MonthlyEntry(
            date: start,
            title: 'Loyer LOA / LLD · ${car.name}',
            subtitle: 'Mensualité prévue',
            icon: Icons.receipt_long_outlined,
            accent: const Color(0xFFFFC56E),
            paidCents: rent,
            earnedCents: 0,
            details:
                'Loyer mensuel configuré : ${(rent / 100).toStringAsFixed(2)} €',
          ),
        );
      }
      final actualPenalty = actualPenaltyByVehicle[car.id] ?? 0;
      final estimatedPenalty = estimatedPenaltyByVehicle[car.id] ?? 0;
      if (actualPenalty > 0) {
        entries.add(
          _MonthlyEntry(
            date: start,
            title: 'Pénalité kilométrique · ${car.name}',
            subtitle: 'Montant enregistré',
            icon: Icons.speed_rounded,
            accent: const Color(0xFFF87171),
            paidCents: actualPenalty,
            earnedCents: 0,
            details:
                'Pénalité payée ou saisie : ${(actualPenalty / 100).toStringAsFixed(2)} €',
          ),
        );
      }
      if (estimatedPenalty > 0) {
        entries.add(
          _MonthlyEntry(
            date: start,
            title: 'Dépassement kilométrique estimé · ${car.name}',
            subtitle: 'Estimation selon le contrat et le kilométrage actuel',
            icon: Icons.warning_amber_rounded,
            accent: const Color(0xFFF87171),
            paidCents: estimatedPenalty,
            earnedCents: 0,
            details:
                'Estimation indicative restante : ${(estimatedPenalty / 100).toStringAsFixed(2)} €. Elle sera remplacée par le montant réellement facturé si vous l’enregistrez.',
          ),
        );
      }
    }
    for (final expense in monthExpenses.where(
      (item) => item.expenseType == 'other',
    )) {
      final car = reportCars
          .where((item) => item.id == expense.vehicleId)
          .firstOrNull;
      entries.add(
        _MonthlyEntry(
          date: expense.expenseDate,
          title: expense.description?.isNotEmpty == true
              ? expense.description!
              : 'Autre coût véhicule',
          subtitle: car?.name ?? 'Dépense véhicule',
          icon: Icons.receipt_outlined,
          accent: const Color(0xFFBBA6FF),
          paidCents: expense.amountCents,
          earnedCents: 0,
          details:
              'Dépense enregistrée : ${(expense.amountCents / 100).toStringAsFixed(2)} €',
        ),
      );
    }
    for (final expense in monthExpenses.where(
      (item) => item.expenseType == 'lease',
    )) {
      final car = reportCars
          .where((item) => item.id == expense.vehicleId)
          .firstOrNull;
      entries.add(
        _MonthlyEntry(
          date: expense.expenseDate,
          title: 'Loyer LOA / LLD',
          subtitle: car?.name ?? 'Dépense véhicule',
          icon: Icons.receipt_long_outlined,
          accent: const Color(0xFFFFC56E),
          paidCents: expense.amountCents,
          earnedCents: 0,
          details:
              '${expense.description?.isNotEmpty == true ? '${expense.description}\n' : ''}Loyer enregistré : ${(expense.amountCents / 100).toStringAsFixed(2)} €',
        ),
      );
    }
    entries.sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(title: const Text('Votre activité')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF173344), Color(0xFF112A2C)],
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'BILAN MENSUEL',
                  style: TextStyle(
                    color: Color(0xFF71DFC5),
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _monthOffset--),
                      icon: const Icon(Icons.chevron_left_rounded),
                      tooltip: 'Mois précédent',
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          DateFormat('MMMM yyyy', 'fr_FR').format(month),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _monthOffset >= 0
                          ? null
                          : () => setState(() => _monthOffset++),
                      icon: const Icon(Icons.chevron_right_rounded),
                      tooltip: 'Mois suivant',
                    ),
                  ],
                ),
                if (cars.length > 1) ...[
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String?>(
                    initialValue: _vehicleId,
                    decoration: const InputDecoration(
                      labelText: 'Véhicule',
                      prefixIcon: Icon(Icons.directions_car_outlined),
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('Tous les véhicules'),
                      ),
                      ...cars.map(
                        (car) => DropdownMenuItem<String?>(
                          value: car.id,
                          child: Text(car.name),
                        ),
                      ),
                    ],
                    onChanged: (value) => setState(() => _vehicleId = value),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  '${monthTrips.length} trajet${monthTrips.length == 1 ? '' : 's'} · ${monthCharges.length + monthFuels.length} opération${monthCharges.length + monthFuels.length == 1 ? '' : 's'} énergie',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 680 ? 4 : 2;
              final cards = [
                _MetricCard(
                  label: 'KILOMÈTRES',
                  value: '${km.toStringAsFixed(0)} ${units.distance}',
                  icon: Icons.route_rounded,
                  color: const Color(0xFF65D7EA),
                ),
                _MetricCard(
                  label: 'IK BRUTES',
                  value: '${(calculatedCents / 100).toStringAsFixed(2)} €',
                  icon: Icons.calculate_outlined,
                  color: const Color(0xFF7BE1BC),
                ),
                _MetricCard(
                  label: 'REMBOURSÉ',
                  value: '${(earnedCents / 100).toStringAsFixed(2)} €',
                  icon: Icons.account_balance_wallet_outlined,
                  color: const Color(0xFFFFC56E),
                ),
                _MetricCard(
                  label: 'ÉNERGIE',
                  value: '${(energyCents / 100).toStringAsFixed(2)} €',
                  icon: Icons.bolt_rounded,
                  color: const Color(0xFFBBA6FF),
                ),
                _MetricCard(
                  label: 'IK NETTES',
                  value: '${(netMileageCents / 100).toStringAsFixed(2)} €',
                  icon: Icons.account_balance_wallet_outlined,
                  color: netMileageCents < 0
                      ? const Color(0xFFF87171)
                      : const Color(0xFF61D8C3),
                ),
              ];
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: columns,
                childAspectRatio: columns == 2 ? 1.8 : 1.45,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: cards,
              );
            },
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0x1AFFC56E),
                    child: Icon(
                      Icons.receipt_long_outlined,
                      color: Color(0xFFFFC56E),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Coûts véhicule déduits des IK',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Loyers ${(monthlyLeaseCents / 100).toStringAsFixed(2)} € · Pénalités ${(monthlyPenaltyCents / 100).toStringAsFixed(2)} € payées + ${(estimatedPenaltyCents / 100).toStringAsFixed(2)} € estimées${otherVehicleCostsCents > 0 ? ' · Autres ${(otherVehicleCostsCents / 100).toStringAsFixed(2)} €' : ''}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'IK nettes : indemnités calculées moins les coûts de ce mois.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.bolt_rounded, color: Color(0xFF66C9EC)),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Énergie & fidélité',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '${kwh.toStringAsFixed(1)} ${units.energy} chargés · ${(loyaltyCents / 100).toStringAsFixed(2)} € de cagnotte',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Détail du mois',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text(
                '${entries.length} éléments',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (entries.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(22),
                child: Text(
                  'Aucune activité ce mois-ci. Ajoutez un trajet ou une recharge pour commencer le suivi.',
                ),
              ),
            )
          else
            ...entries.map(
              (entry) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: entry.accent.withValues(alpha: .13),
                    child: Icon(entry.icon, color: entry.accent),
                  ),
                  title: Text(entry.title),
                  subtitle: Text(
                    '${DateFormat('EEE d MMM', 'fr_FR').format(entry.date)} · ${entry.subtitle}',
                  ),
                  trailing: IconButton(
                    onPressed: () => _showEntryDetails(context, entry),
                    icon: const Icon(Icons.chevron_right_rounded),
                    tooltip: 'Voir le détail',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _routeName(Trip trip) {
    final names = [
      trip.departure,
      trip.destination,
    ].whereType<String>().where((name) => name.isNotEmpty).toList();
    return names.isEmpty ? 'Déplacement' : names.join(' → ');
  }

  void _showEntryDetails(BuildContext context, _MonthlyEntry entry) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(DateFormat('d MMMM yyyy', 'fr_FR').format(entry.date)),
              const SizedBox(height: 12),
              Text(entry.details),
              if (entry.paidCents > 0) ...[
                const SizedBox(height: 8),
                Text(
                  'Dépense : ${(entry.paidCents / 100).toStringAsFixed(2)} €',
                ),
              ],
              if (entry.earnedCents > 0) ...[
                const SizedBox(height: 4),
                Text(
                  'Remboursé / cagnotte : ${(entry.earnedCents / 100).toStringAsFixed(2)} €',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
  final String label, value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: Theme.of(context).dividerColor.withValues(alpha: .22),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, size: 20, color: color),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: .7,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              child: Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: 19),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _MonthlyEntry {
  const _MonthlyEntry({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.paidCents,
    required this.earnedCents,
    required this.details,
  });
  final DateTime date;
  final String title, subtitle, details;
  final IconData icon;
  final Color accent;
  final int paidCents, earnedCents;
}
