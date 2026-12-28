import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  static const _favouritesKey = 'rasora_favourites';
  static const _themeKey = 'rasora_theme';

  final Set<String> _favourites = <String>{};
  ThemeMode _themeMode = ThemeMode.system;
  String _query = '';
  String? _regionFilter;
  String? _stateFilter;
  bool _loaded = false;

  bool get isLoaded => _loaded;
  Set<String> get favourites => Set<String>.unmodifiable(_favourites);
  ThemeMode get themeMode => _themeMode;
  String get query => _query;
  String? get regionFilter => _regionFilter;
  String? get stateFilter => _stateFilter;

  bool isFavourite(String id) => _favourites.contains(id);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _favourites
      ..clear()
      ..addAll(prefs.getStringList(_favouritesKey) ?? const <String>[]);
    _themeMode = _themeFromString(prefs.getString(_themeKey));
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggleFavourite(String id) async {
    if (!_favourites.remove(id)) {
      _favourites.add(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favouritesKey, _favourites.toList()..sort());
  }

  Future<void> clearFavourites() async {
    _favourites.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favouritesKey);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, _themeToString(mode));
  }

  void setQuery(String value) {
    if (_query == value) return;
    _query = value;
    notifyListeners();
  }

  void setRegionFilter(String? regionId) {
    if (_regionFilter == regionId && _stateFilter == null) return;
    _regionFilter = regionId;
    _stateFilter = null;
    notifyListeners();
  }

  void setStateFilter(String? stateName) {
    if (_stateFilter == stateName && _regionFilter == null) return;
    _stateFilter = stateName;
    _regionFilter = null;
    notifyListeners();
  }

  static ThemeMode _themeFromString(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _themeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}
