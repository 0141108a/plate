import 'dish.dart';

class DishListResult {
  const DishListResult({
    required this.dishes,
    required this.query,
    this.fromCache = false,
    this.cachedAt,
  });

  final List<Dish> dishes;
  final String query;
  final bool fromCache;

  /// When the cached copy was saved; drives the stale banner age.
  final DateTime? cachedAt;
}

abstract interface class DishRepository {
  /// Search against the API's own query (TheMealDB `s=`); the caller
  /// debounces keystrokes, this never fetches everything then filters.
  Future<DishListResult> search(String query);

  Future<Dish?> byId(String id);
}
