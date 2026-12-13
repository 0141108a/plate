import 'package:flutter/material.dart';

import 'features/dishes/ui/dish_list_screen.dart';
import 'features/planner/ui/plan_screen.dart';
import 'features/planner/ui/today_screen.dart';
import 'features/preferences/ui/settings_screen.dart';
import 'l10n/app_localizations.dart';

/// App shell with four destinations. From 700 px the bottom bar
/// becomes a navigation rail (adaptive shell on top of the two
/// LayoutBuilder screens).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const _pages = [
    TodayScreen(),
    DishListScreen(),
    PlanScreen(),
    SettingsScreen(),
  ];

  void _select(int index) => setState(() => _index = index);

  List<String> _titles(AppLocalizations l) => [
    l.navToday,
    l.navDishes,
    l.navMyPlan,
    l.settingsTitle,
  ];

  static const _icons = [
    Icons.today_outlined,
    Icons.restaurant_outlined,
    Icons.calendar_month_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final titles = _titles(l);
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 700;
        final body = IndexedStack(index: _index, children: _pages);
        if (!wide) {
          return Scaffold(
            appBar: AppBar(title: Text(titles[_index])),
            body: body,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _select,
              destinations: [
                for (var i = 0; i < titles.length; i++)
                  NavigationDestination(
                    icon: Icon(_icons[i]),
                    label: titles[i],
                  ),
              ],
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text(titles[_index])),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: _select,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (var i = 0; i < titles.length; i++)
                    NavigationRailDestination(
                      icon: Icon(_icons[i]),
                      label: Text(titles[i]),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: body),
            ],
          ),
        );
      },
    );
  }
}
