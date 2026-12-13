import '../../../l10n/app_localizations.dart';
import '../data/dish.dart';
import 'dish_localized_name.dart';

/// "Copy as text" payload for a dish, in the current locale.
/// Always framed as a suggestion, never as a food-diary entry.
String dishShareText(AppLocalizations l, Dish dish) {
  final buffer = StringBuffer()
    ..writeln(l.shareDishTitle(localizedDishTitle(l, dish)))
    ..writeln(l.shareCategory(localizedDishCategory(l, dish)));
  final area = dish.area;
  if (area != null) {
    buffer.writeln(l.shareArea(area));
  }
  final cost = dish.estimatedCostKzt;
  if (cost != null) {
    buffer.writeln(l.shareCost(cost));
  }
  final minutes = dish.cookMinutes;
  if (minutes != null) {
    buffer.writeln(l.shareCookTime(minutes));
  }
  if (dish.ingredients.isNotEmpty) {
    buffer.writeln(l.shareIngredients(dish.ingredients.join(', ')));
  }
  buffer.writeln(l.shareDisclaimer);
  return buffer.toString().trim();
}
