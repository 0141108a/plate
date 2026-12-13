import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/routes.dart';
import '../../../core/ui/empty_view.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/error_message.dart';
import '../../../core/ui/error_view.dart';
import '../../../core/ui/info_banner.dart';
import '../../../core/ui/loading_view.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../../dishes/data/dish.dart';
import '../../dishes/state/dish_notifier.dart';
import '../../dishes/ui/dish_localized_name.dart';
import '../../preferences/data/user_preferences.dart';
import '../../preferences/state/preferences_notifier.dart';
import '../data/meal_plan_item.dart';
import '../state/plan_notifier.dart';
import 'plan_item_tile.dart';

/// Weekly plan grouped Mon-Sun. Destructive actions ask first (F7);
/// the join with catalogue dishes is done in PlanNotifier.joinedWith.
class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, PlannedMeal meal) async {
    final l = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.removeFromPlanTitle),
        content: Text(l.removeFromPlanBody(meal.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.delete_outline),
            label: Text(l.removeAction),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<PlanNotifier>().delete(meal.item.id);
    }
  }

  Future<void> _shareWeek(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final notifier = context.read<PlanNotifier>();
    final lines = notifier.items
        .map(
          (i) =>
              '${weekdayShort(l, i.weekday)} ${i.timeLabel} '
              '${mealSlotLabel(l, i.slot)}: '
              '${localizedDishTitleById(l, i.dishId, i.dishTitle)} '
              '(${planStatusLabel(l, i.status)})',
        )
        .join('\n');
    final text = lines.isEmpty
        ? l.shareWeekEmpty
        : '${l.shareWeekHeader}\n$lines\n${l.shareWeekDisclaimer}';
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.weekCopied)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final notifier = context.watch<PlanNotifier>();
    final catalogue = context.watch<DishNotifier>().allDishes;
    final preferences = context.select<PreferencesNotifier, UserPreferences?>(
      (n) => n.preferences,
    );
    final offlineError = notifier.offlineError;
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed(Routes.planForm),
        icon: const Icon(Icons.add),
        label: Text(l.addMeal),
      ),
      body: Column(
        children: [
          if (offlineError != null)
            InfoBanner(
              text: l.showingLastPlan(localizedMessageFor(l, offlineError)),
              onRetry: notifier.load,
            ),
          Expanded(
            child: _PlanBody(
              notifier: notifier,
              catalogue: catalogue,
              preferences: preferences,
              onDelete: (meal) => _confirmDelete(context, meal),
              onShare: () => _shareWeek(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanBody extends StatelessWidget {
  const _PlanBody({
    required this.notifier,
    required this.catalogue,
    required this.preferences,
    required this.onDelete,
    required this.onShare,
  });

  final PlanNotifier notifier;
  final List<Dish> catalogue;
  final UserPreferences? preferences;
  final void Function(PlannedMeal) onDelete;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final error = notifier.error;
    final joined = notifier.joinedWith(catalogue);
    if (notifier.isLoading && notifier.items.isEmpty) {
      return const LoadingView();
    }
    if (error != null && notifier.items.isEmpty) {
      return ErrorView(error: error, onRetry: notifier.load);
    }
    if (joined.isEmpty) {
      return EmptyView(
        message: l.weekPlanEmpty,
        actionLabel: l.addMeal,
        onAction: () => Navigator.of(context).pushNamed(Routes.planForm),
      );
    }
    return _WeekList(
      meals: joined,
      preferences: preferences,
      notifier: notifier,
      onDelete: onDelete,
      onShare: onShare,
    );
  }
}

class _WeekList extends StatelessWidget {
  const _WeekList({
    required this.meals,
    required this.preferences,
    required this.notifier,
    required this.onDelete,
    required this.onShare,
  });

  final List<PlannedMeal> meals;
  final UserPreferences? preferences;
  final PlanNotifier notifier;
  final void Function(PlannedMeal) onDelete;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _WeekSummary(
          notifier: notifier,
          preferences: preferences,
          onShare: onShare,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).pushNamed(Routes.adaptPlan),
          icon: const Icon(Icons.autorenew),
          label: Text(l.adaptPlanButton),
        ),
        const SizedBox(height: 12),
        for (var weekday = 1; weekday <= 7; weekday++)
          _WeekdaySection(
            weekday: weekday,
            meals: meals.where((m) => m.item.weekday == weekday).toList(),
            onDelete: onDelete,
          ),
        const SizedBox(height: 80),
      ],
    );
  }
}

class _WeekSummary extends StatelessWidget {
  const _WeekSummary({
    required this.notifier,
    required this.preferences,
    required this.onShare,
  });

  final PlanNotifier notifier;
  final UserPreferences? preferences;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final prefs = preferences;
    final left = prefs == null ? null : notifier.budgetLeftKzt(prefs);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.weekSummaryTitle(notifier.estimatedWeekCostKzt),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            if (left != null)
              Text(
                left >= 0 ? l.budgetLeftShort(left) : l.budgetOverShort(-left),
              ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: onShare,
                icon: const Icon(Icons.copy),
                label: Text(l.copyWeekAsText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekdaySection extends StatelessWidget {
  const _WeekdaySection({
    required this.weekday,
    required this.meals,
    required this.onDelete,
  });

  final int weekday;
  final List<PlannedMeal> meals;
  final void Function(PlannedMeal) onDelete;

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                weekdayName(l, weekday),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
        ),
        for (final meal in meals)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: PlanItemTile(
              meal: meal,
              onEdit: () =>
                  Navigator.of(context)
                      .pushNamed(Routes.planForm, arguments: meal.item),
              onDelete: () => onDelete(meal),
            ),
          ),
      ],
    );
  }
}
