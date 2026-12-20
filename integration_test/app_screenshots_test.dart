import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:wisp_car/app/app.dart';

Future<void> capture(WidgetTester tester, String path) async {
  await tester.pumpAndSettle();
  final boundary = find.byType(RepaintBoundary).first.evaluate().single.renderObject! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 2);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  await File(path).writeAsBytes(byteData!.buffer.asUint8List(), flush: true);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('capture primary Wisp Car screens', (tester) async {
    await tester.binding.setSurfaceSize(const ui.Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const RepaintBoundary(child: WispCarApp()));
    await tester.pumpAndSettle();
    final outputDirectory = Directory('build/screenshots');
    await outputDirectory.create(recursive: true);
    await capture(tester, '${outputDirectory.path}/dashboard-mobile.png');
    await tester.tap(find.text('Trajets')); await tester.pumpAndSettle();
    await capture(tester, '${outputDirectory.path}/trips-mobile.png');
    await tester.tap(find.text('Énergie')); await tester.pumpAndSettle();
    await capture(tester, '${outputDirectory.path}/energy-mobile.png');
    await tester.tap(find.text('Statistiques')); await tester.pumpAndSettle();
    await capture(tester, '${outputDirectory.path}/statistics-mobile.png');
  });
}
