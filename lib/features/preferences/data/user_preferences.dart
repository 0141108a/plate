enum Diet { unrestricted, halal, vegetarian, vegan }

enum KitchenAccess { dormKitchen, microwaveOnly, canteenOnly }

/// "HH:mm" -> minutes since midnight, or null when malformed.
int? minutesOf(String time) {
  final parts = time.trim().split(':');
  if (parts.length != 2) {
    return null;
  }
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null || hour > 23 || minute > 59) {
    return null;
  }
  return hour * 60 + minute;
}

bool isValidTime(String time) => minutesOf(time) != null;

/// A recurring weekly busy block, e.g. lectures Wed 14:00-17:00.
/// PLATE uses these to say "this planned meal clashes with your
/// Wednesday" — it never reads a calendar and never infers what
/// the user ate.
class BusySlot {
  const BusySlot({
    required this.weekday,
    required this.start,
    required this.end,
    required this.label,
  });

  /// DateTime.monday .. DateTime.sunday
  final int weekday;
  final String start;
  final String end;
  final String label;

  bool overlaps(int otherStart, int otherEnd) {
    final startMin = minutesOf(start);
    final endMin = minutesOf(end);
    if (startMin == null || endMin == null) {
      return false;
    }
    return otherStart < endMin && startMin < otherEnd;
  }

  bool clashesWith(int weekday, int startMin, int endMin) =>
      this.weekday == weekday && overlaps(startMin, endMin);

  Map<String, Object?> toJson() => {
    'weekday': weekday,
    'start': start,
    'end': end,
    'label': label,
  };

  factory BusySlot.fromJson(Map<String, dynamic> json) => BusySlot(
    weekday: json['weekday'] is num ? (json['weekday'] as num).toInt() : 1,
    start: json['start']?.toString() ?? '09:00',
    end: json['end']?.toString() ?? '10:00',
    label: json['label']?.toString() ?? 'Busy',
  );

  @override
  bool operator ==(Object other) =>
      other is BusySlot &&
      other.weekday == weekday &&
      other.start == start &&
      other.end == end &&
      other.label == label;

  @override
  int get hashCode => Object.hash(weekday, start, end, label);
}

/// Preferences the student sets once. Everything in PLATE (suggestions,
/// plan adaptation, budget left) is derived from this object; there is
/// deliberately no calorie field anywhere in the app.
class UserPreferences {
  const UserPreferences({
    required this.weeklyBudgetKzt,
    required this.diet,
    required this.allergies,
    required this.maxCookMinutes,
    required this.kitchenAccess,
    required this.mealsPerDay,
    required this.breakfastTime,
    required this.lunchTime,
    required this.dinnerTime,
    required this.busySlots,
  });

  const UserPreferences.defaults()
    : weeklyBudgetKzt = 15000,
      diet = Diet.unrestricted,
      allergies = const [],
      maxCookMinutes = 30,
      kitchenAccess = KitchenAccess.dormKitchen,
      mealsPerDay = 3,
      breakfastTime = '08:00',
      lunchTime = '13:00',
      dinnerTime = '19:00',
      busySlots = const [];

  final int weeklyBudgetKzt;
  final Diet diet;

  /// Lowercase ingredient words, e.g. ["peanut", "milk"].
  final List<String> allergies;
  final int maxCookMinutes;
  final KitchenAccess kitchenAccess;
  final int mealsPerDay;
  final String breakfastTime;
  final String lunchTime;
  final String dinnerTime;
  final List<BusySlot> busySlots;

  /// Rough per-dish ceiling used only to rank suggestions.
  double get perMealBudgetKzt => weeklyBudgetKzt / (7 * mealsPerDay);

  String timeForSlotLabel(String slot) => switch (slot) {
    'breakfast' => breakfastTime,
    'lunch' => lunchTime,
    'dinner' => dinnerTime,
    _ => lunchTime,
  };

  UserPreferences copyWith({
    int? weeklyBudgetKzt,
    Diet? diet,
    List<String>? allergies,
    int? maxCookMinutes,
    KitchenAccess? kitchenAccess,
    int? mealsPerDay,
    String? breakfastTime,
    String? lunchTime,
    String? dinnerTime,
    List<BusySlot>? busySlots,
  }) => UserPreferences(
    weeklyBudgetKzt: weeklyBudgetKzt ?? this.weeklyBudgetKzt,
    diet: diet ?? this.diet,
    allergies: allergies ?? this.allergies,
    maxCookMinutes: maxCookMinutes ?? this.maxCookMinutes,
    kitchenAccess: kitchenAccess ?? this.kitchenAccess,
    mealsPerDay: mealsPerDay ?? this.mealsPerDay,
    breakfastTime: breakfastTime ?? this.breakfastTime,
    lunchTime: lunchTime ?? this.lunchTime,
    dinnerTime: dinnerTime ?? this.dinnerTime,
    busySlots: busySlots ?? this.busySlots,
  );

  Map<String, Object?> toJson() => {
    'weeklyBudgetKzt': weeklyBudgetKzt,
    'diet': diet.name,
    'allergies': allergies,
    'maxCookMinutes': maxCookMinutes,
    'kitchenAccess': kitchenAccess.name,
    'mealsPerDay': mealsPerDay,
    'breakfastTime': breakfastTime,
    'lunchTime': lunchTime,
    'dinnerTime': dinnerTime,
    'busySlots': busySlots.map((s) => s.toJson()).toList(),
  };

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    final diet = Diet.values.firstWhere(
      (d) => d.name == json['diet'],
      orElse: () => Diet.unrestricted,
    );
    final kitchen = KitchenAccess.values.firstWhere(
      (k) => k.name == json['kitchenAccess'],
      orElse: () => KitchenAccess.dormKitchen,
    );
    final rawAllergies = json['allergies'];
    final rawSlots = json['busySlots'];
    return UserPreferences(
      weeklyBudgetKzt: json['weeklyBudgetKzt'] is num
          ? (json['weeklyBudgetKzt'] as num).toInt()
          : 15000,
      diet: diet,
      allergies: rawAllergies is List
          ? rawAllergies.map((e) => e.toString()).toList()
          : const [],
      maxCookMinutes: json['maxCookMinutes'] is num
          ? (json['maxCookMinutes'] as num).toInt()
          : 30,
      kitchenAccess: kitchen,
      mealsPerDay: json['mealsPerDay'] is num
          ? (json['mealsPerDay'] as num).toInt()
          : 3,
      breakfastTime: json['breakfastTime']?.toString() ?? '08:00',
      lunchTime: json['lunchTime']?.toString() ?? '13:00',
      dinnerTime: json['dinnerTime']?.toString() ?? '19:00',
      busySlots: rawSlots is List
          ? rawSlots
                .whereType<Map<String, dynamic>>()
                .map(BusySlot.fromJson)
                .toList()
          : const [],
    );
  }
}
