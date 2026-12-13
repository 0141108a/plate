import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/dishes/data/fake_dish_repository.dart';
import 'package:plate/features/dishes/state/dish_notifier.dart';
import 'package:plate/features/planner/data/fake_plan_repository.dart';
import 'package:plate/features/planner/data/meal_plan_item.dart';
import 'package:plate/features/planner/state/plan_notifier.dart';
import 'package:plate/features/planner/ui/plan_screen.dart';
import 'package:plate/features/preferences/data/preferences_repository.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';
import 'package:plate/features/preferences/state/preferences_notifier.dart';
import 'package:plate/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

Future<Widget> _wrap(PlanNotifier plan) async {
  final dishes = DishNotifier(FakeDishRepository());
  await dishes.search('');
  final preferences = PreferencesNotifier(
    FakePreferencesRepository(const UserPreferences.defaults()),
  );
  await preferences.load();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: plan),
      ChangeNotifierProvider.value(value: dishes),
      ChangeNotifierProvider.value(value: preferences),
    ],
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PlanScreen(),
    ),
  );
}

const _seedItem = MealPlanItem(
  id: 'seed-1',
  dishId: 'fake-tofu',
  dishTitle: 'Tofu vegetable stir-fry',
  dishCategory: 'Vegetarian',
  weekday: DateTime.monday,
  slot: MealSlot.lunch,
  timeLabel: '13:00',
  estimatedCostKzt: 1600,
);

void main() {
  testWidgets('plan lists the seeded meal and delete asks first', (
    tester,
  ) async {
    final plan = PlanNotifier(FakePlanRepository(seed: const [_seedItem]));
    await plan.load();
    await tester.pumpWidget(await _wrap(plan));

    expect(find.text('Tofu vegetable stir-fry'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text('Remove from plan?'), findsOneWidget);

    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Tofu vegetable stir-fry'), findsNothing);
    expect(plan.items, isEmpty);
  });

  testWidgets('tile text keeps full width on a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final plan = PlanNotifier(FakePlanRepository(seed: const [_seedItem]));
    await plan.load();
    await tester.pumpWidget(await _wrap(plan));
    await tester.pump();

    final title = tester.renderObject<RenderBox>(
      find.text('Tofu vegetable stir-fry'),
    );
    expect(title.size.width, greaterThan(150));
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty plan offers the add action', (tester) async {
    final plan = PlanNotifier(FakePlanRepository(seed: const []));
    await plan.load();
    await tester.pumpWidget(await _wrap(plan));

    expect(find.text('Your week plan is empty.'), findsOneWidget);
    expect(find.text('Add a meal'), findsWidgets);
  });
}
