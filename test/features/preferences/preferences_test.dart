import 'package:flutter_test/flutter_test.dart';
import 'package:plate/features/preferences/data/preferences_repository.dart';
import 'package:plate/features/preferences/data/user_preferences.dart';
import 'package:plate/features/preferences/state/preferences_notifier.dart';

void main() {
  const original = UserPreferences.defaults();

  test('preferences survive a JSON round trip', () {
    final withSlot = original.copyWith(
      allergies: ['peanut', 'milk'],
      busySlots: const [
        BusySlot(
          weekday: DateTime.wednesday,
          start: '14:00',
          end: '17:00',
          label: 'Lectures',
        ),
      ],
    );
    final restored = UserPreferences.fromJson(withSlot.toJson());
    expect(restored.weeklyBudgetKzt, original.weeklyBudgetKzt);
    expect(restored.allergies, containsAll(['peanut', 'milk']));
    expect(restored.busySlots, hasLength(1));
    expect(restored.busySlots.single.label, 'Lectures');
  });

  test('busy slot overlaps only inside its window', () {
    const slot = BusySlot(
      weekday: DateTime.wednesday,
      start: '14:00',
      end: '17:00',
      label: 'Lectures',
    );
    expect(slot.clashesWith(DateTime.wednesday, 15 * 60, 16 * 60), isTrue);
    expect(slot.clashesWith(DateTime.wednesday, 18 * 60, 19 * 60), isFalse);
    expect(slot.clashesWith(DateTime.thursday, 15 * 60, 16 * 60), isFalse);
  });

  test('invalid times are rejected by isValidTime', () {
    expect(isValidTime('13:00'), isTrue);
    expect(isValidTime('25:00'), isFalse);
    expect(isValidTime('lunch'), isFalse);
  });

  test('notifier saves and reloads preferences', () async {
    final repository = FakePreferencesRepository();
    final notifier = PreferencesNotifier(repository);
    await notifier.load();
    expect(notifier.hasPreferences, isFalse);

    await notifier.save(original.copyWith(weeklyBudgetKzt: 42000));
    expect(notifier.hasPreferences, isTrue);

    final reloaded = PreferencesNotifier(repository);
    await reloaded.load();
    expect(reloaded.preferences?.weeklyBudgetKzt, 42000);
  });
}
