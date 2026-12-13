import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../state/settings_notifier.dart';

/// System / English / Русский segmented control, persisted via
/// SettingsNotifier. Used on the login screen and in Settings.
class LanguagePicker extends StatelessWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final selected =
        context
            .select<SettingsNotifier, Locale?>((s) => s.locale)
            ?.languageCode ??
        'system';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.language_outlined, size: 20),
            const SizedBox(width: 8),
            Text(
              l.languageTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'system', label: Text(l.languageSystem)),
            ButtonSegment(value: 'en', label: Text(l.languageEnglish)),
            ButtonSegment(value: 'ru', label: Text(l.languageRussian)),
          ],
          selected: {selected},
          onSelectionChanged: (selection) {
            if (selection.isEmpty) {
              return;
            }
            final code = selection.first;
            context.read<SettingsNotifier>().setLocale(
              code == 'system' ? null : Locale(code),
            );
          },
        ),
      ],
    );
  }
}
