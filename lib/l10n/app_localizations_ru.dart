// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'PLATE';

  @override
  String get loginHeadline => 'Еда под студенческую жизнь';

  @override
  String get loginIntro =>
      'Один раз расскажи PLATE о своём бюджете, кухне и расписании. Приложение будет предлагать блюда и составлять план под твоё свободное время. Готовишь ты сам — PLATE никогда не утверждает, что знает, что ты ел.';

  @override
  String get username => 'Имя пользователя';

  @override
  String get password => 'Пароль';

  @override
  String requiredField(String label) {
    return 'Заполните поле «$label»';
  }

  @override
  String get signIn => 'Войти';

  @override
  String get loginDemoHint =>
      'Демо-режим: вход demo / demo. PLATE предлагает блюда под бюджет и расписание — это не дневник питания.';

  @override
  String get onboardingTitleNew => 'Настройка PLATE';

  @override
  String get onboardingTitleEdit => 'Изменить настройки';

  @override
  String get onboardingIntro =>
      'Заполняется один раз. PLATE использует это, чтобы предлагать блюда под твой бюджет, кухню и неделю.';

  @override
  String get weeklyBudgetLabel => 'Бюджет на неделю (KZT)';

  @override
  String get weeklyBudgetError => 'Укажите бюджет на неделю больше нуля';

  @override
  String get allergiesLabel => 'Аллергии (через запятую, необязательно)';

  @override
  String get allergiesHint => 'арахис, молоко';

  @override
  String get dietPreferenceLabel => 'Тип питания';

  @override
  String get kitchenAccessLabel => 'Доступ к кухне';

  @override
  String get mealsPerDayLabel => 'Приёмов пищи в день';

  @override
  String get dietUnrestricted => 'Без ограничений';

  @override
  String get dietHalal => 'Халяль';

  @override
  String get dietVegetarian => 'Вегетарианское';

  @override
  String get dietVegan => 'Веганское';

  @override
  String get kitchenDorm => 'Кухня в общежитии';

  @override
  String get kitchenMicrowave => 'Только микроволновка';

  @override
  String get kitchenCanteen => 'Только столовая';

  @override
  String cookUpTo(int minutes) {
    return 'Я готов(а) готовить до $minutes минут';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get slotBreakfast => 'Завтрак';

  @override
  String get slotLunch => 'Обед';

  @override
  String get slotDinner => 'Ужин';

  @override
  String get slotSnack => 'Перекус';

  @override
  String get timeFormatError => 'Формат HH:mm, например 13:00';

  @override
  String get busyBlocksTitle => 'Занятые блоки в моей неделе';

  @override
  String get busyBlocksHint =>
      'Пары и смены. PLATE использует их только чтобы замечать конфликты плана — календарь он не читает.';

  @override
  String get busyWeekdayLabel => 'День недели';

  @override
  String get busyScreenLabel => 'Название';

  @override
  String get busyFromLabel => 'С';

  @override
  String get busyToLabel => 'До';

  @override
  String get busyAddButton => 'Добавить занятый блок';

  @override
  String get busyRemoveTooltip => 'Удалить занятый блок';

  @override
  String get busyDefaultLabel => 'Занято';

  @override
  String get busyTimeError => 'Время занятого блока — в формате HH:mm';

  @override
  String get startWithPlate => 'Начать с PLATE';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get weekday1 => 'Понедельник';

  @override
  String get weekday2 => 'Вторник';

  @override
  String get weekday3 => 'Среда';

  @override
  String get weekday4 => 'Четверг';

  @override
  String get weekday5 => 'Пятница';

  @override
  String get weekday6 => 'Суббота';

  @override
  String get weekday7 => 'Воскресенье';

  @override
  String get weekdayShort1 => 'Пн';

  @override
  String get weekdayShort2 => 'Вт';

  @override
  String get weekdayShort3 => 'Ср';

  @override
  String get weekdayShort4 => 'Чт';

  @override
  String get weekdayShort5 => 'Пт';

  @override
  String get weekdayShort6 => 'Сб';

  @override
  String get weekdayShort7 => 'Вс';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get yourSetup => 'Твои настройки';

  @override
  String setupBudget(int amount) {
    return 'Бюджет на неделю: $amount KZT';
  }

  @override
  String setupDiet(String diet) {
    return 'Тип питания: $diet';
  }

  @override
  String setupKitchen(String kitchen) {
    return 'Кухня: $kitchen';
  }

  @override
  String setupCookLimit(int minutes) {
    return 'Лимит готовки: $minutes мин';
  }

  @override
  String setupAllergies(String allergies) {
    return 'Аллергии: $allergies';
  }

  @override
  String setupMealTimes(String breakfast, String lunch, String dinner) {
    return 'Приёмы пищи: $breakfast · $lunch · $dinner';
  }

  @override
  String setupBusyLine(String weekday, String start, String end, String label) {
    return 'Занято: $weekday $start–$end ($label)';
  }

  @override
  String get editPreferencesButton => 'Изменить бюджет, питание и расписание';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSystem => 'Авто';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get aboutPlate => 'О PLATE';

  @override
  String get signOut => 'Выйти';

  @override
  String get signOutTitle => 'Выйти?';

  @override
  String get signOutBody =>
      'План останется на сервере. Понадобится войти снова.';

  @override
  String get cancel => 'Отмена';

  @override
  String get removeAction => 'Удалить';

  @override
  String get removeFromPlanTitle => 'Убрать из плана?';

  @override
  String removeFromPlanBody(String title) {
    return '«$title» будет удалено из твоего плана.';
  }

  @override
  String removeFromTodayBody(String title) {
    return '«$title» будет удалено из сегодняшнего дня.';
  }

  @override
  String get aboutBody =>
      'Предложения блюд и план питания на неделю для студентов — с учётом бюджета, расписания и свободного времени. PLATE не записывает, что ты ел.';

  @override
  String get aboutVersion => 'Версия';

  @override
  String get aboutBuild => 'Сборка';

  @override
  String get aboutMode => 'Режим';

  @override
  String get modeFakes => 'FAKES (офлайн-демо)';

  @override
  String get modeReal => 'REAL APIs';

  @override
  String get aboutEnvironment => 'Окружение';

  @override
  String get aboutCatalogueHost => 'Хост каталога';

  @override
  String get aboutCollectionHost => 'Хост коллекции';

  @override
  String get aboutAuthHost => 'Хост авторизации';

  @override
  String get searchDishesLabel => 'Поиск блюд';

  @override
  String get searchDishesHint => 'паста, курица, …';

  @override
  String get filterAll => 'Все';

  @override
  String get filterHalal => 'Халяль*';

  @override
  String get filterVegetarian => 'Вегетарианские*';

  @override
  String get filterVegan => 'Веганские*';

  @override
  String offlineCopySaved(String age) {
    return 'Офлайн-копия · сохранено $age';
  }

  @override
  String get ageJustNow => 'только что';

  @override
  String ageMinutes(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String ageHours(int hours) {
    return '$hours ч назад';
  }

  @override
  String ageDays(int days) {
    return '$days дн. назад';
  }

  @override
  String get noDishesFilter => 'По этому фильтру блюд пока нет.';

  @override
  String noDishesForQuery(String query) {
    return 'Ничего не нашлось на «$query». Попробуй другое слово.';
  }

  @override
  String get clearSearch => 'Сбросить поиск';

  @override
  String get retry => 'Повторить';

  @override
  String costKztShort(int amount) {
    return '$amount KZT';
  }

  @override
  String get howToCook => 'Как готовить';

  @override
  String get ingredientsTitle => 'Ингредиенты';

  @override
  String get addToMyPlan => 'Добавить в мой план';

  @override
  String get copyAsText => 'Копировать текстом';

  @override
  String get dishCopied => 'Блюдо скопировано текстом';

  @override
  String get costNotEstimated => 'Стоимость: для этого блюда не оценена';

  @override
  String costAbout(int amount) {
    return 'Около $amount KZT';
  }

  @override
  String get timeNotEstimated => 'Время готовки: для этого блюда не оценено';

  @override
  String timeAbout(int minutes) {
    return 'Готовится около $minutes мин';
  }

  @override
  String get dietCheckIngredients => 'Диета: смотри ингредиенты';

  @override
  String get dietHalalByIngredients => 'халяль по ингредиентам';

  @override
  String get dietVegetarianByIngredients => 'вегетарианское по ингредиентам';

  @override
  String get dietVeganByIngredients => 'веганское по ингредиентам';

  @override
  String get dishDisclaimer =>
      'Предложение от PLATE, а не запись о том, что ты съел. Подписи диеты — по ингредиентам, проверяй на свои аллергии.';

  @override
  String shareDishTitle(String title) {
    return 'Предложение PLATE: $title';
  }

  @override
  String shareCategory(String category) {
    return 'Категория: $category';
  }

  @override
  String shareArea(String area) {
    return 'Кухня мира: $area';
  }

  @override
  String shareCost(int amount) {
    return 'Примерная стоимость: $amount KZT';
  }

  @override
  String shareCookTime(int minutes) {
    return 'Время готовки: около $minutes мин';
  }

  @override
  String shareIngredients(String ingredients) {
    return 'Ингредиенты: $ingredients';
  }

  @override
  String get shareDisclaimer =>
      'Предложение от PLATE, а не запись в дневнике питания.';

  @override
  String get errorNoConnection =>
      'Нет соединения. Проверь сеть и попробуй снова.';

  @override
  String get errorUnauthorized => 'Сессия истекла. Войди снова.';

  @override
  String get errorNotFound => 'Не нашли это. Возможно, удалено.';

  @override
  String errorServer(int status) {
    return 'У сервера проблемы ($status). Попробуй чуть позже.';
  }

  @override
  String get errorBadResponse => 'Сервер прислал что-то нечитаемое.';

  @override
  String get wrongCredentials => 'Неверный логин или пароль';

  @override
  String errorBadRequestFallback(int status) {
    return 'Сервер отклонил запрос ($status)';
  }

  @override
  String todayTitle(String weekday) {
    return 'Сегодня · $weekday';
  }

  @override
  String get todayPlanDisclaimer =>
      'Твои запланированные блюда. План — это предложение, PLATE не знает, что ты ел.';

  @override
  String budgetPlannedWeek(int amount) {
    return 'На эту неделю запланировано около $amount KZT';
  }

  @override
  String budgetLeftInPlan(int amount) {
    return 'в плане осталось $amount KZT из недельного бюджета';
  }

  @override
  String budgetOverPlan(int amount) {
    return 'Этот план превышает недельный бюджет на $amount KZT';
  }

  @override
  String get nothingPlannedToday => 'На сегодня пока ничего не запланировано.';

  @override
  String get addMeal => 'Добавить блюдо';

  @override
  String get adaptTodayButton => 'Расписание изменилось? Адаптировать сегодня';

  @override
  String get ideasForYou => 'Идеи для тебя';

  @override
  String get ideasSubtitle =>
      'Отсортировано по бюджету, типу питания и времени готовки.';

  @override
  String get noIdeasFit => 'Пока нет блюда под твои настройки.';

  @override
  String get addToPlanShort => 'В план';

  @override
  String get statusPlanned => 'Запланировано';

  @override
  String get statusSwapped => 'Заменено';

  @override
  String get statusDropped => 'Снято';

  @override
  String get weekPlanEmpty => 'План на неделю пустой.';

  @override
  String showingLastPlan(String error) {
    return 'Показан последний план. $error';
  }

  @override
  String weekSummaryTitle(int amount) {
    return 'Эта неделя: запланировано около $amount KZT';
  }

  @override
  String budgetLeftShort(int amount) {
    return 'В плане осталось $amount KZT из недельного бюджета';
  }

  @override
  String budgetOverShort(int amount) {
    return 'Этот план превышает недельный бюджет на $amount KZT';
  }

  @override
  String get copyWeekAsText => 'Скопировать неделю текстом';

  @override
  String get weekCopied => 'План недели скопирован текстом';

  @override
  String get adaptPlanButton => 'Моё расписание изменилось — адаптировать план';

  @override
  String get shareWeekEmpty => 'Мой план PLATE на неделю пустой.';

  @override
  String get shareWeekHeader => 'Мой план PLATE:';

  @override
  String get shareWeekDisclaimer => 'План, а не дневник питания.';

  @override
  String get editPlannedMealTitle => 'Изменить запланированное блюдо';

  @override
  String get addToPlanTitle => 'Добавить в план';

  @override
  String get mealFieldLabel => 'Блюдо';

  @override
  String get mealRequiredError => 'Назови блюдо';

  @override
  String get dayFieldLabel => 'День';

  @override
  String get mealSlotFieldLabel => 'Приём пищи';

  @override
  String get timeFieldLabel => 'Время (HH:mm)';

  @override
  String timeOutsideWindow(String slot) {
    return 'Это время вне окна: $slot';
  }

  @override
  String get costOptionalLabel => 'Примерная стоимость (KZT, необязательно)';

  @override
  String get costInvalidError => 'Укажи неотрицательную сумму';

  @override
  String get planStatusLabel => 'Статус плана';

  @override
  String get noteOptionalLabel => 'Заметка (необязательно)';

  @override
  String get planFormDisclaimer =>
      'Это только план блюда. PLATE не записывает, что ты фактически ел.';

  @override
  String get saveMeal => 'Сохранить блюдо';

  @override
  String get couldNotSave => 'Не удалось сохранить. Попробуй снова.';

  @override
  String get adaptTitle => 'Адаптировать сегодня';

  @override
  String get adaptQuestion =>
      'Сколько свободного времени на готовку у тебя осталось сегодня?';

  @override
  String adaptNothingMessage(int minutes, String weekday) {
    return 'Ничего не конфликтует с твоими занятыми блоками и с $minutes минутами сегодня ($weekday).';
  }

  @override
  String get setPreferencesFirst => 'Сначала заполни настройки.';

  @override
  String get browseDishes => 'Смотреть блюда';

  @override
  String get adaptClashHeading =>
      'Эти запланированные блюда конфликтуют с твоим днём:';

  @override
  String suggestedInstead(String title) {
    return 'Предлагаем вместо этого: $title';
  }

  @override
  String get swapToDish => 'Заменить на это блюдо';

  @override
  String swappedToSnackbar(String title) {
    return 'Заменено на $title';
  }

  @override
  String get swapFailed => 'Не удалось сохранить замену. Попробуй снова.';

  @override
  String reasonWithinBudget(int amount) {
    return 'около $amount KZT, вписывается в бюджет на блюдо';
  }

  @override
  String reasonOverBudget(int amount) {
    return 'около $amount KZT (выше бюджета на блюдо)';
  }

  @override
  String reasonCookTime(int minutes) {
    return 'готовится около $minutes мин';
  }

  @override
  String reasonFitsDiet(String diet) {
    return 'подходит под твой тип питания: $diet';
  }

  @override
  String get reasonNewIdea => 'Новая идея на эту неделю';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navDishes => 'Блюда';

  @override
  String get navMyPlan => 'Мой план';
}
