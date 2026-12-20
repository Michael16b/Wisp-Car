import 'package:flutter_test/flutter_test.dart';

import 'package:wisp_car/app/app.dart';

void main() {
  testWidgets('Wisp Car renders the dashboard shell', (tester) async {
    await tester.pumpWidget(const WispCarApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisp Car'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Trajets'), findsOneWidget);
    expect(find.text('Énergie'), findsOneWidget);
  });
}
