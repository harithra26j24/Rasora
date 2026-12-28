# Common-Template

Template scaffolding and the **Rasora** Flutter application (see `IMPLEMENTATION_PLAN.md` and `Source-Code/README.md`).

Rasora is an offline-first catalogue of 38 traditional Indian dishes across 7 regions, with a Tamil Nadu spotlight, regional browsing, dish stories and recipes, favourites, and a Material 3 light/dark theme pushed to `https://github.com/harithra26j24/Rasora.git`.

## Folder roles

| Folder | Purpose |
|---|---|
| `Source-Code/` | The Flutter application. All `flutter` commands run from here. |
| `setup/` | Project scaffolding: the commit agent (`.agents/`), `AGENTS.md`, `COMMIT_COMMAND.md`, the keylogger. |
| `apk/` | Release `.apk` / `.aab` copied here at the end. Generated, never hand-edited. |
| `assets/` | Screenshots in `assets/screenshots/`. |

## Build status

Flutter SDK, Python and adb were unavailable in this environment. Source code, unit/widget tests, changelog progression and pushes are complete; `flutter analyze`, `flutter test`, Chrome screenshots and APK/AAB builds remain to be run on a machine with Flutter installed. The bundled keylogger was intentionally not started.
