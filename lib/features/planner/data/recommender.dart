import '../../dishes/data/dish.dart';
import '../../preferences/data/user_preferences.dart';

class Recommendation {
  const Recommendation({
    required this.dish,
    required this.score,
    required this.reasons,
  });

  final Dish dish;
  final int score;
  final List<String> reasons;
}

/// Pure ranking of dishes against the student's preferences.
///
/// Hard exclusions (never suggested):
/// - contains an allergen ingredient (case-insensitive substring);
/// - known conflict with the chosen diet (explicit label or the
///   ingredient heuristic, e.g. pork for halal);
/// - known cooking time above the student's limit.
///
/// Unknown cost/time (public API dishes) never excludes a dish and
/// never earns points — it is shown as "not estimated" instead of
/// being invented. No nutrition value is used anywhere.
List<Recommendation> recommend({
  required List<Dish> dishes,
  required UserPreferences preferences,
  int limit = 5,
}) {
  final results = <Recommendation>[];
  for (final dish in dishes) {
    if (_excluded(dish, preferences)) {
      continue;
    }
    var score = 0;
    final reasons = <String>[];

    // Reasons are locale-free codes ("budget:1200", "diet:halal",
    // "tag:Meat"); the UI translates them via reason_labels.dart.
    final cost = dish.estimatedCostKzt;
    if (cost != null && cost <= preferences.perMealBudgetKzt) {
      score += 30;
      reasons.add('budget:$cost');
    } else if (cost != null) {
      reasons.add('overBudget:$cost');
    }

    final minutes = dish.cookMinutes;
    if (minutes != null) {
      score += 20;
      reasons.add('cook:$minutes');
    }

    if (preferences.diet != Diet.unrestricted &&
        _fitsDiet(dish, preferences.diet)) {
      score += 15;
      reasons.add('diet:${preferences.diet.name}');
    } else if (preferences.diet == Diet.unrestricted) {
      score += 5;
    }

    if (dish.tags.isNotEmpty) {
      score += 5;
      reasons.add('tag:${dish.tags.first}');
    }

    results.add(
      Recommendation(
        dish: dish,
        score: score,
        reasons: reasons.isEmpty ? const ['newIdea'] : reasons,
      ),
    );
  }
  results.sort((a, b) {
    final byScore = b.score.compareTo(a.score);
    return byScore != 0 ? byScore : a.dish.title.compareTo(b.dish.title);
  });
  return results.take(limit).toList();
}

bool _excluded(Dish dish, UserPreferences preferences) {
  for (final allergen in preferences.allergies) {
    if (dish.containsIngredient(allergen)) {
      return true;
    }
  }
  if (preferences.diet != Diet.unrestricted &&
      !_fitsDiet(dish, preferences.diet)) {
    return true;
  }
  final minutes = dish.cookMinutes;
  if (minutes != null && minutes > preferences.maxCookMinutes) {
    return true;
  }
  return false;
}

bool _fitsDiet(Dish dish, Diet diet) => switch (diet) {
  Diet.unrestricted => true,
  Diet.halal => dish.dietLabels.contains('halal') || dish.looksHalal,
  Diet.vegetarian =>
    dish.dietLabels.contains('vegetarian') || dish.looksVegetarian,
  Diet.vegan => dish.dietLabels.contains('vegan') || dish.looksVegan,
};
