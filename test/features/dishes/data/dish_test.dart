import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/dishes/data/dish.dart';

Map<String, dynamic> mealDbSample() => {
  'idMeal': '52772',
  'strMeal': 'Teriyaki Chicken Casserole',
  'strCategory': 'Chicken',
  'strArea': 'Japanese',
  'strMealThumb': 'https://example.invalid/thumb.jpg',
  'strInstructions': 'Bake it.',
  'strTags': 'Meat,Casserole',
  'strIngredient1': 'soy sauce',
  'strIngredient2': 'chicken breasts',
  'strIngredient3': 'rice',
  'strIngredient4': '',
  'strIngredient5': null,
};

void main() {
  test('fromMealDbJson reads numbered ingredients and skips blanks', () {
    final dish = Dish.fromMealDbJson(mealDbSample());
    expect(dish.id, '52772');
    expect(dish.title, 'Teriyaki Chicken Casserole');
    expect(dish.ingredients, ['soy sauce', 'chicken breasts', 'rice']);
    expect(dish.tags, ['Meat', 'Casserole']);
    expect(dish.estimatedCostKzt, isNull);
    expect(dish.cookMinutes, isNull);
  });

  test('ingredient heuristics flag meat and pork dishes', () {
    final chicken = Dish.fromMealDbJson(mealDbSample());
    expect(chicken.looksVegetarian, isFalse);
    expect(chicken.looksHalal, isTrue);

    const pork = Dish(
      id: 'x',
      title: 'Pork dumplings',
      category: 'Dumplings',
      ingredients: ['pork', 'flour'],
    );
    expect(pork.looksHalal, isFalse);
    expect(pork.looksVegetarian, isFalse);
  });

  test('dish JSON round trip preserves fields', () {
    const dish = Dish(
      id: 'fake-pasta',
      title: 'Tomato pasta',
      category: 'Pasta',
      ingredients: ['pasta', 'tomato'],
      estimatedCostKzt: 1200,
      cookMinutes: 20,
    );
    final restored = Dish.fromJson(dish.toJson());
    expect(restored.title, 'Tomato pasta');
    expect(restored.estimatedCostKzt, 1200);
    expect(restored.ingredients, ['pasta', 'tomato']);
  });
}
