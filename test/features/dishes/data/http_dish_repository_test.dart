import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:plate/core/api/api_client.dart';
import 'package:plate/core/storage/in_memory_secure_store.dart';
import 'package:plate/features/dishes/data/dish_cache.dart';
import 'package:plate/features/dishes/data/http_dish_repository.dart';

ApiClient _api(http.Client client) => ApiClient(
  client,
  host: 'example.com',
  store: InMemorySecureStore(),
  authenticated: false,
);

void main() {
  test('search parses TheMealDB meals and caches the result', () async {
    final cache = MemoryDishCache();
    final client = MockClient((request) async {
      expect(request.url.path, endsWith('/search.php'));
      expect(request.url.queryParameters['s'], 'chicken');
      return http.Response(
        jsonEncode({
          'meals': [
            {
              'idMeal': '1',
              'strMeal': 'Chicken Soup',
              'strCategory': 'Soup',
              'strIngredient1': 'chicken',
            },
          ],
        }),
        200,
      );
    });
    final repository = HttpDishRepository(
      _api(client),
      cache,
      now: () => DateTime(2026, 1, 1, 12),
    );
    final result = await repository.search('chicken');
    expect(result.dishes.single.title, 'Chicken Soup');
    expect(result.fromCache, isFalse);

    final cached = await cache.read('chicken');
    expect(cached?.savedAt, DateTime(2026, 1, 1, 12));
    expect(cached?.dishes.single.title, 'Chicken Soup');
  });

  test('meals:null is an empty result, not an error', () async {
    final repository = HttpDishRepository(
      _api(
        MockClient(
          (_) async => http.Response(jsonEncode({'meals': null}), 200),
        ),
      ),
      MemoryDishCache(),
    );
    final result = await repository.search('zzzz');
    expect(result.dishes, isEmpty);
  });

  test(
    'no connection falls back to the cached copy with its timestamp',
    () async {
      final cache = MemoryDishCache();
      var calls = 0;
      final flaky = MockClient((request) async {
        calls++;
        if (calls == 1) {
          return http.Response(
            jsonEncode({
              'meals': [
                {
                  'idMeal': '2',
                  'strMeal': 'Pasta Bake',
                  'strCategory': 'Pasta',
                  'strIngredient1': 'pasta',
                },
              ],
            }),
            200,
          );
        }
        throw http.ClientException('offline');
      });
      final repository = HttpDishRepository(
        _api(flaky),
        cache,
        now: () => DateTime(2026, 1, 2, 9),
      );
      await repository.search('pasta');
      final offline = await repository.search('pasta');
      expect(offline.fromCache, isTrue);
      expect(offline.cachedAt, DateTime(2026, 1, 2, 9));
      expect(offline.dishes.single.title, 'Pasta Bake');
    },
  );

  test('no connection without a cache rethrows NoConnection', () async {
    final repository = HttpDishRepository(
      _api(MockClient((_) async => throw http.ClientException('offline'))),
      MemoryDishCache(),
    );
    expect(
      () => repository.search('pasta'),
      throwsA(predicate((e) => e.toString().contains('NoConnection'))),
    );
  });
}
