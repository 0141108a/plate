import 'dart:developer';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import 'dish.dart';
import 'dish_cache.dart';
import 'dish_repository.dart';

/// TheMealDB catalogue. Search goes to the API's own `s=` query; on a
/// connection/server failure the last cached response for that query is
/// served with `fromCache=true` so the UI can show a stale banner.
/// No cache + failure = the exception reaches the screen (F9/F10).
class HttpDishRepository implements DishRepository {
  HttpDishRepository(
    this._client,
    this._cache, {
    this.basePath = '/api/json/v1/1',
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final ApiClient _client;
  final DishCache _cache;
  final String basePath;
  final DateTime Function() _now;

  @override
  Future<DishListResult> search(String query) async {
    try {
      final body = await _client.get(
        '$basePath/search.php',
        query: {'s': query},
      );
      final dishes = _parseMeals(body);
      await _cache.write(query, dishes, _now());
      return DishListResult(dishes: dishes, query: query);
    } on NoConnectionException {
      return _fromCacheOrRethrow(query);
    } on ServerException {
      return _fromCacheOrRethrow(query);
    }
  }

  @override
  Future<Dish?> byId(String id) async {
    final body = await _client.get('$basePath/lookup.php', query: {'i': id});
    final dishes = _parseMeals(body);
    return dishes.isEmpty ? null : dishes.first;
  }

  Future<DishListResult> _fromCacheOrRethrow(String query) async {
    final cached = await _cache.read(query);
    if (cached == null) {
      // No offline copy: let the original failure reach the screen.
      // Re-thrown by the caller path below via a fresh typed error.
      throw const NoConnectionException();
    }
    return DishListResult(
      dishes: cached.dishes,
      query: query,
      fromCache: true,
      cachedAt: cached.savedAt,
    );
  }

  List<Dish> _parseMeals(Object? body) {
    if (body == null) {
      return const [];
    }
    if (body is! Map<String, dynamic>) {
      log('search: expected a JSON object', name: 'dishes');
      throw const BadResponseException('Dish list: unexpected shape');
    }
    final meals = body['meals'];
    if (meals == null) {
      // TheMealDB answers {"meals": null} when nothing matches.
      return const [];
    }
    if (meals is! List) {
      log('search: meals is not a list', name: 'dishes');
      throw const BadResponseException('Dish list: meals is not a list');
    }
    return meals
        .whereType<Map<String, dynamic>>()
        .map(Dish.fromMealDbJson)
        .toList();
  }
}
