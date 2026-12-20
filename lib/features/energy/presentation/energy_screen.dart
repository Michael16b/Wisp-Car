import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

class EnergyScreen extends StatelessWidget {
  const EnergyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Énergie')),
      body: EmptyState(
        icon: Icons.bolt_outlined,
        title: 'Aucune dépense énergétique',
        message:
            'Ajoutez une recharge ou un plein pour suivre vos consommations et coûts.',
      ),
    );
  }
}
