import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rasora/main.dart';

void main() {
  testWidgets('Rasora shell renders', (WidgetTester tester) async {
    await tester.pumpWidget(const PlaceholderApp());
    expect(find.text('Rasora'), findsOneWidget);
  });
}
