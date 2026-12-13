import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/routes.dart';
import '../../../l10n/app_localizations.dart';
import '../data/dish.dart';
import 'dish_localized_name.dart';
import 'dish_share_text.dart';

class DishDetailScreen extends StatelessWidget {
  const DishDetailScreen({super.key, required this.dish});

  final Dish dish;

  Future<void> _copyAsText(BuildContext context) async {
    final l = AppLocalizations.of(context);
    await Clipboard.setData(ClipboardData(text: dishShareText(l, dish)));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.dishCopied)));
    }
  }

  void _addToPlan(BuildContext context) =>
      Navigator.of(context).pushNamed(Routes.planForm, arguments: dish);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final instructions = dish.instructions;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizedDishTitle(l, dish)),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: l.copyAsText,
            onPressed: () => _copyAsText(context),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () => _addToPlan(context),
            icon: const Icon(Icons.calendar_month_outlined),
            label: Text(l.addToMyPlan),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _DishHeader(dish: dish),
          const SizedBox(height: 16),
          _DishFacts(dish: dish),
          const SizedBox(height: 16),
          if (dish.ingredients.isNotEmpty) ...[
            _SectionTitle(l.ingredientsTitle, Icons.shopping_basket_outlined),
            const SizedBox(height: 8),
            _IngredientList(dish: dish),
            const SizedBox(height: 16),
          ],
          if (instructions != null && instructions.trim().isNotEmpty) ...[
            _SectionTitle(l.howToCook, Icons.soup_kitchen_outlined),
            const SizedBox(height: 8),
            Text(instructions),
            const SizedBox(height: 16),
          ],
          Text(l.dishDisclaimer),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, this.icon);

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
      const SizedBox(width: 8),
      Text(text, style: Theme.of(context).textTheme.titleMedium),
    ],
  );
}

class _DishHeader extends StatelessWidget {
  const _DishHeader({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final url = dish.thumbnailUrl;
    final area = dish.area;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (url != null && url.isNotEmpty) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              url,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox.shrink(),
            ),
          ),
          const SizedBox(height: 16),
        ],
        Text(
          localizedDishTitle(l, dish),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text([localizedDishCategory(l, dish), ?area].join(' · ')),
      ],
    );
  }
}

class _DishFacts extends StatelessWidget {
  const _DishFacts({required this.dish});

  final Dish dish;

  String _cost(AppLocalizations l) {
    final cost = dish.estimatedCostKzt;
    return cost == null ? l.costNotEstimated : l.costAbout(cost);
  }

  String _time(AppLocalizations l) {
    final minutes = dish.cookMinutes;
    return minutes == null ? l.timeNotEstimated : l.timeAbout(minutes);
  }

  String _diet(AppLocalizations l) {
    final labels = <String>[];
    if (dish.looksHalal) {
      labels.add(l.dietHalalByIngredients);
    }
    if (dish.looksVegetarian) {
      labels.add(l.dietVegetarianByIngredients);
    }
    if (dish.looksVegan) {
      labels.add(l.dietVeganByIngredients);
    }
    return labels.isEmpty ? l.dietCheckIngredients : labels.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        Chip(
          avatar: const Icon(Icons.account_balance_wallet_outlined, size: 18),
          label: Text(_cost(l)),
        ),
        Chip(
          avatar: const Icon(Icons.timer_outlined, size: 18),
          label: Text(_time(l)),
        ),
        Chip(
          avatar: const Icon(Icons.eco_outlined, size: 18),
          label: Text(_diet(l)),
        ),
      ],
    );
  }
}

class _IngredientList extends StatelessWidget {
  const _IngredientList({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final ingredient in dish.ingredients) Chip(label: Text(ingredient)),
    ],
  );
}
