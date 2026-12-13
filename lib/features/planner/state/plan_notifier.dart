import 'package:flutter/foundation.dart';

import '../../../core/api/api_exception.dart';
import '../../dishes/data/dish.dart';
import '../../preferences/data/user_preferences.dart';
import '../data/meal_plan_item.dart';
import '../data/plan_repository.dart';

class PlanNotifier extends ChangeNotifier {
  PlanNotifier(this._repository, {this.onUnauthorized});

  final PlanRepository _repository;

  /// Wired in main to AuthNotifier.expireSession (401 -> login gate).
  final void Function()? onUnauthorized;

  List<MealPlanItem> _items = [];
  bool _isLoading = false;
  bool _isBusy = false;
  bool _disposed = false;
  ApiException? _error;

  /// Exception of the last failed refresh while older items stay
  /// visible (honest offline view, F9). The UI localizes it.
  ApiException? _offlineError;

  List<MealPlanItem> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  bool get isBusy => _isBusy;
  ApiException? get error => _error;
  ApiException? get offlineError => _offlineError;

  List<MealPlanItem> itemsForWeekday(int weekday) =>
      _items.where((i) => i.weekday == weekday).toList();

  /// Estimated week cost of active (not dropped) plan items.
  int get estimatedWeekCostKzt => _items
      .where((i) => i.status != PlanItemStatus.dropped)
      .fold(0, (sum, i) => sum + (i.estimatedCostKzt ?? 0));

  int budgetLeftKzt(UserPreferences preferences) =>
      preferences.weeklyBudgetKzt - estimatedWeekCostKzt;

  /// F5 join: plan items composed with live catalogue dishes by id.
  List<PlannedMeal> joinedWith(List<Dish> catalogue) {
    final byId = {for (final d in catalogue) d.id: d};
    return _items.map((i) => PlannedMeal.join(i, byId[i.dishId])).toList();
  }

  Future<void> load() async {
    _isLoading = true;
    _notify();
    try {
      _items = await _repository.load();
      _error = null;
      _offlineError = null;
    } on ApiException catch (e) {
      _error = e;
      if (_items.isNotEmpty) {
        // Keep the last good plan on screen and say so honestly.
        _offlineError = e;
      }
      if (e is UnauthorizedException) {
        onUnauthorized?.call();
      }
    }
    _isLoading = false;
    _notify();
  }

  Future<bool> add(MealPlanItem item) async {
    if (_isBusy) {
      return false;
    }
    _isBusy = true;
    _notify();
    try {
      final created = await _repository.create(item);
      _items = [..._items, created];
      _offlineError = null;
      _isBusy = false;
      _notify();
      return true;
    } on ApiException catch (e) {
      _reportFailure(e);
      _isBusy = false;
      _notify();
      return false;
    }
  }

  Future<bool> update(MealPlanItem item) async {
    if (_isBusy) {
      return false;
    }
    _isBusy = true;
    _notify();
    try {
      final saved = await _repository.update(item);
      _items = [for (final i in _items) i.id == saved.id ? saved : i];
      _offlineError = null;
      _isBusy = false;
      _notify();
      return true;
    } on ApiException catch (e) {
      _reportFailure(e);
      _isBusy = false;
      _notify();
      return false;
    }
  }

  Future<bool> delete(String id) async {
    if (_isBusy) {
      return false;
    }
    _isBusy = true;
    _notify();
    try {
      await _repository.delete(id);
      _items = _items.where((i) => i.id != id).toList();
      _offlineError = null;
      _isBusy = false;
      _notify();
      return true;
    } on ApiException catch (e) {
      _reportFailure(e);
      _isBusy = false;
      _notify();
      return false;
    }
  }

  void _reportFailure(ApiException e) {
    _error = e;
    _offlineError = e;
    if (e is UnauthorizedException) {
      onUnauthorized?.call();
    }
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
