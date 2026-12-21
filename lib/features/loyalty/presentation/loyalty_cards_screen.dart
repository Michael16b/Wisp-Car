import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../data/loyalty_logo_search.dart';
import 'loyalty_providers.dart';

class LoyaltyCardsScreen extends ConsumerWidget {
  const LoyaltyCardsScreen({super.key});

  static const _stores = [
    ('TotalEnergies', Color(0xFFE84246), Icons.local_gas_station_rounded),
    ('Carrefour', Color(0xFF1971D4), Icons.shopping_cart_rounded),
    ('E.Leclerc', Color(0xFF168A48), Icons.storefront_rounded),
    ('Auchan', Color(0xFFC81D5B), Icons.shopping_basket_rounded),
    ('Intermarché', Color(0xFFE34A36), Icons.local_mall_rounded),
    ('Shell', Color(0xFFF3B324), Icons.local_gas_station_rounded),
    ('Super U', Color(0xFFE24A55), Icons.store_rounded),
    ('Autre magasin', Color(0xFF7259C8), Icons.add_business_rounded),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programs = ref.watch(loyaltyProgramsProvider);
    final transactions = ref.watch(loyaltyTransactionsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Mes cartes fidélité')),
      body: programs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text('Chargement impossible : $error')),
        data: (items) {
          final history =
              transactions.valueOrNull ?? const <LoyaltyTransaction>[];
          final spent = history.fold<int>(
            0,
            (sum, entry) => sum + entry.valueCents,
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF25334B), Color(0xFF382A60)],
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(26)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'VOTRE FIDÉLITÉ',
                      style: TextStyle(
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFC6B7FF),
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${items.length} carte${items.length == 1 ? '' : 's'} enregistrée${items.length == 1 ? '' : 's'}',
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(spent / 100).toStringAsFixed(2)} € de valeur associée aux transactions',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Vos cartes',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _createCard(context, ref),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Ajouter'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (items.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      children: [
                        const Icon(Icons.card_membership_rounded, size: 38),
                        const SizedBox(height: 10),
                        const Text('Ajoutez vos cartes de magasins'),
                        const SizedBox(height: 5),
                        const Text(
                          'Choisissez une enseigne ou créez une carte personnalisée.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: () => _createCard(context, ref),
                          icon: const Icon(Icons.add),
                          label: const Text('Créer ma première carte'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...items.map(
                  (program) => _LoyaltyCard(
                    program: program,
                    transactions: history
                        .where((entry) => entry.programId == program.id)
                        .toList(),
                    store: _storeFor(program.name),
                    onAdd: () => _addTransaction(context, ref, program),
                    onEdit: () => _createCard(
                      context,
                      ref,
                      preset: program.name,
                      existing: program,
                    ),
                    onDelete: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Supprimer cette carte ?'),
                          content: const Text(
                            'Les mouvements associés seront également supprimés.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Annuler'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Supprimer'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await ref
                            .read(loyaltyRepositoryProvider)
                            .deleteProgram(program.id);
                      }
                    },
                  ),
                ),
              const SizedBox(height: 22),
              Text(
                'Enseignes disponibles',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Touchez un magasin pour créer sa carte. Vous pouvez aussi saisir une enseigne absente.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 680 ? 4 : 2;
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: columns,
                    childAspectRatio: 1.34,
                    mainAxisSpacing: 9,
                    crossAxisSpacing: 9,
                    children: _stores
                        .map(
                          (store) => InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () =>
                                _createCard(context, ref, preset: store.$1),
                            child: Container(
                              padding: const EdgeInsets.all(13),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: store.$2.withValues(alpha: .25),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: store.$2.withValues(
                                      alpha: .12,
                                    ),
                                    foregroundColor: store.$2,
                                    child: Icon(store.$3),
                                  ),
                                  Text(
                                    store.$1,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.add_circle_outline_rounded,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  static (String, Color, IconData) _storeFor(String name) =>
      _stores
          .where((item) => item.$1.toLowerCase() == name.toLowerCase())
          .firstOrNull ??
      (name, const Color(0xFF7259C8), Icons.card_membership_rounded);

  static Future<void> _createCard(
    BuildContext context,
    WidgetRef ref, {
    String? preset,
    LoyaltyProgram? existing,
  }) async {
    final store = _storeFor(preset ?? 'Autre magasin');
    final name = TextEditingController(
      text: existing?.name ?? (preset == 'Autre magasin' ? '' : preset),
    );
    final conversion = TextEditingController(text: '100');
    final logoUrl = TextEditingController();
    var logoResults = <LoyaltyLogoResult>[];
    var searchingLogos = false;
    String? logoSearchMessage;
    var currency = existing?.currencyType ?? 'points';
    var color = store.$2;
    if (existing != null) {
      conversion.text =
          '${(existing.conversionRateMicroUnitsPerEuro ?? 100000000) ~/ 1000000}';
      try {
        final savedRules =
            jsonDecode(existing.rulesJson) as Map<String, dynamic>;
        color = Color(savedRules['color'] as int? ?? color.toARGB32());
        logoUrl.text = savedRules['logoUrl'] as String? ?? '';
      } catch (_) {}
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(preset == null ? 'Nouvelle carte' : 'Carte $preset'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: 'Nom du magasin',
                  ),
                  onChanged: (_) => setState(() {
                    logoResults = [];
                    logoSearchMessage = null;
                  }),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Logo de l’enseigne · facultatif',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: logoUrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: 'URL du logo (personnalisable)',
                    hintText: 'https://…',
                    prefixIcon: const Icon(Icons.image_outlined),
                    suffixIcon: logoUrl.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Retirer le logo',
                            onPressed: () => setState(() {
                              logoUrl.clear();
                              logoResults = [];
                            }),
                            icon: const Icon(Icons.close_rounded),
                          ),
                    helperText:
                        'Recherchez un logo ou collez votre propre adresse d’image.',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: searchingLogos
                      ? null
                      : () async {
                          final company = name.text.trim();
                          if (company.isEmpty) {
                            setState(() {
                              logoSearchMessage =
                                  'Saisissez d’abord le nom de l’enseigne.';
                              logoResults = [];
                            });
                            return;
                          }
                          setState(() {
                            searchingLogos = true;
                            logoSearchMessage = null;
                            logoResults = [];
                          });
                          final matches = await LoyaltyLogoSearch.search(
                            company,
                          );
                          if (!dialogContext.mounted) return;
                          setState(() {
                            searchingLogos = false;
                            logoResults = matches;
                            logoSearchMessage = matches.isEmpty
                                ? 'Aucun logo trouvé. Vous pouvez coller une URL ou continuer sans logo.'
                                : null;
                          });
                        },
                  icon: searchingLogos
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.travel_explore_rounded),
                  label: Text(
                    searchingLogos
                        ? 'Recherche en cours…'
                        : 'Rechercher le logo sur Internet',
                  ),
                ),
                if (logoSearchMessage != null) ...[
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      logoSearchMessage!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
                if (logoResults.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 210),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: logoResults.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final result = logoResults[index];
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            width: 42,
                            height: 42,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Image.network(
                              result.imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.image_not_supported_outlined,
                                size: 20,
                              ),
                            ),
                          ),
                          title: Text(
                            result.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: const Text('Wikimedia Commons'),
                          onTap: () => setState(() {
                            logoUrl.text = result.imageUrl;
                            logoResults = [];
                          }),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'points', label: Text('Points')),
                    ButtonSegment(value: 'eur', label: Text('Euros')),
                  ],
                  selected: {currency},
                  onSelectionChanged: (value) =>
                      setState(() => currency = value.first),
                ),
                if (currency == 'points') ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: conversion,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Points gagnés par euro dépensé',
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Couleur de la carte',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children:
                      [
                            const Color(0xFFDC4553),
                            const Color(0xFF2575D2),
                            const Color(0xFF1F9962),
                            const Color(0xFF7259C8),
                            const Color(0xFFDA8F29),
                            const Color(0xFF26384B),
                          ]
                          .map(
                            (candidate) => GestureDetector(
                              onTap: () => setState(() => color = candidate),
                              child: CircleAvatar(
                                radius: 17,
                                backgroundColor: candidate,
                                child: color == candidate
                                    ? const Icon(
                                        Icons.check,
                                        size: 17,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            ),
                          )
                          .toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () async {
                final label = name.text.trim();
                if (label.isEmpty) return;
                final repository = ref.read(loyaltyRepositoryProvider);
                final colorAndLogo = jsonEncode({
                  'color': color.toARGB32(),
                  if (logoUrl.text.trim().isNotEmpty)
                    'logoUrl': logoUrl.text.trim(),
                });
                final conversionRate = Value(
                  currency == 'points'
                      ? ((int.tryParse(conversion.text) ?? 100) * 1000000)
                      : 1000000,
                );
                if (existing == null) {
                  await repository.insertProgram(
                    LoyaltyProgramsCompanion.insert(
                      id: 'loyalty-program-${DateTime.now().microsecondsSinceEpoch}',
                      name: label,
                      currencyType: Value(currency),
                      conversionRateMicroUnitsPerEuro: conversionRate,
                      rulesJson: Value(colorAndLogo),
                      effectiveFrom: DateTime.now(),
                    ),
                  );
                } else {
                  await repository.updateProgram(
                    existing.id,
                    LoyaltyProgramsCompanion(
                      name: Value(label),
                      currencyType: Value(currency),
                      conversionRateMicroUnitsPerEuro: conversionRate,
                      rulesJson: Value(colorAndLogo),
                      effectiveFrom: Value(existing.effectiveFrom),
                    ),
                  );
                }
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: Text(existing == null ? 'Créer la carte' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    conversion.dispose();
    logoUrl.dispose();
  }

  static Future<void> _addTransaction(
    BuildContext context,
    WidgetRef ref,
    LoyaltyProgram program,
  ) async {
    final quantity = TextEditingController();
    final euros = TextEditingController();
    var operation = 'gain';
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Transaction · ${program.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'gain', label: Text('Gain')),
                  ButtonSegment(value: 'used', label: Text('Utilisé')),
                  ButtonSegment(value: 'expired', label: Text('Expiré')),
                ],
                selected: {operation},
                onSelectionChanged: (value) =>
                    setState(() => operation = value.first),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: quantity,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: program.currencyType == 'eur'
                      ? 'Montant en euros'
                      : 'Nombre de points',
                ),
              ),
              if (program.currencyType != 'eur' && operation == 'gain') ...[
                const SizedBox(height: 10),
                TextField(
                  controller: euros,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Valeur de la cagnotte gagnée (€)',
                    helperText: 'Facultatif · valeur réelle créditée',
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () async {
                final amount =
                    double.tryParse(quantity.text.replaceAll(',', '.')) ?? 0;
                if (amount <= 0) return;
                final valueCents = program.currencyType == 'eur'
                    ? (amount * 100).round()
                    : ((double.tryParse(euros.text.replaceAll(',', '.')) ?? 0) *
                              100)
                          .round();
                await ref
                    .read(loyaltyRepositoryProvider)
                    .insertTransaction(
                      LoyaltyTransactionsCompanion.insert(
                        id: 'loyalty-${DateTime.now().microsecondsSinceEpoch}',
                        programId: program.id,
                        transactionType: operation,
                        amountMicroUnits: (amount * 1000000).round(),
                        valueCents: Value(valueCents),
                        transactionDate: DateTime.now(),
                      ),
                    );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
    quantity.dispose();
    euros.dispose();
  }
}

class _LoyaltyCard extends StatelessWidget {
  const _LoyaltyCard({
    required this.program,
    required this.transactions,
    required this.store,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });
  final LoyaltyProgram program;
  final List<LoyaltyTransaction> transactions;
  final (String, Color, IconData) store;
  final VoidCallback onAdd;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  @override
  Widget build(BuildContext context) {
    final balance =
        transactions
            .fold<int>(
              0,
              (sum, item) =>
                  sum +
                  (item.transactionType == 'gain'
                      ? item.amountMicroUnits
                      : -item.amountMicroUnits),
            )
            .clamp(0, 1 << 60) /
        1000000;
    int color = store.$2.toARGB32();
    String? logoUrl;
    try {
      final rules = jsonDecode(program.rulesJson) as Map<String, dynamic>;
      color = rules['color'] as int? ?? color;
      final savedLogo = rules['logoUrl'];
      if (savedLogo is String && savedLogo.startsWith('https://')) {
        logoUrl = savedLogo;
      }
    } catch (_) {}
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(color), Color(color).withValues(alpha: .72)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white.withValues(alpha: .18),
                foregroundColor: Colors.white,
                child: logoUrl == null
                    ? Icon(store.$3)
                    : ClipOval(
                        child: Image.network(
                          logoUrl,
                          width: 40,
                          height: 40,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => Icon(store.$3),
                        ),
                      ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  program.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                color: Theme.of(context).colorScheme.surface,
                onSelected: (value) {
                  if (value == 'edit') onEdit();
                  if (value == 'delete') onDelete();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: ListTile(
                      dense: true,
                      leading: Icon(Icons.edit_outlined),
                      title: Text('Modifier'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: ListTile(
                      dense: true,
                      leading: Icon(Icons.delete_outline_rounded),
                      title: Text('Supprimer'),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            balance.toStringAsFixed(program.currencyType == 'eur' ? 2 : 0),
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 27,
              color: Colors.white,
            ),
          ),
          Text(
            program.currencyType == 'eur'
                ? 'euros disponibles'
                : 'points disponibles',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonalIcon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un mouvement'),
            ),
          ),
        ],
      ),
    );
  }
}
