import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../../preferences/data/user_preferences.dart';

/// Translates recommender reason codes ("budget:1200", "cook:20",
/// "diet:halal", "tag:Meat", "newIdea") into the current locale.
String localizedReason(AppLocalizations l, String code) {
  final separator = code.indexOf(':');
  final kind = separator < 0 ? code : code.substring(0, separator);
  final value = separator < 0 ? '' : code.substring(separator + 1);
  return switch (kind) {
    'budget' => l.reasonWithinBudget(int.tryParse(value) ?? 0),
    'overBudget' => l.reasonOverBudget(int.tryParse(value) ?? 0),
    'cook' => l.reasonCookTime(int.tryParse(value) ?? 0),
    'diet' => l.reasonFitsDiet(
      dietLabel(
        l,
        Diet.values.firstWhere(
          (d) => d.name == value,
          orElse: () => Diet.unrestricted,
        ),
      ),
    ),
    'tag' => value,
    _ => l.reasonNewIdea,
  };
}

String localizedReasons(AppLocalizations l, List<String> codes) =>
    codes.map((c) => localizedReason(l, c)).join(' · ');
