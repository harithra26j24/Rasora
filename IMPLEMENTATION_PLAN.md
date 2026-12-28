# Implementation Plan — Rasora

## Goal
**Statement:** An offline-first Flutter app that helps curious eaters and travellers discover traditional foods of India — their regional origins, ingredients, and cultural stories.
**Outcome:** Opening the app presents a curated, searchable catalogue of authentic regional dishes with a daily discovery, region filters, dish stories/recipes, favourites, and a light/dark Material 3 theme — all working with no internet connection and no login.

## Screens and bottom navigation
| Nav item | Screen | Purpose |
|---|---|---|
| Discover | `DiscoverScreen` | Daily spotlight, search, region chips, dish grid |
| Regions | `RegionsScreen` | Browse India's food regions and their culinary traditions |
| Favourites | `FavouritesScreen` | Saved dishes, available offline |
| Settings | `SettingsScreen` | Light/dark/system theme, about, offline status |

Push routes: `DishDetailScreen` (story, ingredients, method, occasion, spice/veg badges, save toggle) and `RegionDetailScreen` (region intro, staples, signature dishes).

## Data model and local persistence (offline-first)
- `Dish`: `id`, `name`, `transliteration`, `regionId`, `category`, `summary`, `story`, `ingredients`, `steps`, `prepMinutes`, `spiceLevel`, `isVegetarian`, `occasion`, `tags`, `accentColor`.
- `Region`: `id`, `name`, `states`, `intro`, `staples`, `signatureDishIds`, `accentColor`.
- Seed catalogue of ~24 traditional dishes across 8 regions bundled as Dart constants (no network, no licensed image assets; visual identity via typography, colour, and motif accents).
- `AppState extends ChangeNotifier`: favourites `Set<String>`, `ThemeMode`, search query, region filter; persisted with `shared_preferences` (single dependency). No remote API, no account.

## Theme and folder structure
Material 3 (`useMaterial3: true`), saffron/turmeric `ColorScheme.fromSeed`, light + dark + system, responsive layout for phone and Chrome web, semantic labels for accessibility.

```text
Source-Code/
  pubspec.yaml
  test/widget_test.dart
  lib/
    main.dart
    app/rasora_app.dart
    app/theme.dart
    data/dishes.dart
    data/regions.dart
    data/repository.dart
    models/dish.dart
    models/region.dart
    state/app_state.dart
    screens/shell.dart
    screens/discover_screen.dart
    screens/dish_detail_screen.dart
    screens/regions_screen.dart
    screens/region_detail_screen.dart
    screens/favourites_screen.dart
    screens/settings_screen.dart
    widgets/dish_card.dart
    widgets/region_chip.dart
    widgets/empty_state.dart
```

## Milestones
| Milestone | Delivers | Screenshot | Verification |
|---|---|---|---|
| M1 | Flutter project, models, seed data, `AppState`, Material 3 theme, bottom-nav shell | `01-shell.png` | `flutter analyze`, `flutter test` |
| M2 | Discover screen: daily spotlight, search, region chips, dish cards | `02-discover.png` | `flutter analyze`, `flutter test` |
| M3 | Dish detail screen with story, ingredients, steps, save toggle | `03-dish-detail.png` | `flutter analyze`, `flutter test` |
| M4 | Regions screen and region detail with signature dishes | `04-regions.png` | `flutter analyze`, `flutter test` |
| M5 | Favourites + Settings with `shared_preferences` persistence and theme switch | `05-favourites-settings.png` | `flutter analyze`, `flutter test` |
| M6 | Polish, responsive refinements, widget tests, final data pass | `06-final.png` | `flutter analyze`, `flutter test` |

## Verification status and risks
- **Blocked:** Flutter SDK is absent; the 1.87 GB Windows stable archive (3.50.4) downloads at ~240 KB/s on this machine. `flutter analyze`, `flutter test`, `flutter run`, Chrome screenshots, and APK/AAB builds cannot be executed until Flutter is installed. All commands are reported as blocked, never as passing.
- **Privacy:** The bundled keylogger is not started and no keylogger logs are included in changelog entries.
- **Remote:** `app-main` tracks `rasora/main` (`https://github.com/harithra26j24/Rasora.git`); all checkpoints are pushed there. `origin` still points to Common-Template.
- **Delivered:** 38 dishes across 7 regions (12 tagged Tamil Nadu with a dedicated spotlight and state filter), 6 widget tests and 3 repository unit tests written; M1–M6 source complete.
- **Imagery:** Offline-first and license-safe, so no external food photos; the visual design relies on Material 3 colour, typography, and motif accents.
