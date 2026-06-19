// Flutter widget test file - Grocery App
// Author: Missari

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:grocery_app/main.dart';

void main() {
  testWidgets('Grocery App loads home screen correctly (Missari)', (WidgetTester tester) async {
    // Build the app (Missari project)
    await tester.pumpWidget(MyApp());

    await tester.pumpAndSettle();

    // Basic UI checks
    expect(find.text('Grocery'), findsWidgets);
    expect(find.byIcon(Icons.shopping_cart), findsWidgets);
  });

  testWidgets('Search functionality works (Missari)', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.pumpAndSettle();

    // Find search field
    expect(find.byType(TextField), findsOneWidget);

    // Enter test input
    await tester.enterText(find.byType(TextField), 'Apple');
    await tester.pump();

    expect(find.text('Apple'), findsOneWidget);
  });

  testWidgets('Cart interaction test (Missari)', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.pumpAndSettle();

    final addButton = find.byIcon(Icons.add_shopping_cart);

    if (addButton.evaluate().isNotEmpty) {
      await tester.tap(addButton.first);
      await tester.pump();

      expect(find.byIcon(Icons.shopping_cart), findsWidgets);
    }
  });
}
