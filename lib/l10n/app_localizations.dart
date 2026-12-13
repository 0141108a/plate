import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'PLATE'**
  String get appTitle;

  /// No description provided for @loginHeadline.
  ///
  /// In en, this message translates to:
  /// **'Food that fits student life'**
  String get loginHeadline;

  /// No description provided for @loginIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell PLATE once about your budget, kitchen and week. It suggests dishes and builds a plan around your free time. You decide what to cook — PLATE never claims to know what you ate.'**
  String get loginIntro;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'{label} is required'**
  String requiredField(String label);

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @loginDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: sign in with demo / demo. PLATE suggests meals for your budget and schedule — it is not a food diary.'**
  String get loginDemoHint;

  /// No description provided for @onboardingTitleNew.
  ///
  /// In en, this message translates to:
  /// **'Set up PLATE'**
  String get onboardingTitleNew;

  /// No description provided for @onboardingTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit preferences'**
  String get onboardingTitleEdit;

  /// No description provided for @onboardingIntro.
  ///
  /// In en, this message translates to:
  /// **'Set this once. PLATE uses it to suggest dishes that fit your money, kitchen and week.'**
  String get onboardingIntro;

  /// No description provided for @weeklyBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekly budget (KZT)'**
  String get weeklyBudgetLabel;

  /// No description provided for @weeklyBudgetError.
  ///
  /// In en, this message translates to:
  /// **'Enter a weekly budget above zero'**
  String get weeklyBudgetError;

  /// No description provided for @allergiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Allergies (comma separated, optional)'**
  String get allergiesLabel;

  /// No description provided for @allergiesHint.
  ///
  /// In en, this message translates to:
  /// **'peanut, milk'**
  String get allergiesHint;

  /// No description provided for @dietPreferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Diet preference'**
  String get dietPreferenceLabel;

  /// No description provided for @kitchenAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Kitchen access'**
  String get kitchenAccessLabel;

  /// No description provided for @mealsPerDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Meals per day'**
  String get mealsPerDayLabel;

  /// No description provided for @dietUnrestricted.
  ///
  /// In en, this message translates to:
  /// **'No restrictions'**
  String get dietUnrestricted;

  /// No description provided for @dietHalal.
  ///
  /// In en, this message translates to:
  /// **'Halal'**
  String get dietHalal;

  /// No description provided for @dietVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get dietVegetarian;

  /// No description provided for @dietVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get dietVegan;

  /// No description provided for @kitchenDorm.
  ///
  /// In en, this message translates to:
  /// **'Dorm kitchen'**
  String get kitchenDorm;

  /// No description provided for @kitchenMicrowave.
  ///
  /// In en, this message translates to:
  /// **'Microwave only'**
  String get kitchenMicrowave;

  /// No description provided for @kitchenCanteen.
  ///
  /// In en, this message translates to:
  /// **'Canteen only'**
  String get kitchenCanteen;

  /// No description provided for @cookUpTo.
  ///
  /// In en, this message translates to:
  /// **'I can cook for up to {minutes} minutes'**
  String cookUpTo(int minutes);

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @slotBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get slotBreakfast;

  /// No description provided for @slotLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get slotLunch;

  /// No description provided for @slotDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get slotDinner;

  /// No description provided for @slotSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get slotSnack;

  /// No description provided for @timeFormatError.
  ///
  /// In en, this message translates to:
  /// **'Use HH:mm, e.g. 13:00'**
  String get timeFormatError;

  /// No description provided for @busyBlocksTitle.
  ///
  /// In en, this message translates to:
  /// **'Busy blocks in my week'**
  String get busyBlocksTitle;

  /// No description provided for @busyBlocksHint.
  ///
  /// In en, this message translates to:
  /// **'Lectures and shifts. PLATE only uses these to spot plan clashes — it does not read your calendar.'**
  String get busyBlocksHint;

  /// No description provided for @busyWeekdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekday'**
  String get busyWeekdayLabel;

  /// No description provided for @busyScreenLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get busyScreenLabel;

  /// No description provided for @busyFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get busyFromLabel;

  /// No description provided for @busyToLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get busyToLabel;

  /// No description provided for @busyAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add busy block'**
  String get busyAddButton;

  /// No description provided for @busyRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove busy block'**
  String get busyRemoveTooltip;

  /// No description provided for @busyDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Busy'**
  String get busyDefaultLabel;

  /// No description provided for @busyTimeError.
  ///
  /// In en, this message translates to:
  /// **'Busy slot times must use HH:mm'**
  String get busyTimeError;

  /// No description provided for @startWithPlate.
  ///
  /// In en, this message translates to:
  /// **'Start with PLATE'**
  String get startWithPlate;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @weekday1.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekday1;

  /// No description provided for @weekday2.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekday2;

  /// No description provided for @weekday3.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekday3;

  /// No description provided for @weekday4.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekday4;

  /// No description provided for @weekday5.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekday5;

  /// No description provided for @weekday6.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekday6;

  /// No description provided for @weekday7.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekday7;

  /// No description provided for @weekdayShort1.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayShort1;

  /// No description provided for @weekdayShort2.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayShort2;

  /// No description provided for @weekdayShort3.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayShort3;

  /// No description provided for @weekdayShort4.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayShort4;

  /// No description provided for @weekdayShort5.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayShort5;

  /// No description provided for @weekdayShort6.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdayShort6;

  /// No description provided for @weekdayShort7.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdayShort7;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @yourSetup.
  ///
  /// In en, this message translates to:
  /// **'Your setup'**
  String get yourSetup;

  /// No description provided for @setupBudget.
  ///
  /// In en, this message translates to:
  /// **'Weekly budget: {amount} KZT'**
  String setupBudget(int amount);

  /// No description provided for @setupDiet.
  ///
  /// In en, this message translates to:
  /// **'Diet: {diet}'**
  String setupDiet(String diet);

  /// No description provided for @setupKitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen: {kitchen}'**
  String setupKitchen(String kitchen);

  /// No description provided for @setupCookLimit.
  ///
  /// In en, this message translates to:
  /// **'Cooking time limit: {minutes} min'**
  String setupCookLimit(int minutes);

  /// No description provided for @setupAllergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies: {allergies}'**
  String setupAllergies(String allergies);

  /// No description provided for @setupMealTimes.
  ///
  /// In en, this message translates to:
  /// **'Meals: {breakfast} · {lunch} · {dinner}'**
  String setupMealTimes(String breakfast, String lunch, String dinner);

  /// No description provided for @setupBusyLine.
  ///
  /// In en, this message translates to:
  /// **'Busy {weekday} {start}–{end} ({label})'**
  String setupBusyLine(String weekday, String start, String end, String label);

  /// No description provided for @editPreferencesButton.
  ///
  /// In en, this message translates to:
  /// **'Edit budget, diet and schedule'**
  String get editPreferencesButton;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// No description provided for @aboutPlate.
  ///
  /// In en, this message translates to:
  /// **'About PLATE'**
  String get aboutPlate;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your plan stays on the server. You will need to sign in again.'**
  String get signOutBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @removeAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAction;

  /// No description provided for @removeFromPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from plan?'**
  String get removeFromPlanTitle;

  /// No description provided for @removeFromPlanBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed from your plan.'**
  String removeFromPlanBody(String title);

  /// No description provided for @removeFromTodayBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed from today.'**
  String removeFromTodayBody(String title);

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Meal suggestions and a weekly plan for students, by budget, schedule and free time. PLATE does not track what you ate.'**
  String get aboutBody;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @aboutBuild.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get aboutBuild;

  /// No description provided for @aboutMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get aboutMode;

  /// No description provided for @modeFakes.
  ///
  /// In en, this message translates to:
  /// **'FAKES (offline demo)'**
  String get modeFakes;

  /// No description provided for @modeReal.
  ///
  /// In en, this message translates to:
  /// **'REAL APIs'**
  String get modeReal;

  /// No description provided for @aboutEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get aboutEnvironment;

  /// No description provided for @aboutCatalogueHost.
  ///
  /// In en, this message translates to:
  /// **'Catalogue host'**
  String get aboutCatalogueHost;

  /// No description provided for @aboutCollectionHost.
  ///
  /// In en, this message translates to:
  /// **'Collection host'**
  String get aboutCollectionHost;

  /// No description provided for @aboutAuthHost.
  ///
  /// In en, this message translates to:
  /// **'Auth host'**
  String get aboutAuthHost;

  /// No description provided for @searchDishesLabel.
  ///
  /// In en, this message translates to:
  /// **'Search dishes'**
  String get searchDishesLabel;

  /// No description provided for @searchDishesHint.
  ///
  /// In en, this message translates to:
  /// **'pasta, chicken, …'**
  String get searchDishesHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterHalal.
  ///
  /// In en, this message translates to:
  /// **'Halal*'**
  String get filterHalal;

  /// No description provided for @filterVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian*'**
  String get filterVegetarian;

  /// No description provided for @filterVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan*'**
  String get filterVegan;

  /// No description provided for @offlineCopySaved.
  ///
  /// In en, this message translates to:
  /// **'Offline copy · saved {age}'**
  String offlineCopySaved(String age);

  /// No description provided for @ageJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get ageJustNow;

  /// No description provided for @ageMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String ageMinutes(int minutes);

  /// No description provided for @ageHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h ago'**
  String ageHours(int hours);

  /// No description provided for @ageDays.
  ///
  /// In en, this message translates to:
  /// **'{days} d ago'**
  String ageDays(int days);

  /// No description provided for @noDishesFilter.
  ///
  /// In en, this message translates to:
  /// **'No dishes match this filter yet.'**
  String get noDishesFilter;

  /// No description provided for @noDishesForQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for “{query}”. Try another word.'**
  String noDishesForQuery(String query);

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @costKztShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} KZT'**
  String costKztShort(int amount);

  /// No description provided for @howToCook.
  ///
  /// In en, this message translates to:
  /// **'How to cook'**
  String get howToCook;

  /// No description provided for @ingredientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredientsTitle;

  /// No description provided for @addToMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to my plan'**
  String get addToMyPlan;

  /// No description provided for @copyAsText.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get copyAsText;

  /// No description provided for @dishCopied.
  ///
  /// In en, this message translates to:
  /// **'Dish copied as text'**
  String get dishCopied;

  /// No description provided for @costNotEstimated.
  ///
  /// In en, this message translates to:
  /// **'Cost: not estimated for this dish'**
  String get costNotEstimated;

  /// No description provided for @costAbout.
  ///
  /// In en, this message translates to:
  /// **'About {amount} KZT'**
  String costAbout(int amount);

  /// No description provided for @timeNotEstimated.
  ///
  /// In en, this message translates to:
  /// **'Cooking time: not estimated for this dish'**
  String get timeNotEstimated;

  /// No description provided for @timeAbout.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min to cook'**
  String timeAbout(int minutes);

  /// No description provided for @dietCheckIngredients.
  ///
  /// In en, this message translates to:
  /// **'Diet: check ingredients'**
  String get dietCheckIngredients;

  /// No description provided for @dietHalalByIngredients.
  ///
  /// In en, this message translates to:
  /// **'halal by ingredients'**
  String get dietHalalByIngredients;

  /// No description provided for @dietVegetarianByIngredients.
  ///
  /// In en, this message translates to:
  /// **'vegetarian by ingredients'**
  String get dietVegetarianByIngredients;

  /// No description provided for @dietVeganByIngredients.
  ///
  /// In en, this message translates to:
  /// **'vegan by ingredients'**
  String get dietVeganByIngredients;

  /// No description provided for @dishDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'A suggestion from PLATE, not a record of what you ate. Diet labels are by ingredients — check for your allergies.'**
  String get dishDisclaimer;

  /// No description provided for @shareDishTitle.
  ///
  /// In en, this message translates to:
  /// **'PLATE suggestion: {title}'**
  String shareDishTitle(String title);

  /// No description provided for @shareCategory.
  ///
  /// In en, this message translates to:
  /// **'Category: {category}'**
  String shareCategory(String category);

  /// No description provided for @shareArea.
  ///
  /// In en, this message translates to:
  /// **'Area: {area}'**
  String shareArea(String area);

  /// No description provided for @shareCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost: {amount} KZT'**
  String shareCost(int amount);

  /// No description provided for @shareCookTime.
  ///
  /// In en, this message translates to:
  /// **'Cooking time: about {minutes} min'**
  String shareCookTime(int minutes);

  /// No description provided for @shareIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients: {ingredients}'**
  String shareIngredients(String ingredients);

  /// No description provided for @shareDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'A suggestion from PLATE, not a food diary entry.'**
  String get shareDisclaimer;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your network and try again.'**
  String get errorNoConnection;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find that. It may have been removed.'**
  String get errorNotFound;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server is having problems ({status}). Try again in a moment.'**
  String errorServer(int status);

  /// No description provided for @errorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'The server sent something we could not read.'**
  String get errorBadResponse;

  /// No description provided for @wrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong username or password'**
  String get wrongCredentials;

  /// No description provided for @errorBadRequestFallback.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the request ({status})'**
  String errorBadRequestFallback(int status);

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today · {weekday}'**
  String todayTitle(String weekday);

  /// No description provided for @todayPlanDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Your planned meals. A plan is a suggestion — PLATE does not know what you ate.'**
  String get todayPlanDisclaimer;

  /// No description provided for @budgetPlannedWeek.
  ///
  /// In en, this message translates to:
  /// **'About {amount} KZT planned this week'**
  String budgetPlannedWeek(int amount);

  /// No description provided for @budgetLeftInPlan.
  ///
  /// In en, this message translates to:
  /// **'{amount} KZT of the weekly budget left in the plan'**
  String budgetLeftInPlan(int amount);

  /// No description provided for @budgetOverPlan.
  ///
  /// In en, this message translates to:
  /// **'This plan is {amount} KZT over your weekly budget'**
  String budgetOverPlan(int amount);

  /// No description provided for @nothingPlannedToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned for today yet.'**
  String get nothingPlannedToday;

  /// No description provided for @addMeal.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get addMeal;

  /// No description provided for @adaptTodayButton.
  ///
  /// In en, this message translates to:
  /// **'Schedule changed? Adapt today'**
  String get adaptTodayButton;

  /// No description provided for @ideasForYou.
  ///
  /// In en, this message translates to:
  /// **'Ideas for you'**
  String get ideasForYou;

  /// No description provided for @ideasSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ranked by your budget, diet and cooking time.'**
  String get ideasSubtitle;

  /// No description provided for @noIdeasFit.
  ///
  /// In en, this message translates to:
  /// **'No dish fits your preferences yet.'**
  String get noIdeasFit;

  /// No description provided for @addToPlanShort.
  ///
  /// In en, this message translates to:
  /// **'Add to plan'**
  String get addToPlanShort;

  /// No description provided for @statusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get statusPlanned;

  /// No description provided for @statusSwapped.
  ///
  /// In en, this message translates to:
  /// **'Swapped'**
  String get statusSwapped;

  /// No description provided for @statusDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped'**
  String get statusDropped;

  /// No description provided for @weekPlanEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your week plan is empty.'**
  String get weekPlanEmpty;

  /// No description provided for @showingLastPlan.
  ///
  /// In en, this message translates to:
  /// **'Showing your last plan. {error}'**
  String showingLastPlan(String error);

  /// No description provided for @weekSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'This week: about {amount} KZT planned'**
  String weekSummaryTitle(int amount);

  /// No description provided for @budgetLeftShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} KZT of your weekly budget left in the plan'**
  String budgetLeftShort(int amount);

  /// No description provided for @budgetOverShort.
  ///
  /// In en, this message translates to:
  /// **'This plan is {amount} KZT over your weekly budget'**
  String budgetOverShort(int amount);

  /// No description provided for @copyWeekAsText.
  ///
  /// In en, this message translates to:
  /// **'Copy week as text'**
  String get copyWeekAsText;

  /// No description provided for @weekCopied.
  ///
  /// In en, this message translates to:
  /// **'Week plan copied as text'**
  String get weekCopied;

  /// No description provided for @adaptPlanButton.
  ///
  /// In en, this message translates to:
  /// **'My schedule changed — adapt the plan'**
  String get adaptPlanButton;

  /// No description provided for @shareWeekEmpty.
  ///
  /// In en, this message translates to:
  /// **'My PLATE plan is empty this week.'**
  String get shareWeekEmpty;

  /// No description provided for @shareWeekHeader.
  ///
  /// In en, this message translates to:
  /// **'My PLATE plan:'**
  String get shareWeekHeader;

  /// No description provided for @shareWeekDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'A plan, not a food diary.'**
  String get shareWeekDisclaimer;

  /// No description provided for @editPlannedMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit planned meal'**
  String get editPlannedMealTitle;

  /// No description provided for @addToPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to plan'**
  String get addToPlanTitle;

  /// No description provided for @mealFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get mealFieldLabel;

  /// No description provided for @mealRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Name the meal'**
  String get mealRequiredError;

  /// No description provided for @dayFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get dayFieldLabel;

  /// No description provided for @mealSlotFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal slot'**
  String get mealSlotFieldLabel;

  /// No description provided for @timeFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Time (HH:mm)'**
  String get timeFieldLabel;

  /// No description provided for @timeOutsideWindow.
  ///
  /// In en, this message translates to:
  /// **'That time is outside the {slot} window'**
  String timeOutsideWindow(String slot);

  /// No description provided for @costOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost (KZT, optional)'**
  String get costOptionalLabel;

  /// No description provided for @costInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative amount'**
  String get costInvalidError;

  /// No description provided for @planStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan status'**
  String get planStatusLabel;

  /// No description provided for @noteOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptionalLabel;

  /// No description provided for @planFormDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This only plans the meal. PLATE does not record what you actually ate.'**
  String get planFormDisclaimer;

  /// No description provided for @saveMeal.
  ///
  /// In en, this message translates to:
  /// **'Save meal'**
  String get saveMeal;

  /// No description provided for @couldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get couldNotSave;

  /// No description provided for @adaptTitle.
  ///
  /// In en, this message translates to:
  /// **'Adapt today'**
  String get adaptTitle;

  /// No description provided for @adaptQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much free cooking time do you have left today?'**
  String get adaptQuestion;

  /// No description provided for @adaptNothingMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing clashes with your busy blocks or the {minutes} minutes you have today, {weekday}.'**
  String adaptNothingMessage(int minutes, String weekday);

  /// No description provided for @setPreferencesFirst.
  ///
  /// In en, this message translates to:
  /// **'Set up your preferences first.'**
  String get setPreferencesFirst;

  /// No description provided for @browseDishes.
  ///
  /// In en, this message translates to:
  /// **'Browse dishes'**
  String get browseDishes;

  /// No description provided for @adaptClashHeading.
  ///
  /// In en, this message translates to:
  /// **'These planned meals clash with your day:'**
  String get adaptClashHeading;

  /// No description provided for @suggestedInstead.
  ///
  /// In en, this message translates to:
  /// **'Suggested instead: {title}'**
  String suggestedInstead(String title);

  /// No description provided for @swapToDish.
  ///
  /// In en, this message translates to:
  /// **'Swap to this dish'**
  String get swapToDish;

  /// No description provided for @swappedToSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Swapped to {title}'**
  String swappedToSnackbar(String title);

  /// No description provided for @swapFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the swap. Try again.'**
  String get swapFailed;

  /// No description provided for @reasonWithinBudget.
  ///
  /// In en, this message translates to:
  /// **'about {amount} KZT, within your per-meal budget'**
  String reasonWithinBudget(int amount);

  /// No description provided for @reasonOverBudget.
  ///
  /// In en, this message translates to:
  /// **'about {amount} KZT (above your per-meal budget)'**
  String reasonOverBudget(int amount);

  /// No description provided for @reasonCookTime.
  ///
  /// In en, this message translates to:
  /// **'about {minutes} min to cook'**
  String reasonCookTime(int minutes);

  /// No description provided for @reasonFitsDiet.
  ///
  /// In en, this message translates to:
  /// **'fits your {diet} preference'**
  String reasonFitsDiet(String diet);

  /// No description provided for @reasonNewIdea.
  ///
  /// In en, this message translates to:
  /// **'A new idea for this week'**
  String get reasonNewIdea;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navDishes.
  ///
  /// In en, this message translates to:
  /// **'Dishes'**
  String get navDishes;

  /// No description provided for @navMyPlan.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get navMyPlan;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
