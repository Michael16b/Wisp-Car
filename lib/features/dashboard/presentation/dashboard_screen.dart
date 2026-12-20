import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/demo/demo_profiles.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const profile = DemoProfile(
      vehicleName: 'Citroën ë-C3 urbaine',
      vehicleBrand: 'Citroën',
      vehicleModel: 'ë-C3',
      vehicleType: 'Électrique',
      licensePlate: 'GE-320-WC',
      totalKm: 18420,
      professionalKm: 7420,
      calculatedIk: 2847,
      reimbursedIk: 2712,
      energyCost: 463,
      cashback: 184,
      consumption: 16.8,
      rangeKm: 238,
      batteryPercent: 68,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.bolt_rounded, color: Color(0xFF36D399)),
            SizedBox(width: 8),
            Text('Wisp Car'),
          ],
        ),
        actions: const [
          IconButton(
            onPressed: null,
            tooltip: 'Notifications',
            icon: Icon(Icons.notifications_none_outlined),
          ),
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              child: Icon(Icons.person_outline, size: 19),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1E3041),
                  Color(0xFF101A29),
                  Color(0xFF102B31),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFF273449)),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 18,
                  top: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.vehicleName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.vehicleType,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 18,
                  top: 18,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF36D399).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      '${profile.batteryPercent} %  •  ${profile.rangeKm} km',
                      style: const TextStyle(
                        color: Color(0xFF36D399),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 18,
                  child: CustomPaint(
                    size: const Size(double.infinity, 150),
                    painter: _CarPainter(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Votre activité',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text(
                'DÉCEMBRE 2026',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(letterSpacing: 1.2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  title: 'IK calculées',
                  value: '${profile.calculatedIk.toStringAsFixed(0)} €',
                  trend: '+12 %',
                  accent: const Color(0xFF36D399),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Metric(
                  title: 'Remboursées',
                  value: '${profile.reimbursedIk.toStringAsFixed(0)} €',
                  trend: '+9 %',
                  accent: const Color(0xFF55C8E8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  title: 'Coût énergie',
                  value: '${profile.energyCost.toStringAsFixed(0)} €',
                  trend: '-6 %',
                  accent: const Color(0xFFFBBF24),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Metric(
                  title: 'Cagnotte',
                  value: '${profile.cashback.toStringAsFixed(0)} €',
                  trend: '+18 %',
                  accent: const Color(0xFFF87171),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Activité du mois',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 110,
                    child: CustomPaint(
                      painter: _ActivityPainter(),
                      size: Size.infinite,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.title,
    required this.value,
    required this.trend,
    required this.accent,
  });
  final String title, value, trend;
  final Color accent;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              trend,
              style: TextStyle(color: accent, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ActivityPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final axis = Paint()..color = const Color(0xFF273449);
    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(0, i * size.height / 4),
        Offset(size.width, i * size.height / 4),
        axis,
      );
    }
    final values = [24, 38, 31, 52, 47, 68, 58, 76, 62, 84];
    final line = Paint()
      ..color = const Color(0xFF36D399)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i * size.width / (values.length - 1);
      final y = size.height - values[i] / 100 * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, line);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, 128),
        width: 270,
        height: 28,
      ),
      shadow,
    );
    final body = Paint()..color = const Color(0xFFE8EEF5);
    final path = Path()
      ..moveTo(95, 116)
      ..quadraticBezierTo(118, 58, 168, 48)
      ..lineTo(238, 42)
      ..quadraticBezierTo(292, 50, 325, 105)
      ..lineTo(348, 116)
      ..quadraticBezierTo(358, 128, 348, 138)
      ..lineTo(105, 138)
      ..quadraticBezierTo(82, 132, 95, 116);
    canvas.drawPath(path, body);
    final glass = Paint()..color = const Color(0xFF20344F);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        const Rect.fromLTWH(170, 52, 112, 48),
        topLeft: const Radius.circular(24),
        topRight: const Radius.circular(34),
      ),
      glass,
    );
    final wheel = Paint()..color = const Color(0xFF080C14);
    canvas.drawCircle(const Offset(145, 136), 24, wheel);
    canvas.drawCircle(const Offset(306, 136), 24, wheel);
    final rim = Paint()
      ..color = const Color(0xFF55C8E8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawCircle(const Offset(145, 136), 12, rim);
    canvas.drawCircle(const Offset(306, 136), 12, rim);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
