import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'user_preferences.dart';

abstract interface class PreferencesRepository {
  Future<UserPreferences?> load();

  Future<void> save(UserPreferences preferences);
}

class SharedPreferencesRepository implements PreferencesRepository {
  SharedPreferencesRepository(this._prefs);

  static const _key = 'plate_user_preferences_v1';

  final SharedPreferences _prefs;

  @override
  Future<UserPreferences?> load() async {
    final raw = _prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserPreferences.fromJson(decoded);
      }
    } on FormatException {
      return null;
    }
    return null;
  }

  @override
  Future<void> save(UserPreferences preferences) =>
      _prefs.setString(_key, jsonEncode(preferences.toJson()));
}

class FakePreferencesRepository implements PreferencesRepository {
  FakePreferencesRepository([this._stored]);

  UserPreferences? _stored;

  @override
  Future<UserPreferences?> load() async => _stored;

  @override
  Future<void> save(UserPreferences preferences) async {
    _stored = preferences;
  }
}
