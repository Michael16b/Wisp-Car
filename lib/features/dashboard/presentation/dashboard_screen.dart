import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wisp Car')),
      body: EmptyState(
        icon: Icons.directions_car_filled_outlined,
        title: 'Configurez votre premier véhicule',
        message:
            'Les indicateurs financiers apparaîtront dès que vos véhicules, trajets et dépenses seront enregistrés.',
      ),
    );
  }
}
