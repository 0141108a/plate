import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes.dart';
import '../../../core/ui/empty_view.dart';
import '../../../core/ui/error_view.dart';
import '../../../core/ui/loading_view.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../../dishes/data/dish.dart';
import '../../dishes/state/dish_notifier.dart';
import '../../dishes/ui/dish_localized_name.dart';
import '../../preferences/data/user_preferences.dart';
import '../../preferences/state/preferences_notifier.dart';
import '../data/meal_plan_item.dart';
import '../data/recommender.dart';
import '../state/plan_notifier.dart';
import 'plan_item_tile.dart';
import 'reason_labels.dart';

/// Today's plan + ranked suggestions for the student's remaining
/// budget and free minutes. Layout changes at 600 px (F6): one
/// column on phones, plan and suggestions side by side when wide.
class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 600;
      const plan = _TodayPlan();
      const ideas = _TodayIdeas();
      if (!wide) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [plan, const SizedBox(height: 20), ideas],
        );
      }
      return const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: SingleChildScrollView(child: plan)),
          VerticalDivider(width: 1),
          Expanded(child: SingleChildScrollView(child: ideas)),
        ],
      );
    },
  );
}

class _TodayPlan extends StatelessWidget {
  const _TodayPlan();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final notifier = context.watch<PlanNotifier>();
    final catalogue = context.watch<DishNotifier>().allDishes;
    final preferences = context.select<PreferencesNotifier, UserPreferences?>(
      (n) => n.preferences,
    );
    final today = DateTime.now().weekday;
    final joined = notifier
        .joinedWith(catalogue)
        .where((m) => m.item.weekday == today)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.today_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l.todayTitle(weekdayName(l, today)),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(l.todayPlanDisclaimer),
        if (preferences != null) ...[
          const SizedBox(height: 8),
          _BudgetLine(notifier: notifier, preferences: preferences),
        ],
        const SizedBox(height: 12),
        _TodayPlanBody(notifier: notifier, joined: joined),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).pushNamed(Routes.adaptPlan),
          icon: const Icon(Icons.autorenew),
          label: Text(l.adaptTodayButton),
        ),
      ],
    );
  }
}

class _BudgetLine extends StatelessWidget {
  const _BudgetLine({required this.notifier, required this.preferences});

  final PlanNotifier notifier;
  final UserPreferences preferences;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final left = notifier.budgetLeftKzt(preferences);
    final planned = l.budgetPlannedWeek(notifier.estimatedWeekCostKzt);
    final line = left >= 0
        ? '$planned · ${l.budgetLeftInPlan(left)}'
        : l.budgetOverPlan(-left);
    return Row(
      children: [
        const Icon(Icons.account_balance_wallet_outlined, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(line, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}

class _TodayPlanBody extends StatelessWidget {
  const _TodayPlanBody({required this.notifier, required this.joined});

  final PlanNotifier notifier;
  final List<PlannedMeal> joined;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final error = notifier.error;
    if (notifier.isLoading && notifier.items.isEmpty) {
      return const LoadingView();
    }
    if (error != null && notifier.items.isEmpty) {
      return ErrorView(error: error, onRetry: notifier.load);
    }
    if (joined.isEmpty) {
      return EmptyView(
        message: l.nothingPlannedToday,
        actionLabel: l.addMeal,
        onAction: () => Navigator.of(context).pushNamed(Routes.planForm),
      );
    }
    return Column(
      children: [
        for (final meal in joined)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: PlanItemTile(
              meal: meal,
              onEdit: () =>
                  Navigator.of(context)
                      .pushNamed(Routes.planForm, arguments: meal.item),
              onDelete: () => _delete(context, meal),
            ),
          ),
      ],
    );
  }

  Future<void> _delete(BuildContext context, PlannedMeal meal) async {
    final l = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.removeFromPlanTitle),
        content: Text(l.removeFromTodayBody(meal.title)),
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
}

class _TodayIdeas extends StatelessWidget {
  const _TodayIdeas();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final dishNotifier = context.watch<DishNotifier>();
    final preferences = context.select<PreferencesNotifier, UserPreferences?>(
      (n) => n.preferences,
    );
    final ideas = preferences == null
        ? const <Recommendation>[]
        : recommend(
            dishes: dishNotifier.allDishes,
            preferences: preferences,
            limit: 3,
          );
    final dishError = dishNotifier.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.lightbulb_outline,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Text(l.ideasForYou, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 4),
        Text(l.ideasSubtitle),
        const SizedBox(height: 12),
        if (dishNotifier.isLoading && dishNotifier.allDishes.isEmpty)
          const LoadingView()
        else if (dishError != null && dishNotifier.allDishes.isEmpty)
          ErrorView(
            error: dishError,
            onRetry: () => dishNotifier.search(dishNotifier.query),
          )
        else if (ideas.isEmpty)
          EmptyView(message: l.noIdeasFit)
        else
          for (final idea in ideas) _IdeaCard(idea: idea),
      ],
    );
  }
}

class _IdeaCard extends StatelessWidget {
  const _IdeaCard({required this.idea});

  final Recommendation idea;

  Dish get dish => idea.dish;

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
              children: [
                const Icon(Icons.restaurant_outlined, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    localizedDishTitle(l, dish),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(localizedReasons(l, idea.reasons)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.of(context)
                        .pushNamed(Routes.planForm, arguments: dish),
                icon: const Icon(Icons.add),
                label: Text(l.addToPlanShort),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
