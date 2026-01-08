import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yemen_insurance/main.dart';

void main() {
  testWidgets('Test Yemen Insurance App', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const YemenInsuranceApp());

    // Verify that our app starts correctly
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}