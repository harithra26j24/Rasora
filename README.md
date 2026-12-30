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

## Download APK (Android)

The release APK is built on GitHub Actions (`.github/workflows/build-apk.yml`):

- Releases page: https://github.com/harithra26j24/Rasora/releases/tag/rasora-apk
- Actions runs: https://github.com/harithra26j24/Rasora/actions/workflows/build-apk.yml

Download `rasora-1.0.0.apk` from the release assets and install it on an Android device.

## Build status

Local APK builds are not run in this environment because Flutter and Android SDK are absent. APKs are built via GitHub Actions on push to `main` or manual workflow dispatch. The bundled keylogger was intentionally not started.
