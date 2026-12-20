import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistiques')),
      body: EmptyState(
        icon: Icons.insights_outlined,
        title: 'Les statistiques suivront vos données',
        message:
            'Aucune donnée locale n’est disponible pour établir des indicateurs fiables.',
      ),
    );
  }
}
