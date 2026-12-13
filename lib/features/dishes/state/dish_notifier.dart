import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/api/api_exception.dart';
import '../../preferences/data/user_preferences.dart';
import '../data/dish.dart';
import '../data/dish_repository.dart';

enum DietFilter { all, halal, vegetarian, vegan }

class DishNotifier extends ChangeNotifier {
  DishNotifier(this._repository, {this.onUnauthorized});

  final DishRepository _repository;

  /// Wired in main to AuthNotifier.expireSession (401 -> login gate).
  final void Function()? onUnauthorized;

  List<Dish> _dishes = [];
  bool _isLoading = false;
  bool _disposed = false;
  ApiException? _error;
  bool _fromCache = false;
  DateTime? _cachedAt;
  String _query = '';
  DietFilter _dietFilter = DietFilter.all;
  Timer? _debounce;
  int _requestId = 0;

  List<Dish> get dishes => _visible;
  List<Dish> get allDishes => List.unmodifiable(_dishes);
  bool get isLoading => _isLoading;
  ApiException? get error => _error;
  bool get isStale => _fromCache;
  String get query => _query;
  DietFilter get dietFilter => _dietFilter;

  List<Dish> get _visible => switch (_dietFilter) {
    DietFilter.all => List.unmodifiable(_dishes),
    DietFilter.halal => _dishes.where((d) => d.looksHalal).toList(),
    DietFilter.vegetarian => _dishes.where((d) => d.looksVegetarian).toList(),
    DietFilter.vegan => _dishes.where((d) => d.looksVegan).toList(),
  };

  /// When the on-screen copy was cached; the UI formats its age
  /// ("saved 2 h ago") in the current locale, without a package.
  DateTime? get cachedAt => _fromCache ? _cachedAt : null;

  void setDietFilter(DietFilter filter) {
    _dietFilter = filter;
    _notify();
  }

  Future<void> loadInitial() => search('');

  /// Search-as-you-type entry point: keystrokes are debounced (300 ms)
  /// and only then sent to the API's own query parameter.
  void onQueryChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      search(query);
    });
  }

  Future<void> search(String query) async {
    final requestId = ++_requestId;
    _query = query;
    _isLoading = true;
    _error = null;
    _notify();
    try {
      final result = await _repository.search(query);
      if (requestId != _requestId || _disposed) {
        return;
      }
      _dishes = result.dishes;
      _fromCache = result.fromCache;
      _cachedAt = result.cachedAt;
    } on ApiException catch (e) {
      if (requestId != _requestId || _disposed) {
        return;
      }
      _error = e;
      if (e is UnauthorizedException) {
        onUnauthorized?.call();
      }
    }
    _isLoading = false;
    _notify();
  }

  bool matchesDietPreference(Dish dish, UserPreferences preferences) =>
      preferences.diet == Diet.unrestricted ||
      switch (preferences.diet) {
        Diet.halal => dish.looksHalal,
        Diet.vegetarian => dish.looksVegetarian,
        Diet.vegan => dish.looksVegan,
        Diet.unrestricted => true,
      };

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _disposed = true;
    super.dispose();
  }
}
