import 'meal_plan_item.dart';

abstract interface class PlanRepository {
  Future<List<MealPlanItem>> load();

  Future<MealPlanItem> create(MealPlanItem item);

  Future<MealPlanItem> update(MealPlanItem item);

  Future<void> delete(String id);
}
