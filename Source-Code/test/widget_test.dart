import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rasora/app/rasora_app.dart';
import 'package:rasora/data/repository.dart';
import 'package:rasora/state/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('Rasora shell renders bottom navigation', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    expect(find.text('Discover'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('DISH OF THE DAY'), findsOneWidget);
  });

  testWidgets('search filters the catalogue', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.enterText(find.byType(TextField), 'pongal');
    await tester.pump();

    expect(find.text('Ven Pongal'), findsOneWidget);
    expect(find.text('Butter Chicken'), findsNothing);
  });

  testWidgets('Tamil Nadu spotlight filters to famous dishes', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Chettinad Chicken Curry'), findsOneWidget);
    expect(find.text('Kumbakonam Filter Coffee'), findsOneWidget);
    expect(find.text('Butter Chicken'), findsNothing);
  });
}
