// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PLATE';

  @override
  String get loginHeadline => 'Food that fits student life';

  @override
  String get loginIntro =>
      'Tell PLATE once about your budget, kitchen and week. It suggests dishes and builds a plan around your free time. You decide what to cook — PLATE never claims to know what you ate.';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String requiredField(String label) {
    return '$label is required';
  }

  @override
  String get signIn => 'Sign in';

  @override
  String get loginDemoHint =>
      'Demo mode: sign in with demo / demo. PLATE suggests meals for your budget and schedule — it is not a food diary.';

  @override
  String get onboardingTitleNew => 'Set up PLATE';

  @override
  String get onboardingTitleEdit => 'Edit preferences';

  @override
  String get onboardingIntro =>
      'Set this once. PLATE uses it to suggest dishes that fit your money, kitchen and week.';

  @override
  String get weeklyBudgetLabel => 'Weekly budget (KZT)';

  @override
  String get weeklyBudgetError => 'Enter a weekly budget above zero';

  @override
  String get allergiesLabel => 'Allergies (comma separated, optional)';

  @override
  String get allergiesHint => 'peanut, milk';

  @override
  String get dietPreferenceLabel => 'Diet preference';

  @override
  String get kitchenAccessLabel => 'Kitchen access';

  @override
  String get mealsPerDayLabel => 'Meals per day';

  @override
  String get dietUnrestricted => 'No restrictions';

  @override
  String get dietHalal => 'Halal';

  @override
  String get dietVegetarian => 'Vegetarian';

  @override
  String get dietVegan => 'Vegan';

  @override
  String get kitchenDorm => 'Dorm kitchen';

  @override
  String get kitchenMicrowave => 'Microwave only';

  @override
  String get kitchenCanteen => 'Canteen only';

  @override
  String cookUpTo(int minutes) {
    return 'I can cook for up to $minutes minutes';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get slotBreakfast => 'Breakfast';

  @override
  String get slotLunch => 'Lunch';

  @override
  String get slotDinner => 'Dinner';

  @override
  String get slotSnack => 'Snack';

  @override
  String get timeFormatError => 'Use HH:mm, e.g. 13:00';

  @override
  String get busyBlocksTitle => 'Busy blocks in my week';

  @override
  String get busyBlocksHint =>
      'Lectures and shifts. PLATE only uses these to spot plan clashes — it does not read your calendar.';

  @override
  String get busyWeekdayLabel => 'Weekday';

  @override
  String get busyScreenLabel => 'Label';

  @override
  String get busyFromLabel => 'From';

  @override
  String get busyToLabel => 'To';

  @override
  String get busyAddButton => 'Add busy block';

  @override
  String get busyRemoveTooltip => 'Remove busy block';

  @override
  String get busyDefaultLabel => 'Busy';

  @override
  String get busyTimeError => 'Busy slot times must use HH:mm';

  @override
  String get startWithPlate => 'Start with PLATE';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get weekday1 => 'Monday';

  @override
  String get weekday2 => 'Tuesday';

  @override
  String get weekday3 => 'Wednesday';

  @override
  String get weekday4 => 'Thursday';

  @override
  String get weekday5 => 'Friday';

  @override
  String get weekday6 => 'Saturday';

  @override
  String get weekday7 => 'Sunday';

  @override
  String get weekdayShort1 => 'Mon';

  @override
  String get weekdayShort2 => 'Tue';

  @override
  String get weekdayShort3 => 'Wed';

  @override
  String get weekdayShort4 => 'Thu';

  @override
  String get weekdayShort5 => 'Fri';

  @override
  String get weekdayShort6 => 'Sat';

  @override
  String get weekdayShort7 => 'Sun';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get yourSetup => 'Your setup';

  @override
  String setupBudget(int amount) {
    return 'Weekly budget: $amount KZT';
  }

  @override
  String setupDiet(String diet) {
    return 'Diet: $diet';
  }

  @override
  String setupKitchen(String kitchen) {
    return 'Kitchen: $kitchen';
  }

  @override
  String setupCookLimit(int minutes) {
    return 'Cooking time limit: $minutes min';
  }

  @override
  String setupAllergies(String allergies) {
    return 'Allergies: $allergies';
  }

  @override
  String setupMealTimes(String breakfast, String lunch, String dinner) {
    return 'Meals: $breakfast · $lunch · $dinner';
  }

  @override
  String setupBusyLine(String weekday, String start, String end, String label) {
    return 'Busy $weekday $start–$end ($label)';
  }

  @override
  String get editPreferencesButton => 'Edit budget, diet and schedule';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get aboutPlate => 'About PLATE';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutBody =>
      'Your plan stays on the server. You will need to sign in again.';

  @override
  String get cancel => 'Cancel';

  @override
  String get removeAction => 'Remove';

  @override
  String get removeFromPlanTitle => 'Remove from plan?';

  @override
  String removeFromPlanBody(String title) {
    return '“$title” will be removed from your plan.';
  }

  @override
  String removeFromTodayBody(String title) {
    return '“$title” will be removed from today.';
  }

  @override
  String get aboutBody =>
      'Meal suggestions and a weekly plan for students, by budget, schedule and free time. PLATE does not track what you ate.';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutBuild => 'Build';

  @override
  String get aboutMode => 'Mode';

  @override
  String get modeFakes => 'FAKES (offline demo)';

  @override
  String get modeReal => 'REAL APIs';

  @override
  String get aboutEnvironment => 'Environment';

  @override
  String get aboutCatalogueHost => 'Catalogue host';

  @override
  String get aboutCollectionHost => 'Collection host';

  @override
  String get aboutAuthHost => 'Auth host';

  @override
  String get searchDishesLabel => 'Search dishes';

  @override
  String get searchDishesHint => 'pasta, chicken, …';

  @override
  String get filterAll => 'All';

  @override
  String get filterHalal => 'Halal*';

  @override
  String get filterVegetarian => 'Vegetarian*';

  @override
  String get filterVegan => 'Vegan*';

  @override
  String offlineCopySaved(String age) {
    return 'Offline copy · saved $age';
  }

  @override
  String get ageJustNow => 'just now';

  @override
  String ageMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String ageHours(int hours) {
    return '$hours h ago';
  }

  @override
  String ageDays(int days) {
    return '$days d ago';
  }

  @override
  String get noDishesFilter => 'No dishes match this filter yet.';

  @override
  String noDishesForQuery(String query) {
    return 'Nothing found for “$query”. Try another word.';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get retry => 'Retry';

  @override
  String costKztShort(int amount) {
    return '$amount KZT';
  }

  @override
  String get howToCook => 'How to cook';

  @override
  String get ingredientsTitle => 'Ingredients';

  @override
  String get addToMyPlan => 'Add to my plan';

  @override
  String get copyAsText => 'Copy as text';

  @override
  String get dishCopied => 'Dish copied as text';

  @override
  String get costNotEstimated => 'Cost: not estimated for this dish';

  @override
  String costAbout(int amount) {
    return 'About $amount KZT';
  }

  @override
  String get timeNotEstimated => 'Cooking time: not estimated for this dish';

  @override
  String timeAbout(int minutes) {
    return 'About $minutes min to cook';
  }

  @override
  String get dietCheckIngredients => 'Diet: check ingredients';

  @override
  String get dietHalalByIngredients => 'halal by ingredients';

  @override
  String get dietVegetarianByIngredients => 'vegetarian by ingredients';

  @override
  String get dietVeganByIngredients => 'vegan by ingredients';

  @override
  String get dishDisclaimer =>
      'A suggestion from PLATE, not a record of what you ate. Diet labels are by ingredients — check for your allergies.';

  @override
  String shareDishTitle(String title) {
    return 'PLATE suggestion: $title';
  }

  @override
  String shareCategory(String category) {
    return 'Category: $category';
  }

  @override
  String shareArea(String area) {
    return 'Area: $area';
  }

  @override
  String shareCost(int amount) {
    return 'Estimated cost: $amount KZT';
  }

  @override
  String shareCookTime(int minutes) {
    return 'Cooking time: about $minutes min';
  }

  @override
  String shareIngredients(String ingredients) {
    return 'Ingredients: $ingredients';
  }

  @override
  String get shareDisclaimer =>
      'A suggestion from PLATE, not a food diary entry.';

  @override
  String get errorNoConnection =>
      'No connection. Check your network and try again.';

  @override
  String get errorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get errorNotFound =>
      'We could not find that. It may have been removed.';

  @override
  String errorServer(int status) {
    return 'The server is having problems ($status). Try again in a moment.';
  }

  @override
  String get errorBadResponse => 'The server sent something we could not read.';

  @override
  String get wrongCredentials => 'Wrong username or password';

  @override
  String errorBadRequestFallback(int status) {
    return 'The server rejected the request ($status)';
  }

  @override
  String todayTitle(String weekday) {
    return 'Today · $weekday';
  }

  @override
  String get todayPlanDisclaimer =>
      'Your planned meals. A plan is a suggestion — PLATE does not know what you ate.';

  @override
  String budgetPlannedWeek(int amount) {
    return 'About $amount KZT planned this week';
  }

  @override
  String budgetLeftInPlan(int amount) {
    return '$amount KZT of the weekly budget left in the plan';
  }

  @override
  String budgetOverPlan(int amount) {
    return 'This plan is $amount KZT over your weekly budget';
  }

  @override
  String get nothingPlannedToday => 'Nothing planned for today yet.';

  @override
  String get addMeal => 'Add a meal';

  @override
  String get adaptTodayButton => 'Schedule changed? Adapt today';

  @override
  String get ideasForYou => 'Ideas for you';

  @override
  String get ideasSubtitle => 'Ranked by your budget, diet and cooking time.';

  @override
  String get noIdeasFit => 'No dish fits your preferences yet.';

  @override
  String get addToPlanShort => 'Add to plan';

  @override
  String get statusPlanned => 'Planned';

  @override
  String get statusSwapped => 'Swapped';

  @override
  String get statusDropped => 'Dropped';

  @override
  String get weekPlanEmpty => 'Your week plan is empty.';

  @override
  String showingLastPlan(String error) {
    return 'Showing your last plan. $error';
  }

  @override
  String weekSummaryTitle(int amount) {
    return 'This week: about $amount KZT planned';
  }

  @override
  String budgetLeftShort(int amount) {
    return '$amount KZT of your weekly budget left in the plan';
  }

  @override
  String budgetOverShort(int amount) {
    return 'This plan is $amount KZT over your weekly budget';
  }

  @override
  String get copyWeekAsText => 'Copy week as text';

  @override
  String get weekCopied => 'Week plan copied as text';

  @override
  String get adaptPlanButton => 'My schedule changed — adapt the plan';

  @override
  String get shareWeekEmpty => 'My PLATE plan is empty this week.';

  @override
  String get shareWeekHeader => 'My PLATE plan:';

  @override
  String get shareWeekDisclaimer => 'A plan, not a food diary.';

  @override
  String get editPlannedMealTitle => 'Edit planned meal';

  @override
  String get addToPlanTitle => 'Add to plan';

  @override
  String get mealFieldLabel => 'Meal';

  @override
  String get mealRequiredError => 'Name the meal';

  @override
  String get dayFieldLabel => 'Day';

  @override
  String get mealSlotFieldLabel => 'Meal slot';

  @override
  String get timeFieldLabel => 'Time (HH:mm)';

  @override
  String timeOutsideWindow(String slot) {
    return 'That time is outside the $slot window';
  }

  @override
  String get costOptionalLabel => 'Estimated cost (KZT, optional)';

  @override
  String get costInvalidError => 'Enter a non-negative amount';

  @override
  String get planStatusLabel => 'Plan status';

  @override
  String get noteOptionalLabel => 'Note (optional)';

  @override
  String get planFormDisclaimer =>
      'This only plans the meal. PLATE does not record what you actually ate.';

  @override
  String get saveMeal => 'Save meal';

  @override
  String get couldNotSave => 'Could not save. Try again.';

  @override
  String get adaptTitle => 'Adapt today';

  @override
  String get adaptQuestion =>
      'How much free cooking time do you have left today?';

  @override
  String adaptNothingMessage(int minutes, String weekday) {
    return 'Nothing clashes with your busy blocks or the $minutes minutes you have today, $weekday.';
  }

  @override
  String get setPreferencesFirst => 'Set up your preferences first.';

  @override
  String get browseDishes => 'Browse dishes';

  @override
  String get adaptClashHeading => 'These planned meals clash with your day:';

  @override
  String suggestedInstead(String title) {
    return 'Suggested instead: $title';
  }

  @override
  String get swapToDish => 'Swap to this dish';

  @override
  String swappedToSnackbar(String title) {
    return 'Swapped to $title';
  }

  @override
  String get swapFailed => 'Could not save the swap. Try again.';

  @override
  String reasonWithinBudget(int amount) {
    return 'about $amount KZT, within your per-meal budget';
  }

  @override
  String reasonOverBudget(int amount) {
    return 'about $amount KZT (above your per-meal budget)';
  }

  @override
  String reasonCookTime(int minutes) {
    return 'about $minutes min to cook';
  }

  @override
  String reasonFitsDiet(String diet) {
    return 'fits your $diet preference';
  }

  @override
  String get reasonNewIdea => 'A new idea for this week';

  @override
  String get navToday => 'Today';

  @override
  String get navDishes => 'Dishes';

  @override
  String get navMyPlan => 'My plan';
}
