import '../../dishes/data/dish.dart';
import '../../preferences/data/user_preferences.dart';
import 'meal_plan_item.dart';
import 'recommender.dart';

class AdaptationSuggestion {
  const AdaptationSuggestion({required this.item, required this.replacement});

  final MealPlanItem item;
  final Recommendation replacement;
}

/// True when the planned time falls inside one of the weekday's busy
/// slots. PLATE only compares the plan the user wrote against the
/// busy blocks the user entered — it does not watch the calendar.
bool clashesWithBusySlot(MealPlanItem item, UserPreferences preferences) {
  final start = item.startMinutes;
  if (start == null) {
    return false;
  }
  // A dish is given a nominal 60-minute window from its planned time.
  return preferences.busySlots.any(
    (slot) => slot.clashesWith(item.weekday, start, start + 60),
  );
}

/// For every planned item that clashes with a busy block or needs more
/// cooking time than the free minutes left today, pick the best
/// recommender replacement that is not already in the plan.
List<AdaptationSuggestion> adaptPlan({
  required List<MealPlanItem> items,
  required List<Dish> dishes,
  required UserPreferences preferences,
  required int freeMinutesToday,
}) {
  final plannedDishIds = items.map((i) => i.dishId).toSet();
  final suggestions = <AdaptationSuggestion>[];
  for (final item in items) {
    if (item.status == PlanItemStatus.dropped) {
      continue;
    }
    final needsSwap =
        clashesWithBusySlot(item, preferences) ||
        _tooLong(item, dishes, freeMinutesToday);
    if (!needsSwap) {
      continue;
    }
    final ranked = recommend(
      dishes: dishes.where((d) => !plannedDishIds.contains(d.id)).toList(),
      preferences: preferences,
      limit: 1,
    );
    if (ranked.isNotEmpty) {
      suggestions.add(
        AdaptationSuggestion(item: item, replacement: ranked.first),
      );
    }
  }
  return suggestions;
}

bool _tooLong(MealPlanItem item, List<Dish> dishes, int freeMinutes) {
  for (final dish in dishes) {
    if (dish.id == item.dishId) {
      final minutes = dish.cookMinutes;
      return minutes != null && minutes > freeMinutes;
    }
  }
  return false;
}
