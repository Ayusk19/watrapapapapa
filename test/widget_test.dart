import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aqua_flow/main.dart';

void main() {
  testWidgets('Dashboard appears with expected title', (tester) async {
    await tester.pumpWidget(const AquaFlowApp());

    expect(find.text('Water Management Dashboard'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Sync Irrigation Schedule'), findsOneWidget);
  });
}
