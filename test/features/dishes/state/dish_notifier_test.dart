import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:plate/core/api/api_exception.dart';
import 'package:plate/features/dishes/data/dish.dart';
import 'package:plate/features/dishes/data/dish_repository.dart';
import 'package:plate/features/dishes/state/dish_notifier.dart';

const _soup = Dish(id: '1', title: 'Soup', category: 'Soup');
const _pasta = Dish(id: '2', title: 'Pasta', category: 'Pasta');

class _StubRepository implements DishRepository {
  _StubRepository(this._handler);

  Future<DishListResult> Function(String query) _handler;

  void setHandler(Future<DishListResult> Function(String) handler) {
    _handler = handler;
  }

  @override
  Future<DishListResult> search(String query) => _handler(query);

  @override
  Future<Dish?> byId(String id) async => null;
}

void main() {
  test('search publishes dishes', () async {
    final notifier = DishNotifier(
      _StubRepository(
        (q) async => DishListResult(dishes: const [_soup], query: q),
      ),
    );
    await notifier.search('soup');
    expect(notifier.dishes.single.title, 'Soup');
    expect(notifier.error, isNull);
  });

  test('a stale slower response never overwrites a newer query', () async {
    final first = Completer<DishListResult>();
    final repository = _StubRepository(
      (q) => q == 'soup'
          ? first.future
          : Future.value(DishListResult(dishes: const [_pasta], query: q)),
    );
    final notifier = DishNotifier(repository);
    final slow = notifier.search('soup');
    await notifier.search('pasta');
    expect(notifier.dishes.single.title, 'Pasta');

    first.complete(DishListResult(dishes: const [_soup], query: 'soup'));
    await slow;
    expect(notifier.dishes.single.title, 'Pasta');
  });

  test('401 reaches the unauthorized callback', () async {
    var expiredCalls = 0;
    final notifier = DishNotifier(
      _StubRepository((q) async => throw const UnauthorizedException()),
      onUnauthorized: () => expiredCalls++,
    );
    await notifier.search('soup');
    expect(notifier.error, isA<UnauthorizedException>());
    expect(expiredCalls, 1);
  });

  test('failure keeps the error for the screen state', () async {
    final repository = _StubRepository(
      (q) async => throw const ServerException(503),
    );
    final notifier = DishNotifier(repository);
    await notifier.search('soup');
    expect(notifier.error, isA<ServerException>());
    expect(notifier.dishes, isEmpty);

    repository.setHandler(
      (q) async => DishListResult(dishes: const [_soup], query: q),
    );
    await notifier.search('soup');
    expect(notifier.error, isNull);
    expect(notifier.dishes, hasLength(1));
  });
}
