import '../../features/planner/data/meal_plan_item.dart';
import '../../features/preferences/data/user_preferences.dart';
import '../../l10n/app_localizations.dart';

String dietLabel(AppLocalizations l, Diet diet) => switch (diet) {
  Diet.unrestricted => l.dietUnrestricted,
  Diet.halal => l.dietHalal,
  Diet.vegetarian => l.dietVegetarian,
  Diet.vegan => l.dietVegan,
};

String kitchenLabel(AppLocalizations l, KitchenAccess access) =>
    switch (access) {
      KitchenAccess.dormKitchen => l.kitchenDorm,
      KitchenAccess.microwaveOnly => l.kitchenMicrowave,
      KitchenAccess.canteenOnly => l.kitchenCanteen,
    };

String mealSlotLabel(AppLocalizations l, MealSlot slot) => switch (slot) {
  MealSlot.breakfast => l.slotBreakfast,
  MealSlot.lunch => l.slotLunch,
  MealSlot.dinner => l.slotDinner,
  MealSlot.snack => l.slotSnack,
};

String planStatusLabel(AppLocalizations l, PlanItemStatus status) =>
    switch (status) {
      PlanItemStatus.planned => l.statusPlanned,
      PlanItemStatus.swapped => l.statusSwapped,
      PlanItemStatus.dropped => l.statusDropped,
    };
