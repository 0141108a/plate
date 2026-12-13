import 'dart:developer';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import 'meal_plan_item.dart';
import 'plan_repository.dart';

/// MockAPI `plans` resource (see docs/SETUP.md for the field list).
/// Any mock CRUD service with the same shapes works behind this class.
class HttpPlanRepository implements PlanRepository {
  HttpPlanRepository(this._client, {this.basePath = '/api/v1'});

  final ApiClient _client;
  final String basePath;

  String get _plansPath => '$basePath/plans';

  @override
  Future<List<MealPlanItem>> load() async {
    final body = await _client.get(_plansPath);
    if (body is! List) {
      log('load plans: expected a JSON array', name: 'plan');
      throw const BadResponseException('Plan list: unexpected shape');
    }
    return body
        .whereType<Map<String, dynamic>>()
        .map(MealPlanItem.fromJson)
        .toList();
  }

  @override
  Future<MealPlanItem> create(MealPlanItem item) async {
    final body = await _client.post(
      _plansPath,
      item.toJson(),
      expect: {200, 201},
    );
    return _created(body, item);
  }

  @override
  Future<MealPlanItem> update(MealPlanItem item) async {
    final body = await _client.put(
      '$_plansPath/${item.id}',
      item.toJson(),
      expect: {200},
    );
    return _created(body, item);
  }

  @override
  Future<void> delete(String id) => _client.delete('$_plansPath/$id');

  MealPlanItem _created(Object? body, MealPlanItem fallback) {
    if (body is Map<String, dynamic>) {
      return MealPlanItem.fromJson(body);
    }
    log('plan write: unexpected response shape', name: 'plan');
    throw const BadResponseException('Plan save: unexpected shape');
  }
}
