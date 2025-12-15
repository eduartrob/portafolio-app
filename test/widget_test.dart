import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portafolio/main.dart';

void main() {
  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PortafolioApp());

    // Verify app loads with loading indicator initially
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
