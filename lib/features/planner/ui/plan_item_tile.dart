import 'package:flutter/material.dart';

import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../../dishes/ui/dish_localized_name.dart';
import '../data/meal_plan_item.dart';

/// Planned-meal row. The title/subtitle get the full card width and
/// the status chip + actions sit on their own row below: putting
/// them in a ListTile trailing slot squeezes long localized status
/// labels ("Запланировано") into a letter-wide column.
class PlanItemTile extends StatelessWidget {
  const PlanItemTile({
    super.key,
    required this.meal,
    required this.onEdit,
    required this.onDelete,
  });

  final PlannedMeal meal;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  String _subtitle(AppLocalizations l) {
    final item = meal.item;
    final parts = <String>[
      '${mealSlotLabel(l, item.slot)} · ${item.timeLabel}',
    ];
    final cost = meal.estimatedCostKzt;
    if (cost != null) {
      parts.add(l.costAbout(cost));
    }
    if (item.note.isNotEmpty) {
      parts.add(item.note);
    }
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(child: Icon(Icons.restaurant_menu)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedDishTitleById(l, meal.dish.id, meal.title),
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _subtitle(l),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Chip(label: Text(planStatusLabel(l, meal.item.status))),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: l.editPlannedMealTitle,
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l.removeAction,
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
