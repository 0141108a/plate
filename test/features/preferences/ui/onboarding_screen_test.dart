import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/preferences/data/preferences_repository.dart';
import 'package:plate/features/preferences/state/preferences_notifier.dart';
import 'package:plate/features/preferences/ui/onboarding_screen.dart';
import 'package:plate/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

Widget _app() => const MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: OnboardingScreen(),
);

void _tallViewport(WidgetTester tester) {
  // The form is taller than the default 800x600 test surface; give
  // the test a tall phone so the save button is on screen.
  tester.view.physicalSize = const Size(800, 1800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('invalid weekly budget is rejected beside the field', (
    tester,
  ) async {
    _tallViewport(tester);
    final notifier = PreferencesNotifier(FakePreferencesRepository());
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: notifier, child: _app()),
    );

    final budgetField = find.widgetWithText(
      TextFormField,
      'Weekly budget (KZT)',
    );
    await tester.enterText(budgetField, '0');
    final start = find.text('Start with PLATE');
    await tester.ensureVisible(start);
    await tester.pumpAndSettle();
    await tester.tap(start);
    await tester.pump();

    expect(find.text('Enter a weekly budget above zero'), findsOneWidget);
    expect(notifier.hasPreferences, isFalse);
  });

  testWidgets('valid setup saves preferences', (tester) async {
    _tallViewport(tester);
    final notifier = PreferencesNotifier(FakePreferencesRepository());
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: notifier, child: _app()),
    );

    final start = find.text('Start with PLATE');
    await tester.ensureVisible(start);
    await tester.pumpAndSettle();
    await tester.tap(start);
    await tester.pumpAndSettle();

    expect(notifier.hasPreferences, isTrue);
    expect(notifier.preferences?.weeklyBudgetKzt, 15000);
  });
}
