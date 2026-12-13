import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plate/core/api/api_exception.dart';
import 'package:plate/core/storage/in_memory_secure_store.dart';
import 'package:plate/core/ui/error_view.dart';
import 'package:plate/features/auth/data/fake_auth_repository.dart';
import 'package:plate/features/auth/state/auth_notifier.dart';
import 'package:plate/features/auth/ui/login_screen.dart';
import 'package:plate/features/dishes/data/dish.dart';
import 'package:plate/features/dishes/ui/dish_localized_name.dart';
import 'package:plate/features/dishes/ui/dish_share_text.dart';
import 'package:plate/features/preferences/state/settings_notifier.dart';
import 'package:plate/l10n/app_localizations.dart';
import 'package:plate/l10n/app_localizations_ru.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _russianApp(Widget home) => MaterialApp(
  locale: const Locale('ru'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  testWidgets('Russian locale localizes the login screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final auth = AuthNotifier(FakeAuthRepository(InMemorySecureStore()));
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: auth),
          ChangeNotifierProvider.value(value: SettingsNotifier(prefs)),
        ],
        child: _russianApp(const LoginScreen()),
      ),
    );
    await tester.pump();

    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('Еда под студенческую жизнь'), findsOneWidget);
    expect(find.text('Имя пользователя'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);
    expect(find.text('Русский'), findsOneWidget);
  });

  testWidgets('Russian locale localizes server errors', (tester) async {
    await tester.pumpWidget(
      _russianApp(ErrorView(error: const ServerException(503), onRetry: () {})),
    );
    await tester.pump();

    expect(find.textContaining('503'), findsOneWidget);
    expect(find.textContaining('У сервера проблемы'), findsOneWidget);
    expect(find.text('Повторить'), findsOneWidget);
  });

  test('fake catalogue names are Russian in the ru locale', () {
    const fakePasta = Dish(
      id: 'fake-pasta',
      title: 'Tomato pasta',
      category: 'Pasta',
    );
    const apiDish = Dish(
      id: '52772',
      title: 'Teriyaki Chicken',
      category: 'Chicken',
    );
    final ru = AppLocalizationsRu();
    expect(localizedDishTitle(ru, fakePasta), 'Паста с томатами');
    expect(localizedDishCategory(ru, fakePasta), 'Паста');
    // Real API dishes keep their source names.
    expect(localizedDishTitle(ru, apiDish), 'Teriyaki Chicken');
  });

  test('Russian share text frames the dish as a suggestion', () {
    const dish = Dish(
      id: 'fake-pasta',
      title: 'Tomato pasta',
      category: 'Pasta',
      ingredients: ['pasta', 'tomato'],
      estimatedCostKzt: 1200,
      cookMinutes: 20,
    );
    final text = dishShareText(AppLocalizationsRu(), dish);
    expect(text, contains('Предложение PLATE: Паста с томатами'));
    expect(text, contains('1200 KZT'));
    expect(text, contains('не запись в дневнике питания'));
  });
}
