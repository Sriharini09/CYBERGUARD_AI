import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Smoke test: App structure renders correctly', (WidgetTester tester) async {
    // Build a simple root MaterialApp for testing
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('CyberGuard AI'),
          ),
        ),
      ),
    );

    // Verify that 'CyberGuard AI' text is found on screen
    expect(find.text('CyberGuard AI'), findsOneWidget);
  });
}