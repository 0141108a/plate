import 'package:flutter_test/flutter_test.dart';
import 'package:plate/core/api/api_exception.dart';
import 'package:plate/features/planner/data/fake_plan_repository.dart';
import 'package:plate/features/planner/data/meal_plan_item.dart';
import 'package:plate/features/planner/state/plan_notifier.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';

MealPlanItem _item(String id, int? cost, PlanItemStatus status) => MealPlanItem(
  id: id,
  dishId: 'dish-$id',
  dishTitle: 'Meal $id',
  dishCategory: 'Test',
  weekday: DateTime.monday,
  slot: MealSlot.lunch,
  timeLabel: '13:00',
  estimatedCostKzt: cost,
  status: status,
);

void main() {
  test('load publishes items and week cost excludes dropped', () async {
    final notifier = PlanNotifier(
      FakePlanRepository(
        seed: [
          _item('a', 1000, PlanItemStatus.planned),
          _item('b', 500, PlanItemStatus.dropped),
          _item('c', null, PlanItemStatus.swapped),
        ],
      ),
    );
    await notifier.load();
    expect(notifier.items, hasLength(3));
    expect(notifier.estimatedWeekCostKzt, 1000);
    expect(
      notifier.budgetLeftKzt(
        const UserPreferences.defaults().copyWith(weeklyBudgetKzt: 15000),
      ),
      14000,
    );
  });

  test('add, update and delete go through the repository', () async {
    final notifier = PlanNotifier(FakePlanRepository(seed: const []));
    await notifier.load();
    expect(await notifier.add(_item('', 800, PlanItemStatus.planned)), isTrue);
    expect(notifier.items.single.estimatedCostKzt, 800);

    final saved = notifier.items.single;
    expect(
      await notifier.update(saved.copyWith(status: PlanItemStatus.dropped)),
      isTrue,
    );
    expect(notifier.items.single.status, PlanItemStatus.dropped);

    expect(await notifier.delete(saved.id), isTrue);
    expect(notifier.items, isEmpty);
  });

  test('failed refresh keeps the last plan and reports offline', () async {
    final repository = FakePlanRepository(
      seed: [_item('a', 1000, PlanItemStatus.planned)],
    );
    final notifier = PlanNotifier(repository);
    await notifier.load();
    repository.failWith = const ServerException(503);
    await notifier.load();
    expect(notifier.items, hasLength(1));
    expect(notifier.offlineError, isA<ServerException>());
    expect((notifier.offlineError as ServerException).status, 503);
  });
}
