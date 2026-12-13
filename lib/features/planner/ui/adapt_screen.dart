import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/empty_view.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../../dishes/state/dish_notifier.dart';
import '../../dishes/ui/dish_localized_name.dart';
import '../../preferences/data/user_preferences.dart';
import '../../preferences/state/preferences_notifier.dart';
import '../data/meal_plan_item.dart';
import '../data/plan_adapter.dart';
import '../state/plan_notifier.dart';
import 'reason_labels.dart';

/// "My day changed": the student says how many free minutes are left
/// today; PLATE compares today's plan with the busy blocks entered
/// in setup and suggests swaps. Accepting is always the user's tap —
/// nothing is marked as eaten or auto-applied.
class AdaptScreen extends StatefulWidget {
  const AdaptScreen({super.key});

  @override
  State<AdaptScreen> createState() => _AdaptScreenState();
}

class _AdaptScreenState extends State<AdaptScreen> {
  int _freeMinutes = 30;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.adaptTitle),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.autorenew),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const Icon(Icons.timer_outlined),
              const SizedBox(width: 8),
              Expanded(child: Text(l.adaptQuestion)),
            ],
          ),
          const SizedBox(height: 12),
          _FreeMinutesPicker(
            value: _freeMinutes,
            onChanged: (v) => setState(() => _freeMinutes = v),
          ),
          const SizedBox(height: 20),
          _AdaptResults(freeMinutes: _freeMinutes),
        ],
      ),
    );
  }
}

class _FreeMinutesPicker extends StatelessWidget {
  const _FreeMinutesPicker({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Wrap(
      spacing: 8,
      children: [
        for (final minutes in [10, 15, 30, 45, 60])
          ChoiceChip(
            avatar: const Icon(Icons.timer_outlined, size: 16),
            label: Text(l.minutesShort(minutes)),
            selected: value == minutes,
            onSelected: (_) => onChanged(minutes),
          ),
      ],
    );
  }
}

class _AdaptResults extends StatelessWidget {
  const _AdaptResults({required this.freeMinutes});

  final int freeMinutes;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final preferences = context.select<PreferencesNotifier, UserPreferences?>(
      (n) => n.preferences,
    );
    final plan = context.watch<PlanNotifier>();
    final dishes = context.watch<DishNotifier>().allDishes;
    if (preferences == null) {
      return EmptyView(message: l.setPreferencesFirst);
    }
    final today = DateTime.now().weekday;
    final todayItems = plan
        .itemsForWeekday(today)
        .where((i) => i.status != PlanItemStatus.dropped)
        .toList();
    final suggestions = adaptPlan(
      items: todayItems,
      dishes: dishes,
      preferences: preferences,
      freeMinutesToday: freeMinutes,
    );
    if (suggestions.isEmpty) {
      return EmptyView(
        message: l.adaptNothingMessage(freeMinutes, weekdayName(l, today)),
        actionLabel: l.browseDishes,
        onAction: () => Navigator.of(context).pop(),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.adaptClashHeading,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        for (final suggestion in suggestions)
          _SuggestionCard(suggestion: suggestion),
      ],
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.suggestion});

  final AdaptationSuggestion suggestion;

  Future<void> _accept(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final notifier = context.read<PlanNotifier>();
    final updated = suggestion.item.withReplacement(
      suggestion.replacement.dish,
    );
    final ok = await notifier.update(updated);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l.swappedToSnackbar(
                    localizedDishTitle(l, suggestion.replacement.dish),
                  )
                : l.swapFailed,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final item = suggestion.item;
    final dish = suggestion.replacement.dish;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_outlined, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${localizedDishTitleById(l, item.dishId, item.dishTitle)} '
                    '(${mealSlotLabel(l, item.slot)} ${item.timeLabel})',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(l.suggestedInstead(localizedDishTitle(l, dish))),
            Text(localizedReasons(l, suggestion.replacement.reasons)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: context.watch<PlanNotifier>().isBusy
                    ? null
                    : () => _accept(context),
                icon: const Icon(Icons.swap_horiz),
                label: Text(l.swapToDish),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
