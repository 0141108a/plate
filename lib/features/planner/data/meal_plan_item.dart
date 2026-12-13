import '../../dishes/data/dish.dart';
import '../../preferences/data/user_preferences.dart';

enum MealSlot {
  breakfast,
  lunch,
  dinner,
  snack;

  int get nominalStartMinutes => switch (this) {
    MealSlot.breakfast => 7 * 60,
    MealSlot.lunch => 12 * 60,
    MealSlot.dinner => 18 * 60,
    MealSlot.snack => 16 * 60,
  };

  /// Window a time must fall into for the beside-the-field validator.
  ({int start, int end}) get window => switch (this) {
    MealSlot.breakfast => (start: 5 * 60, end: 11 * 60 + 30),
    MealSlot.lunch => (start: 11 * 60, end: 15 * 60 + 30),
    MealSlot.dinner => (start: 17 * 60, end: 21 * 60 + 30),
    MealSlot.snack => (start: 10 * 60, end: 18 * 60),
  };
}

/// What the *user* did with a suggestion. There is deliberately no
/// "eaten" value: PLATE plans, it does not claim to know what was eaten.
enum PlanItemStatus { planned, swapped, dropped }

/// One planned meal on the CRUD backend. Carries a snapshot of the dish
/// (title/category/cost) so the week plan still renders offline and
/// when the catalogue entry is gone; [PlannedMeal.join] prefers the
/// live catalogue dish when one is available.
class MealPlanItem {
  const MealPlanItem({
    required this.id,
    required this.dishId,
    required this.dishTitle,
    required this.dishCategory,
    this.thumbnailUrl,
    required this.weekday,
    required this.slot,
    required this.timeLabel,
    this.estimatedCostKzt,
    this.note = '',
    this.status = PlanItemStatus.planned,
  });

  /// Server id; empty for a not-yet-created item.
  final String id;
  final String dishId;
  final String dishTitle;
  final String dishCategory;
  final String? thumbnailUrl;

  /// DateTime.monday .. DateTime.sunday
  final int weekday;
  final MealSlot slot;
  final String timeLabel;
  final int? estimatedCostKzt;
  final String note;
  final PlanItemStatus status;

  int? get startMinutes => minutesOf(timeLabel);

  MealPlanItem copyWith({
    String? id,
    String? dishId,
    String? dishTitle,
    String? dishCategory,
    String? thumbnailUrl,
    int? weekday,
    MealSlot? slot,
    String? timeLabel,
    int? estimatedCostKzt,
    String? note,
    PlanItemStatus? status,
  }) => MealPlanItem(
    id: id ?? this.id,
    dishId: dishId ?? this.dishId,
    dishTitle: dishTitle ?? this.dishTitle,
    dishCategory: dishCategory ?? this.dishCategory,
    thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    weekday: weekday ?? this.weekday,
    slot: slot ?? this.slot,
    timeLabel: timeLabel ?? this.timeLabel,
    estimatedCostKzt: estimatedCostKzt ?? this.estimatedCostKzt,
    note: note ?? this.note,
    status: status ?? this.status,
  );

  /// Replacement dish accepted from the Adapt screen: same weekday/slot,
  /// new dish snapshot, status becomes `swapped` (a user action).
  MealPlanItem withReplacement(Dish dish) => copyWith(
    dishId: dish.id,
    dishTitle: dish.title,
    dishCategory: dish.category,
    thumbnailUrl: dish.thumbnailUrl,
    estimatedCostKzt: dish.estimatedCostKzt,
    status: PlanItemStatus.swapped,
  );

  Dish toSnapshotDish() => Dish(
    id: dishId,
    title: dishTitle,
    category: dishCategory,
    thumbnailUrl: thumbnailUrl,
    estimatedCostKzt: estimatedCostKzt,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'dishId': dishId,
    'dishTitle': dishTitle,
    'dishCategory': dishCategory,
    'thumbnailUrl': thumbnailUrl,
    'weekday': weekday,
    'slot': slot.name,
    'timeLabel': timeLabel,
    'estimatedCostKzt': estimatedCostKzt,
    'note': note,
    'status': status.name,
  };

  factory MealPlanItem.fromJson(Map<String, dynamic> json) {
    final slot = MealSlot.values.firstWhere(
      (s) => s.name == json['slot'],
      orElse: () => MealSlot.lunch,
    );
    final status = PlanItemStatus.values.firstWhere(
      (s) => s.name == json['status'],
      orElse: () => PlanItemStatus.planned,
    );
    return MealPlanItem(
      id: json['id']?.toString() ?? '',
      dishId: json['dishId']?.toString() ?? '',
      dishTitle: json['dishTitle']?.toString() ?? 'Untitled dish',
      dishCategory: json['dishCategory']?.toString() ?? 'Other',
      thumbnailUrl: json['thumbnailUrl']?.toString(),
      weekday: json['weekday'] is num
          ? (json['weekday'] as num).toInt()
          : DateTime.monday,
      slot: slot,
      timeLabel: json['timeLabel']?.toString() ?? '13:00',
      estimatedCostKzt: json['estimatedCostKzt'] is num
          ? (json['estimatedCostKzt'] as num).toInt()
          : null,
      note: json['note']?.toString() ?? '',
      status: status,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MealPlanItem &&
      other.id == id &&
      other.dishId == dishId &&
      other.weekday == weekday &&
      other.slot == slot &&
      other.timeLabel == timeLabel &&
      other.status == status;

  @override
  int get hashCode => Object.hash(id, dishId, weekday, slot, timeLabel, status);
}

/// The F5 join: a collection item (plan) with its catalogue item (dish)
/// composed in the model. Live catalogue data wins; the snapshot stored
/// on the item is the offline fallback.
class PlannedMeal {
  const PlannedMeal({required this.item, required this.dish});

  factory PlannedMeal.join(MealPlanItem item, Dish? liveDish) =>
      PlannedMeal(item: item, dish: liveDish ?? item.toSnapshotDish());

  final MealPlanItem item;
  final Dish dish;

  String get title => dish.title;
  String get category => dish.category;
  int? get estimatedCostKzt => dish.estimatedCostKzt ?? item.estimatedCostKzt;
}
