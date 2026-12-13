import '../../../l10n/app_localizations.dart';
import '../data/dish.dart';

/// Display names for the deterministic fake catalogue in Russian.
///
/// Real TheMealDB dishes keep their API names (the API serves them
/// in the source language; inventing translations for arbitrary API
/// titles would be wrong). The fake seed is our own data, so it is
/// localized by id — this also covers seeded plan items, whose
/// stored snapshot titles stay in the language they were created in.
String localizedDishTitle(AppLocalizations l, Dish dish) =>
    localizedDishTitleById(l, dish.id, dish.title);

String localizedDishTitleById(
  AppLocalizations l,
  String dishId,
  String fallbackTitle,
) {
  if (l.localeName != 'ru') {
    return fallbackTitle;
  }
  return _ruFakeNames[dishId]?.title ?? fallbackTitle;
}

String localizedDishCategory(AppLocalizations l, Dish dish) {
  if (l.localeName != 'ru') {
    return dish.category;
  }
  return _ruFakeNames[dish.id]?.category ?? dish.category;
}

class _RuFakeName {
  const _RuFakeName(this.title, this.category);

  final String title;
  final String category;
}

const _ruFakeNames = <String, _RuFakeName>{
  'fake-pasta': _RuFakeName('Паста с томатами', 'Паста'),
  'fake-fried-rice': _RuFakeName('Жареный рис с курицей', 'Рис'),
  'fake-lagman': _RuFakeName('Лагман с говядиной', 'Лапша'),
  'fake-dumplings': _RuFakeName('Пельмени со свининой', 'Пельмени'),
  'fake-tofu': _RuFakeName('Тофу с овощами вок', 'Вегетарианское'),
  'fake-omelette': _RuFakeName('Омлет с сыром', 'Завтрак'),
  'fake-peanut-noodles': _RuFakeName('Лапша с арахисовой пастой', 'Лапша'),
  'fake-yogurt-bowl': _RuFakeName('Йогурт с ягодами и овсянкой', 'Завтрак'),
  'fake-salmon-rice': _RuFakeName('Рис с лососем', 'Рис'),
  'fake-buckwheat': _RuFakeName('Гречка с грибами', 'Вегетарианское'),
};
