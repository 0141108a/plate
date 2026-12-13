import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plate/app.dart';
import 'package:plate/core/storage/in_memory_secure_store.dart';
import 'package:plate/features/auth/data/fake_auth_repository.dart';
import 'package:plate/features/auth/state/auth_notifier.dart';
import 'package:plate/features/dishes/data/fake_dish_repository.dart';
import 'package:plate/features/dishes/state/dish_notifier.dart';
import 'package:plate/features/planner/data/fake_plan_repository.dart';
import 'package:plate/features/planner/state/plan_notifier.dart';
import 'package:plate/features/preferences/data/preferences_repository.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';
import 'package:plate/features/preferences/state/preferences_notifier.dart';
import 'package:plate/features/preferences/state/settings_notifier.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Widget> _harness({
  required bool signedIn,
  required bool withPreferences,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final auth = AuthNotifier(
    FakeAuthRepository(InMemorySecureStore(signedIn ? 'test-token' : null)),
  );
  final preferences = PreferencesNotifier(
    FakePreferencesRepository(
      withPreferences ? const UserPreferences.defaults() : null,
    ),
  );
  await preferences.load();
  await auth.restore();
  final dishes = DishNotifier(FakeDishRepository());
  await dishes.search('');
  final plan = PlanNotifier(FakePlanRepository());
  await plan.load();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: SettingsNotifier(prefs)),
      ChangeNotifierProvider.value(value: preferences),
      ChangeNotifierProvider.value(value: auth),
      ChangeNotifierProvider.value(value: dishes),
      ChangeNotifierProvider.value(value: plan),
    ],
    child: const App(),
  );
}

void main() {
  testWidgets('signed out users see the login gate', (tester) async {
    await tester.pumpWidget(
      await _harness(signedIn: false, withPreferences: false),
    );
    await tester.pump();
    expect(find.text('PLATE'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Set up PLATE'), findsNothing);
  });

  testWidgets('signed in without preferences sees onboarding', (tester) async {
    await tester.pumpWidget(
      await _harness(signedIn: true, withPreferences: false),
    );
    await tester.pump();
    expect(find.text('Set up PLATE'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);
  });

  testWidgets('signed in with preferences lands on Today', (tester) async {
    await tester.pumpWidget(
      await _harness(signedIn: true, withPreferences: true),
    );
    await tester.pump();
    expect(find.textContaining('Today ·'), findsOneWidget);
    expect(find.text('Ideas for you'), findsOneWidget);
  });
}
