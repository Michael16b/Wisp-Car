import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trajets'),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'Nouveau trajet',
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 230,
            decoration: BoxDecoration(
              color: const Color(0xFF151F30),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF273449)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomPaint(
                painter: _MapPainter(),
                child: Stack(
                  children: [
                    Positioned(
                      left: 18,
                      top: 18,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B1220),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Démonstration • Paris → Versailles',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const Positioned(left: 18, bottom: 18, child: _MapLegend()),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Aujourd’hui', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          const _TripTile(
            title: 'Paris 11e → Versailles',
            detail: '34,8 km • Professionnel',
            amount: '26,86 €',
            time: '08:42',
          ),
          const SizedBox(height: 10),
          const _TripTile(
            title: 'Versailles → Paris 11e',
            detail: '34,8 km • Professionnel',
            amount: '26,86 €',
            time: '18:18',
          ),
          const SizedBox(height: 16),
          Text('Cette semaine', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          const _TripTile(
            title: 'Paris → La Défense',
            detail: '18,2 km • Professionnel',
            amount: '14,44 €',
            time: 'Mar 12:10',
          ),
        ],
      ),
    );
  }
}

class _TripTile extends StatelessWidget {
  const _TripTile({
    required this.title,
    required this.detail,
    required this.amount,
    required this.time,
  });
  final String title, detail, amount, time;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF36D399).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.route_outlined, color: Color(0xFF36D399)),
      ),
      title: Text(title),
      subtitle: Text(detail),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(amount, style: Theme.of(context).textTheme.titleMedium),
          Text(time, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    ),
  );
}

class _MapLegend extends StatelessWidget {
  const _MapLegend();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 10, color: Color(0xFF36D399)),
          SizedBox(width: 6),
          Text('34,8 km'),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = const Color(0xFF273449)
      ..strokeWidth = 1;
    for (var i = 0; i < 9; i++) {
      canvas.drawLine(
        Offset(i * size.width / 8, 0),
        Offset(i * size.width / 8, size.height),
        grid,
      );
    }
    for (var i = 0; i < 7; i++) {
      canvas.drawLine(
        Offset(0, i * size.height / 6),
        Offset(size.width, i * size.height / 6),
        grid,
      );
    }
    final route = Path();
    route.moveTo(48, 178);
    route.cubicTo(110, 158, 142, 112, 205, 124);
    route.cubicTo(268, 136, 280, 82, 346, 64);
    final halo = Paint()
      ..color = const Color(0xFF55C8E8).withValues(alpha: 0.16)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final line = Paint()
      ..color = const Color(0xFF55C8E8)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(route, halo);
    canvas.drawPath(route, line);
    canvas.drawCircle(
      const Offset(48, 178),
      9,
      Paint()..color = const Color(0xFF36D399),
    );
    canvas.drawCircle(
      const Offset(346, 64),
      9,
      Paint()..color = const Color(0xFFF87171),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
