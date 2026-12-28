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

  testWidgets('dish detail shows story, ingredients and saves favourite', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.text('Butter Chicken').first);
    await tester.pumpAndSettle();

    expect(find.text('The story'), findsOneWidget);
    expect(find.text('Ingredients'), findsOneWidget);
    expect(find.text('Save to favourites'), findsOneWidget);

    await tester.tap(find.text('Save to favourites'));
    await tester.pumpAndSettle();

    expect(find.text('Saved to favourites'), findsOneWidget);
    expect(state.isFavourite('butter-chicken'), isTrue);
  });

  testWidgets('regions screen opens a region with signature dishes', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(1));
    await tester.pumpAndSettle();

    expect(find.text('India by region'), findsOneWidget);
    await tester.tap(find.text('South India').first);
    await tester.pumpAndSettle();

    expect(find.textContaining('Signature dishes'), findsOneWidget);
    expect(find.text('Masala Dosa'), findsWidgets);
  });

  testWidgets('favourites and theme settings persist in AppState', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await state.toggleFavourite('ven-pongal');
    await state.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(NavigationDestination).at(3));
    await tester.pumpAndSettle();
    expect(find.text('1 saved dish'), findsOneWidget);
    expect(find.text('Ven Pongal'), findsOneWidget);

    await tester.tap(find.byType(NavigationDestination).at(4));
    await tester.pumpAndSettle();
    expect(find.text('Dark'), findsOneWidget);

    final reloaded = AppState();
    await reloaded.load();
    expect(reloaded.isFavourite('ven-pongal'), isTrue);
    expect(reloaded.themeMode, ThemeMode.dark);
  });

  testWidgets('methods screen lists ancient techniques and links to dishes', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();

    expect(find.text('Ancient cooking methods'), findsOneWidget);
    expect(find.text('Dum (sealed-pot cooking)'), findsOneWidget);
    expect(find.text('Alkaline (khar) cooking'), findsOneWidget);

    await tester.tap(find.text('Awadhi Dum Biryani'));
    await tester.pumpAndSettle();
    expect(find.text('The story'), findsOneWidget);
  });

  testWidgets('village kitchens screen opens from methods', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore village-style cooking'));
    await tester.pumpAndSettle();

    expect(find.text('Village-style cooking'), findsOneWidget);
    expect(find.text('The chulha and woodsmoke'), findsOneWidget);
    expect(find.text('Clay pots, ash and pit heat'), findsOneWidget);
  });

  testWidgets('traditional spices screen opens from methods', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Learn about traditional spices'));
    await tester.pumpAndSettle();

    expect(find.text('Traditional spices').first, findsOneWidget);
    expect(find.text('Elaichi'), findsOneWidget);
    expect(find.text('Kasuri Methi'), findsOneWidget);
  });

  testWidgets('healthy traditional foods guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Discover'));
    await tester.pumpAndSettle();

    expect(find.text('Fermented & steamed'), findsOneWidget);
    expect(find.text('Lentils, pulses & sattu'), findsOneWidget);
  });

  testWidgets('festival specials guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Festival specials'));
    await tester.pumpAndSettle();

    expect(find.text('Pongal & Makar Sankranti'), findsOneWidget);
    expect(find.text('Onam'), findsOneWidget);
  });

  testWidgets('traditional sweets guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Traditional sweets'));
    await tester.pumpAndSettle();

    expect(find.text('Reduced milk & fresh chhena'), findsOneWidget);
    expect(find.text('Jaggery, rice & coconut'), findsOneWidget);
  });

  testWidgets('regional varieties guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Regional varieties'));
    await tester.pumpAndSettle();

    expect(find.text('Staple: Wheat, chickpeas and winter greens'), findsOneWidget);
    expect(find.text('Staple: Rice, lentils, coconut'), findsOneWidget);
  });

  testWidgets('millet foods guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Millet foods'));
    await tester.pumpAndSettle();

    expect(find.text('Finger millet'), findsOneWidget);
    expect(find.text('Pearl millet'), findsOneWidget);
  });

  testWidgets('ancient food habits guide opens from Methods', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore ancient food habits'));
    await tester.pumpAndSettle();

    expect(find.text('Overnight fermentation'), findsOneWidget);
    expect(find.text('Sun-drying & lean-season storage'), findsOneWidget);
  });

  testWidgets('traditional street foods guide opens from Discover', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Street foods'));
    await tester.pumpAndSettle();

    expect(find.text('Chaat & tangy water'), findsOneWidget);
    expect(find.text('Mumbai & Gujarat stalls'), findsOneWidget);
  });

  testWidgets('food preservation methods guide opens from Methods', (WidgetTester tester) async {
    final state = AppState();
    await state.load();
    await tester.pumpWidget(
      RasoraApp(state: state, repository: const RasoraRepository()),
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Learn food preservation methods'));
    await tester.pumpAndSettle();

    expect(find.text('Sun-drying & dehydration'), findsOneWidget);
    expect(find.text('Salt, chilli & oil pickling'), findsOneWidget);
  });
}
