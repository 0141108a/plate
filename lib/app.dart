import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes.dart';
import 'features/auth/state/auth_notifier.dart';
import 'features/auth/ui/login_screen.dart';
import 'features/dishes/data/dish.dart';
import 'features/dishes/ui/dish_detail_screen.dart';
import 'features/planner/data/meal_plan_item.dart';
import 'features/planner/ui/adapt_screen.dart';
import 'features/planner/ui/plan_form_screen.dart';
import 'features/preferences/state/preferences_notifier.dart';
import 'features/preferences/state/settings_notifier.dart';
import 'features/preferences/ui/about_screen.dart';
import 'features/preferences/ui/onboarding_screen.dart';
import 'home_screen.dart';
import 'l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Select only themeMode/locale so preference edits skip this rebuild.
    final themeMode = context.select<SettingsNotifier, ThemeMode>(
      (s) => s.themeMode,
    );
    final locale = context.select<SettingsNotifier, Locale?>((s) => s.locale);
    const pink = Color(0xFFE91E63);
    final seed = ColorScheme.fromSeed(seedColor: pink);
    return MaterialApp(
      title: 'PLATE',
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: themeMode,
      theme: ThemeData(colorScheme: seed, useMaterial3: true),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const _Root(),
      onGenerateRoute: _route,
    );
  }

  Route<dynamic>? _route(RouteSettings settings) {
    switch (settings.name) {
      case Routes.dishDetail:
        final dish = settings.arguments;
        if (dish is! Dish) {
          return null;
        }
        return MaterialPageRoute<void>(
          builder: (_) => DishDetailScreen(dish: dish),
        );
      case Routes.planForm:
        final arg = settings.arguments;
        return MaterialPageRoute<void>(
          builder: (_) => PlanFormScreen(
            dish: arg is Dish ? arg : null,
            item: arg is MealPlanItem ? arg : null,
          ),
        );
      case Routes.adaptPlan:
        return MaterialPageRoute<void>(builder: (_) => const AdaptScreen());
      case Routes.preferencesForm:
        return MaterialPageRoute<void>(
          builder: (context) => OnboardingScreen(
            initial: context.read<PreferencesNotifier>().preferences,
          ),
        );
      case Routes.about:
        return MaterialPageRoute<void>(builder: (_) => const AboutScreen());
    }
    return null;
  }
}

class _Root extends StatelessWidget {
  const _Root();

  @override
  Widget build(BuildContext context) {
    // Two narrow selects: each gate flip rebuilds only this widget.
    final signedIn = context.select<AuthNotifier, bool>((a) => a.isSignedIn);
    final hasPreferences = context.select<PreferencesNotifier, bool>(
      (n) => n.hasPreferences,
    );
    if (!signedIn) {
      return const LoginScreen();
    }
    if (!hasPreferences) {
      return const OnboardingScreen();
    }
    return const HomeScreen();
  }
}
