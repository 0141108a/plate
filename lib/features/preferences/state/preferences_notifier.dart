import 'package:flutter/foundation.dart';

import '../data/preferences_repository.dart';
import '../data/user_preferences.dart';

class PreferencesNotifier extends ChangeNotifier {
  PreferencesNotifier(this._repository);

  final PreferencesRepository _repository;

  UserPreferences? _preferences;
  bool _busy = false;
  bool _disposed = false;

  UserPreferences? get preferences => _preferences;
  bool get hasPreferences => _preferences != null;
  bool get isBusy => _busy;

  Future<void> load() async {
    _preferences = await _repository.load();
    _notify();
  }

  Future<void> save(UserPreferences preferences) async {
    if (_busy) {
      return;
    }
    _busy = true;
    _notify();
    await _repository.save(preferences);
    _preferences = preferences;
    _busy = false;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
