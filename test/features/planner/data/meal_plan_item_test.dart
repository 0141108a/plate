import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/dishes/data/dish.dart';
import 'package:plate/features/dishes/data/fake_dish_repository.dart';
import 'package:plate/features/planner/data/meal_plan_item.dart';
import 'package:plate/features/planner/data/plan_adapter.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';

const _item = MealPlanItem(
  id: 'p1',
  dishId: 'fake-pasta',
  dishTitle: 'Pasta (snapshot)',
  dishCategory: 'Snapshot',
  weekday: DateTime.wednesday,
  slot: MealSlot.dinner,
  timeLabel: '19:00',
  estimatedCostKzt: 1111,
);

void main() {
  test('plan item survives a JSON round trip with defaults', () {
    final restored = MealPlanItem.fromJson(_item.toJson());
    expect(restored.dishTitle, 'Pasta (snapshot)');
    expect(restored.slot, MealSlot.dinner);
    expect(restored.status, PlanItemStatus.planned);
  });

  test('join prefers the live catalogue dish over the snapshot', () {
    const live = Dish(
      id: 'fake-pasta',
      title: 'Tomato pasta',
      category: 'Pasta',
      estimatedCostKzt: 1200,
    );
    final joined = PlannedMeal.join(_item, live);
    expect(joined.title, 'Tomato pasta');
    expect(joined.estimatedCostKzt, 1200);
  });

  test('join falls back to the stored snapshot offline', () {
    final joined = PlannedMeal.join(_item, null);
    expect(joined.title, 'Pasta (snapshot)');
    expect(joined.estimatedCostKzt, 1111);
  });

  test('busy slot clash is detected from the entered blocks only', () {
    final prefs = const UserPreferences.defaults().copyWith(
      busySlots: const [
        BusySlot(
          weekday: DateTime.wednesday,
          start: '18:00',
          end: '20:00',
          label: 'Evening class',
        ),
      ],
    );
    expect(clashesWithBusySlot(_item, prefs), isTrue);
    expect(
      clashesWithBusySlot(_item, const UserPreferences.defaults()),
      isFalse,
    );
  });

  test('adapter suggests a swap when free minutes are too few', () {
    final prefs = const UserPreferences.defaults().copyWith(maxCookMinutes: 90);
    final suggestions = adaptPlan(
      items: const [_item],
      dishes: FakeDishRepository.dishes,
      preferences: prefs,
      freeMinutesToday: 5,
    );
    // Tomato pasta needs 20 min > 5 free minutes, so a swap is offered
    // and accepting it marks the item swapped (never "eaten").
    expect(suggestions, isNotEmpty);
    final swapped = suggestions.first.item.withReplacement(
      suggestions.first.replacement.dish,
    );
    expect(swapped.status, PlanItemStatus.swapped);
    expect(swapped.weekday, _item.weekday);
    expect(swapped.slot, _item.slot);
  });
}
