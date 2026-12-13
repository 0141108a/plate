import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsNotifier extends ChangeNotifier {
  SettingsNotifier(this._prefs)
    : _themeMode = _read(_prefs.getString(_key)),
      _locale = _readLocale(_prefs.getString(_localeKey));

  static const _key = 'plate_theme_mode_v1';
  static const _localeKey = 'plate_locale_v1';

  final SharedPreferences _prefs;
  ThemeMode _themeMode;
  Locale? _locale;

  ThemeMode get themeMode => _themeMode;

  /// Null follows the system locale; otherwise forces en/ru.
  Locale? get locale => _locale;

  static ThemeMode _read(String? raw) => switch (raw) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  static Locale? _readLocale(String? raw) => switch (raw) {
    'en' => const Locale('en'),
    'ru' => const Locale('ru'),
    _ => null,
  };

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(_key, mode.name);
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    notifyListeners();
    await _prefs.setString(_localeKey, locale?.languageCode ?? 'system');
  }
}
