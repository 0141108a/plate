import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../data/dish.dart';
import 'dish_localized_name.dart';

class DishTile extends StatelessWidget {
  const DishTile({super.key, required this.dish, required this.onTap});

  final Dish dish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _DishThumb(dish: dish),
            const SizedBox(width: 12),
            Expanded(child: _DishTexts(dish: dish)),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    ),
  );
}

class _DishThumb extends StatelessWidget {
  const _DishThumb({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final url = dish.thumbnailUrl;
    if (url == null || url.isEmpty) {
      return const CircleAvatar(child: Icon(Icons.restaurant_outlined));
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const CircleAvatar(child: Icon(Icons.restaurant_outlined)),
      ),
    );
  }
}

class _DishTexts extends StatelessWidget {
  const _DishTexts({required this.dish});

  final Dish dish;

  String _meta(AppLocalizations l) {
    final parts = <String>[localizedDishCategory(l, dish)];
    final cost = dish.estimatedCostKzt;
    if (cost != null) {
      parts.add(l.costKztShort(cost));
    }
    final minutes = dish.cookMinutes;
    if (minutes != null) {
      parts.add(l.minutesShort(minutes));
    }
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          localizedDishTitle(l, dish),
          style: Theme.of(context).textTheme.titleSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          _meta(l),
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
