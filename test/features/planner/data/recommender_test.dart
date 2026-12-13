import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/dishes/data/dish.dart';
import 'package:plate/features/dishes/data/fake_dish_repository.dart';
import 'package:plate/features/planner/data/recommender.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';

void main() {
  final dishes = FakeDishRepository.dishes;

  test('allergen ingredient is never suggested', () async {
    final prefs = const UserPreferences.defaults().copyWith(
      allergies: ['peanut'],
    );
    final result = recommend(dishes: dishes, preferences: prefs, limit: 20);
    expect(result.map((r) => r.dish.title), isNot(contains('Peanut noodles')));
  });

  test('halal preference excludes pork dishes', () {
    final prefs = const UserPreferences.defaults().copyWith(diet: Diet.halal);
    final result = recommend(dishes: dishes, preferences: prefs, limit: 20);
    expect(result.map((r) => r.dish.id), isNot(contains('fake-dumplings')));
  });

  test('cooking time above the limit is excluded', () {
    final prefs = const UserPreferences.defaults().copyWith(maxCookMinutes: 20);
    final result = recommend(dishes: dishes, preferences: prefs, limit: 20);
    expect(
      result.map((r) => r.dish.cookMinutes),
      everyElement(lessThanOrEqualTo(20)),
    );
  });

  test('cheap fitting dishes rank first with reasons', () {
    const prefs = UserPreferences.defaults();
    final result = recommend(
      dishes: dishes,
      preferences: prefs.copyWith(weeklyBudgetKzt: 35000),
      limit: 3,
    );
    expect(result, isNotEmpty);
    expect(result.first.dish.estimatedCostKzt, lessThanOrEqualTo(1666));
    expect(result.first.reasons, contains(startsWith('budget:')));
  });

  test('unknown cost and time never exclude a public-API dish', () {
    const mystery = Dish(
      id: 'api-1',
      title: 'Mystery API Meal',
      category: 'Misc',
      ingredients: ['rice'],
    );
    final result = recommend(
      dishes: const [mystery],
      preferences: const UserPreferences.defaults(),
    );
    expect(result.single.dish.title, 'Mystery API Meal');
  });
}
