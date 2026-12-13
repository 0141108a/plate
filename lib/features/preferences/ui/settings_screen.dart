import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/state/auth_notifier.dart';
import '../data/user_preferences.dart';
import '../state/preferences_notifier.dart';
import '../state/settings_notifier.dart';
import 'language_picker.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmSignOut(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.signOutTitle),
        content: Text(l.signOutBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.logout),
            label: Text(l.signOut),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<AuthNotifier>().signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final preferences = context.select<PreferencesNotifier, UserPreferences?>(
      (n) => n.preferences,
    );
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Icon(
              Icons.settings_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Text(
              l.settingsTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const LanguagePicker(),
        const SizedBox(height: 16),
        if (preferences != null) _PreferencesSummary(preferences: preferences),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () =>
              Navigator.of(context).pushNamed(Routes.preferencesForm),
          icon: const Icon(Icons.tune),
          label: Text(l.editPreferencesButton),
        ),
        const SizedBox(height: 24),
        const _ThemePicker(),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(l.aboutPlate),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).pushNamed(Routes.about),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _confirmSignOut(context),
          icon: const Icon(Icons.logout),
          label: Text(l.signOut),
        ),
      ],
    );
  }
}

class _PreferencesSummary extends StatelessWidget {
  const _PreferencesSummary({required this.preferences});

  final UserPreferences preferences;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.person_outline, size: 20),
                const SizedBox(width: 8),
                Text(
                  l.yourSetup,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(l.setupBudget(preferences.weeklyBudgetKzt)),
            Text(l.setupDiet(dietLabel(l, preferences.diet))),
            Text(l.setupKitchen(kitchenLabel(l, preferences.kitchenAccess))),
            Text(l.setupCookLimit(preferences.maxCookMinutes)),
            if (preferences.allergies.isNotEmpty)
              Text(l.setupAllergies(preferences.allergies.join(', '))),
            Text(
              l.setupMealTimes(
                preferences.breakfastTime,
                preferences.lunchTime,
                preferences.dinnerTime,
              ),
            ),
            for (final slot in preferences.busySlots)
              Text(
                l.setupBusyLine(
                  weekdayShort(l, slot.weekday),
                  slot.start,
                  slot.end,
                  slot.label,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ThemePicker extends StatelessWidget {
  const _ThemePicker();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final mode = context.select<SettingsNotifier, ThemeMode>(
      (s) => s.themeMode,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.brightness_6_outlined, size: 20),
            const SizedBox(width: 8),
            Text(l.themeTitle, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 8),
        SegmentedButton<ThemeMode>(
          segments: [
            ButtonSegment(value: ThemeMode.system, label: Text(l.themeSystem)),
            ButtonSegment(value: ThemeMode.light, label: Text(l.themeLight)),
            ButtonSegment(value: ThemeMode.dark, label: Text(l.themeDark)),
          ],
          selected: {mode},
          onSelectionChanged: (selection) {
            if (selection.isNotEmpty) {
              context.read<SettingsNotifier>().setThemeMode(selection.first);
            }
          },
        ),
      ],
    );
  }
}
