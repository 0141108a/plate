/// A catalogue dish. There is intentionally no calorie/nutrition field:
/// PLATE suggests meals, it does not track what the user ate.
///
/// Cost and cooking time are nullable because TheMealDB does not publish
/// them. The fake catalogue carries estimates for the offline demo;
/// unknown values are shown as "not estimated", never invented.
class Dish {
  const Dish({
    required this.id,
    required this.title,
    required this.category,
    this.area,
    this.thumbnailUrl,
    this.instructions,
    this.ingredients = const [],
    this.tags = const [],
    this.estimatedCostKzt,
    this.cookMinutes,
    this.dietLabels = const [],
  });

  final String id;
  final String title;
  final String category;
  final String? area;
  final String? thumbnailUrl;
  final String? instructions;
  final List<String> ingredients;
  final List<String> tags;

  /// Student-budget estimate in tenge. Null = unknown (public API).
  final int? estimatedCostKzt;
  final int? cookMinutes;

  /// Explicit labels from data we control (fake seed), e.g. ["halal"].
  /// Empty for public-API dishes, where only ingredient heuristics apply.
  final List<String> dietLabels;

  bool containsIngredient(String needle) {
    final n = needle.trim().toLowerCase();
    if (n.isEmpty) {
      return false;
    }
    return ingredients.any((i) => i.toLowerCase().contains(n));
  }

  static const _porkWords = [
    'pork',
    'bacon',
    'ham',
    'lard',
    'prosciutto',
    'salami',
    'pepperoni',
  ];
  static const _alcoholWords = ['wine', 'beer', 'vodka', 'whiskey', 'rum'];
  static const _meatWords = [
    'beef',
    'chicken',
    'lamb',
    'turkey',
    'duck',
    'veal',
    'mince',
    'meat',
    'sausage',
    'prawn',
    'shrimp',
    'tuna',
    'salmon',
    'cod',
    'fish',
    'seafood',
    'anchovy',
  ];
  static const _animalWords = [
    'egg',
    'milk',
    'cheese',
    'butter',
    'cream',
    'yogurt',
    'yoghurt',
    'honey',
    'gelatin',
  ];

  bool _containsAny(List<String> words) => words.any(containsIngredient);

  /// Ingredient heuristics only — always shown to the user as
  /// "by ingredients", never as a guarantee.
  bool get looksHalal =>
      !dietLabels.contains('not-halal') &&
      !_containsAny([..._porkWords, ..._alcoholWords]);

  bool get looksVegetarian =>
      !dietLabels.contains('not-vegetarian') &&
      !_containsAny([..._porkWords, ..._meatWords]);

  bool get looksVegan =>
      looksVegetarian &&
      !dietLabels.contains('not-vegan') &&
      !_containsAny(_animalWords);

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'area': area,
    'thumbnailUrl': thumbnailUrl,
    'instructions': instructions,
    'ingredients': ingredients,
    'tags': tags,
    'estimatedCostKzt': estimatedCostKzt,
    'cookMinutes': cookMinutes,
    'dietLabels': dietLabels,
  };

  factory Dish.fromJson(Map<String, dynamic> json) => Dish(
    id: json['id']?.toString() ?? '',
    title: json['title']?.toString() ?? 'Untitled dish',
    category: json['category']?.toString() ?? 'Other',
    area: json['area']?.toString(),
    thumbnailUrl: json['thumbnailUrl']?.toString(),
    instructions: json['instructions']?.toString(),
    ingredients: _stringList(json['ingredients']),
    tags: _stringList(json['tags']),
    estimatedCostKzt: json['estimatedCostKzt'] is num
        ? (json['estimatedCostKzt'] as num).toInt()
        : null,
    cookMinutes: json['cookMinutes'] is num
        ? (json['cookMinutes'] as num).toInt()
        : null,
    dietLabels: _stringList(json['dietLabels']),
  );

  static List<String> _stringList(Object? value) =>
      value is List ? value.map((e) => e.toString()).toList() : const [];

  /// TheMealDB meal object -> Dish. Ingredients live in the numbered
  /// strIngredient1..20 / strMeasure1..20 fields; blanks are skipped.
  /// TheMealDB returns {"meals": null} on no match — callers handle that.
  factory Dish.fromMealDbJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final name = json['strIngredient$i']?.toString().trim() ?? '';
      if (name.isNotEmpty) {
        ingredients.add(name);
      }
    }
    final rawTags = json['strTags']?.toString() ?? '';
    return Dish(
      id: json['idMeal']?.toString() ?? '',
      title: json['strMeal']?.toString() ?? 'Untitled dish',
      category: (json['strCategory']?.toString().trim().isNotEmpty ?? false)
          ? json['strCategory'].toString()
          : 'Other',
      area: json['strArea']?.toString(),
      thumbnailUrl: json['strMealThumb']?.toString(),
      instructions: json['strInstructions']?.toString(),
      ingredients: ingredients,
      tags: rawTags.isEmpty
          ? const []
          : rawTags.split(',').map((t) => t.trim()).toList(),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is Dish &&
      other.id == id &&
      other.title == title &&
      other.category == category &&
      other.estimatedCostKzt == estimatedCostKzt &&
      other.cookMinutes == cookMinutes;

  @override
  int get hashCode =>
      Object.hash(id, title, category, estimatedCostKzt, cookMinutes);
}
