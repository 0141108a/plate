import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes.dart';
import '../../../core/ui/empty_view.dart';
import '../../../core/ui/error_view.dart';
import '../../../core/ui/info_banner.dart';
import '../../../core/ui/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/dish.dart';
import '../state/dish_notifier.dart';
import 'dish_tile.dart';

/// Catalogue list: search-as-you-type against the API's own query
/// (debounced in the notifier), diet filter chips over the returned
/// page, and a two-column grid from 600 px up via LayoutBuilder.
class DishListScreen extends StatelessWidget {
  const DishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final notifier = context.watch<DishNotifier>();
    final cachedAt = notifier.cachedAt;
    return Column(
      children: [
        const _SearchBar(),
        const _DietFilterChips(),
        if (cachedAt != null)
          InfoBanner(
            text: l.offlineCopySaved(_cacheAgeLabel(l, cachedAt)),
            onRetry: () => notifier.search(notifier.query),
          ),
        Expanded(child: _DishBody(notifier: notifier)),
      ],
    );
  }

  /// Cache age without a package ("just now", "5 min ago", ...).
  String _cacheAgeLabel(AppLocalizations l, DateTime savedAt) {
    final age = DateTime.now().difference(savedAt);
    if (age.inMinutes < 1) {
      return l.ageJustNow;
    }
    if (age.inMinutes < 60) {
      return l.ageMinutes(age.inMinutes);
    }
    if (age.inHours < 24) {
      return l.ageHours(age.inHours);
    }
    return l.ageDays(age.inDays);
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        decoration: InputDecoration(
          labelText: l.searchDishesLabel,
          hintText: l.searchDishesHint,
          prefixIcon: const Icon(Icons.search),
          border: const OutlineInputBorder(),
        ),
        onChanged: context.read<DishNotifier>().onQueryChanged,
      ),
    );
  }
}

class _DietFilterChips extends StatelessWidget {
  const _DietFilterChips();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final selected = context.select<DishNotifier, DietFilter>(
      (n) => n.dietFilter,
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (final filter in DietFilter.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(_label(l, filter)),
                selected: selected == filter,
                onSelected: (_) =>
                    context.read<DishNotifier>().setDietFilter(filter),
              ),
            ),
        ],
      ),
    );
  }

  String _label(AppLocalizations l, DietFilter filter) => switch (filter) {
    DietFilter.all => l.filterAll,
    DietFilter.halal => l.filterHalal,
    DietFilter.vegetarian => l.filterVegetarian,
    DietFilter.vegan => l.filterVegan,
  };
}

class _DishBody extends StatelessWidget {
  const _DishBody({required this.notifier});

  final DishNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final error = notifier.error;
    if (notifier.isLoading && notifier.allDishes.isEmpty) {
      return const LoadingView();
    }
    if (error != null && notifier.allDishes.isEmpty) {
      return ErrorView(
        error: error,
        onRetry: () => notifier.search(notifier.query),
      );
    }
    if (notifier.dishes.isEmpty) {
      return EmptyView(
        message: notifier.query.isEmpty
            ? l.noDishesFilter
            : l.noDishesForQuery(notifier.query),
        actionLabel: l.clearSearch,
        onAction: () => notifier
            .search('')
            .then((_) => notifier.setDietFilter(DietFilter.all)),
      );
    }
    return _DishCollection(dishes: notifier.dishes);
  }
}

class _DishCollection extends StatelessWidget {
  const _DishCollection({required this.dishes});

  final List<Dish> dishes;

  void _open(BuildContext context, Dish dish) =>
      Navigator.of(context).pushNamed(Routes.dishDetail, arguments: dish);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 600;
      if (!wide) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: dishes.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: DishTile(
              dish: dishes[index],
              onTap: () => _open(context, dishes[index]),
            ),
          ),
        );
      }
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 2.4,
        ),
        itemCount: dishes.length,
        itemBuilder: (context, index) => DishTile(
          dish: dishes[index],
          onTap: () => _open(context, dishes[index]),
        ),
      );
    },
  );
}
