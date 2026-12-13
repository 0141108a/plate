import '../../../core/api/api_exception.dart';
import 'dish.dart';
import 'dish_repository.dart';

/// Deterministic offline catalogue for the demo and widget tests.
/// Every screen works against this with USE_FAKES=true and no network.
class FakeDishRepository implements DishRepository {
  FakeDishRepository({List<Dish>? seed, this.failWith})
    : _seed = seed ?? dishes;

  final List<Dish> _seed;

  /// Test hook: when set, every call throws this error.
  ApiException? failWith;

  @override
  Future<DishListResult> search(String query) async {
    final error = failWith;
    if (error != null) {
      throw error;
    }
    final q = query.trim().toLowerCase();
    final matches = q.isEmpty
        ? List<Dish>.of(_seed)
        : _seed.where((d) => _matches(d, q)).toList();
    matches.sort((a, b) => a.title.compareTo(b.title));
    return DishListResult(dishes: matches, query: query);
  }

  @override
  Future<Dish?> byId(String id) async {
    final error = failWith;
    if (error != null) {
      throw error;
    }
    for (final dish in _seed) {
      if (dish.id == id) {
        return dish;
      }
    }
    return null;
  }

  bool _matches(Dish dish, String q) =>
      dish.title.toLowerCase().contains(q) ||
      dish.category.toLowerCase().contains(q) ||
      dish.ingredients.any((i) => i.toLowerCase().contains(q));

  static const dishes = [
    Dish(
      id: 'fake-pasta',
      title: 'Tomato pasta',
      category: 'Pasta',
      ingredients: ['pasta', 'tomato', 'garlic', 'olive oil', 'basil'],
      estimatedCostKzt: 1200,
      cookMinutes: 20,
      dietLabels: ['halal', 'vegetarian', 'vegan'],
    ),
    Dish(
      id: 'fake-fried-rice',
      title: 'Chicken fried rice',
      category: 'Rice',
      ingredients: ['rice', 'chicken', 'egg', 'carrot', 'soy sauce'],
      estimatedCostKzt: 1800,
      cookMinutes: 25,
      dietLabels: ['halal'],
    ),
    Dish(
      id: 'fake-lagman',
      title: 'Beef lagman',
      category: 'Noodles',
      ingredients: ['noodles', 'beef', 'bell pepper', 'tomato', 'onion'],
      estimatedCostKzt: 2200,
      cookMinutes: 35,
      dietLabels: ['halal'],
    ),
    Dish(
      id: 'fake-dumplings',
      title: 'Pork dumplings',
      category: 'Dumplings',
      ingredients: ['flour', 'pork', 'cabbage', 'ginger'],
      estimatedCostKzt: 2000,
      cookMinutes: 45,
      dietLabels: ['not-halal', 'not-vegetarian', 'not-vegan'],
    ),
    Dish(
      id: 'fake-tofu',
      title: 'Tofu vegetable stir-fry',
      category: 'Vegetarian',
      ingredients: ['tofu', 'broccoli', 'carrot', 'soy sauce', 'rice'],
      estimatedCostKzt: 1600,
      cookMinutes: 15,
      dietLabels: ['halal', 'vegetarian', 'vegan'],
    ),
    Dish(
      id: 'fake-omelette',
      title: 'Cheese omelette',
      category: 'Breakfast',
      ingredients: ['egg', 'cheese', 'milk', 'butter'],
      estimatedCostKzt: 900,
      cookMinutes: 10,
      dietLabels: ['halal', 'vegetarian'],
    ),
    Dish(
      id: 'fake-peanut-noodles',
      title: 'Peanut noodles',
      category: 'Noodles',
      ingredients: ['noodles', 'peanut butter', 'soy sauce', 'cucumber'],
      estimatedCostKzt: 1400,
      cookMinutes: 15,
      dietLabels: ['halal', 'vegetarian', 'vegan'],
    ),
    Dish(
      id: 'fake-yogurt-bowl',
      title: 'Yogurt berry bowl',
      category: 'Breakfast',
      ingredients: ['yogurt', 'oats', 'banana', 'berries'],
      estimatedCostKzt: 1100,
      cookMinutes: 5,
      dietLabels: ['halal', 'vegetarian'],
    ),
    Dish(
      id: 'fake-salmon-rice',
      title: 'Salmon rice bowl',
      category: 'Rice',
      ingredients: ['salmon', 'rice', 'cucumber', 'soy sauce'],
      estimatedCostKzt: 2800,
      cookMinutes: 25,
      dietLabels: ['halal'],
    ),
    Dish(
      id: 'fake-buckwheat',
      title: 'Buckwheat with mushrooms',
      category: 'Vegetarian',
      ingredients: ['buckwheat', 'mushroom', 'onion', 'carrot'],
      estimatedCostKzt: 1000,
      cookMinutes: 30,
      dietLabels: ['halal', 'vegetarian', 'vegan'],
    ),
  ];
}
