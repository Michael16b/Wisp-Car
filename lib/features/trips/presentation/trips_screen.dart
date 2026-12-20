import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Trajets')),
      body: EmptyState(
        icon: Icons.route_outlined,
        title: 'Aucun trajet enregistré',
        message: 'Votre historique professionnel et personnel apparaîtra ici.',
      ),
    );
  }
}
