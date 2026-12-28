# Source-Code/ — Rasora

Offline-first Flutter app for discovering traditional foods of India (38 dishes across 7 regions, including a Tamil Nadu spotlight). Package id: `com.example.rasora`.

All `flutter` commands run from this folder. A Flutter SDK (3.x) is required; it was not installed in this environment, so platform folders and release artifacts still need to be generated.

```powershell
cd Source-Code
flutter create . --project-name rasora --org com.example --platforms=android,web
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run                    # Android device / emulator
flutter build apk --release
flutter build appbundle --release
```

`flutter create` adds the `android/` and `web/` platform folders without overwriting the existing `lib/` and `test/` files.

