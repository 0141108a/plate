import '../../../core/api/api_exception.dart';
import 'meal_plan_item.dart';
import 'plan_repository.dart';

/// Deterministic in-memory plan for USE_FAKES demos and tests.
/// Default seeds are anchored to today's weekday so the Today screen
/// has content whenever it is opened.
class FakePlanRepository implements PlanRepository {
  FakePlanRepository({List<MealPlanItem>? seed, this.failWith})
    : _items = List.of(seed ?? defaultSeed());

  final List<MealPlanItem> _items;

  /// Test hook: when set, load() throws this error.
  ApiException? failWith;

  int _counter = 100;

  static List<MealPlanItem> defaultSeed() {
    final today = DateTime.now().weekday;
    int at(int offset) => ((today - 1 + offset) % 7) + 1;
    return [
      MealPlanItem(
        id: 'seed-1',
        dishId: 'fake-omelette',
        dishTitle: 'Cheese omelette',
        dishCategory: 'Breakfast',
        weekday: at(0),
        slot: MealSlot.breakfast,
        timeLabel: '08:00',
        estimatedCostKzt: 900,
      ),
      MealPlanItem(
        id: 'seed-2',
        dishId: 'fake-fried-rice',
        dishTitle: 'Chicken fried rice',
        dishCategory: 'Rice',
        weekday: at(0),
        slot: MealSlot.lunch,
        timeLabel: '13:00',
        estimatedCostKzt: 1800,
      ),
      MealPlanItem(
        id: 'seed-3',
        dishId: 'fake-pasta',
        dishTitle: 'Tomato pasta',
        dishCategory: 'Pasta',
        weekday: at(1),
        slot: MealSlot.dinner,
        timeLabel: '19:00',
        estimatedCostKzt: 1200,
      ),
      MealPlanItem(
        id: 'seed-4',
        dishId: 'fake-dumplings',
        dishTitle: 'Pork dumplings',
        dishCategory: 'Dumplings',
        weekday: at(2),
        slot: MealSlot.dinner,
        timeLabel: '19:00',
        estimatedCostKzt: 2000,
      ),
    ];
  }

  @override
  Future<List<MealPlanItem>> load() async {
    final error = failWith;
    if (error != null) {
      throw error;
    }
    return List.unmodifiable(_items);
  }

  @override
  Future<MealPlanItem> create(MealPlanItem item) async {
    _counter++;
    final created = item.copyWith(id: 'fake-$_counter');
    _items.add(created);
    return created;
  }

  @override
  Future<MealPlanItem> update(MealPlanItem item) async {
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index < 0) {
      throw const NotFoundException();
    }
    _items[index] = item;
    return item;
  }

  @override
  Future<void> delete(String id) async {
    final index = _items.indexWhere((e) => e.id == id);
    if (index < 0) {
      throw const NotFoundException();
    }
    _items.removeAt(index);
  }
}
