import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plate/core/api/api_exception.dart';
import 'package:plate/features/dishes/data/fake_dish_repository.dart';
import 'package:plate/features/dishes/state/dish_notifier.dart';
import 'package:plate/features/dishes/ui/dish_list_screen.dart';
import 'package:plate/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

Widget _wrap(DishNotifier notifier) => ChangeNotifierProvider.value(
  value: notifier,
  child: const MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: DishListScreen()),
  ),
);

void main() {
  testWidgets('list shows fake dishes and search filters by API query', (
    tester,
  ) async {
    final notifier = DishNotifier(FakeDishRepository());
    await notifier.search('');
    await tester.pumpWidget(_wrap(notifier));

    // Alphabetical grid: Beef lagman is in the first visible row;
    // items further down are built lazily by the grid.
    expect(find.text('Beef lagman'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'pasta');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('Tomato pasta'), findsOneWidget);
    expect(find.text('Beef lagman'), findsNothing);
  });

  testWidgets('server error state shows status and a working Retry', (
    tester,
  ) async {
    final repository = FakeDishRepository(failWith: const ServerException(503));
    final notifier = DishNotifier(repository);
    await notifier.search('');
    await tester.pumpWidget(_wrap(notifier));
    await tester.pump();

    expect(find.textContaining('503'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    repository.failWith = null;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Beef lagman'), findsOneWidget);
  });
}
