import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../data/user_preferences.dart';
import '../state/preferences_notifier.dart';

/// One-time setup (and the edit form from Settings). Validators sit
/// beside their fields; the form is a ListView so it survives the
/// keyboard on small phones.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.initial});

  final UserPreferences? initial;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _budget;
  late final TextEditingController _allergies;
  late final TextEditingController _breakfast;
  late final TextEditingController _lunch;
  late final TextEditingController _dinner;
  Diet _diet = Diet.unrestricted;
  KitchenAccess _kitchen = KitchenAccess.dormKitchen;
  int _mealsPerDay = 3;
  double _maxCook = 30;
  List<BusySlot> _busySlots = [];

  @override
  void initState() {
    super.initState();
    final p = widget.initial ?? const UserPreferences.defaults();
    _budget = TextEditingController(text: '${p.weeklyBudgetKzt}');
    _allergies = TextEditingController(text: p.allergies.join(', '));
    _breakfast = TextEditingController(text: p.breakfastTime);
    _lunch = TextEditingController(text: p.lunchTime);
    _dinner = TextEditingController(text: p.dinnerTime);
    _diet = p.diet;
    _kitchen = p.kitchenAccess;
    _mealsPerDay = p.mealsPerDay;
    _maxCook = p.maxCookMinutes.toDouble();
    _busySlots = List.of(p.busySlots);
  }

  @override
  void dispose() {
    _budget.dispose();
    _allergies.dispose();
    _breakfast.dispose();
    _lunch.dispose();
    _dinner.dispose();
    super.dispose();
  }

  List<String> _parseAllergies() => _allergies.text
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toList();

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    final preferences = UserPreferences(
      weeklyBudgetKzt: int.parse(_budget.text.trim()),
      diet: _diet,
      allergies: _parseAllergies(),
      maxCookMinutes: _maxCook.round(),
      kitchenAccess: _kitchen,
      mealsPerDay: _mealsPerDay,
      breakfastTime: _breakfast.text.trim(),
      lunchTime: _lunch.text.trim(),
      dinnerTime: _dinner.text.trim(),
      busySlots: List.unmodifiable(_busySlots),
    );
    await context.read<PreferencesNotifier>().save(preferences);
    if (mounted && widget.initial != null) {
      Navigator.of(context).pop();
    }
    // First launch: the App gate swaps this screen for the home shell
    // as soon as hasPreferences flips — no navigation needed here.
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final busy = context.watch<PreferencesNotifier>().isBusy;
    final editing = widget.initial != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l.onboardingTitleEdit : l.onboardingTitleNew),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l.onboardingIntro),
          const SizedBox(height: 20),
          _OnboardingForm(
            formKey: _formKey,
            budget: _budget,
            allergies: _allergies,
            breakfast: _breakfast,
            lunch: _lunch,
            dinner: _dinner,
            diet: _diet,
            kitchen: _kitchen,
            mealsPerDay: _mealsPerDay,
            maxCook: _maxCook,
            busySlots: _busySlots,
            busy: busy,
            editing: editing,
            onSave: _save,
            onDietKitchenMeals: (diet, kitchen, meals) => setState(() {
              _diet = diet;
              _kitchen = kitchen;
              _mealsPerDay = meals;
            }),
            onCookChanged: (v) => setState(() => _maxCook = v),
            onBusySlotsChanged: (slots) => setState(() => _busySlots = slots),
          ),
        ],
      ),
    );
  }
}

class _OnboardingForm extends StatelessWidget {
  const _OnboardingForm({
    required this.formKey,
    required this.budget,
    required this.allergies,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.diet,
    required this.kitchen,
    required this.mealsPerDay,
    required this.maxCook,
    required this.busySlots,
    required this.busy,
    required this.editing,
    required this.onSave,
    required this.onDietKitchenMeals,
    required this.onCookChanged,
    required this.onBusySlotsChanged,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController budget;
  final TextEditingController allergies;
  final TextEditingController breakfast;
  final TextEditingController lunch;
  final TextEditingController dinner;
  final Diet diet;
  final KitchenAccess kitchen;
  final int mealsPerDay;
  final double maxCook;
  final List<BusySlot> busySlots;
  final bool busy;
  final bool editing;
  final VoidCallback onSave;
  final void Function(Diet, KitchenAccess, int) onDietKitchenMeals;
  final ValueChanged<double> onCookChanged;
  final ValueChanged<List<BusySlot>> onBusySlotsChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _BudgetAllergies(budget: budget, allergies: allergies),
          const SizedBox(height: 16),
          _DietKitchen(
            diet: diet,
            kitchen: kitchen,
            mealsPerDay: mealsPerDay,
            onChanged: onDietKitchenMeals,
          ),
          const SizedBox(height: 16),
          _CookTimeSlider(value: maxCook, onChanged: onCookChanged),
          const SizedBox(height: 16),
          _MealTimes(breakfast: breakfast, lunch: lunch, dinner: dinner),
          const SizedBox(height: 16),
          _BusySlotEditor(slots: busySlots, onChanged: onBusySlotsChanged),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: busy ? null : onSave,
            icon: const Icon(Icons.check_circle_outline),
            label: Text(editing ? l.saveChanges : l.startWithPlate),
          ),
        ],
      ),
    );
  }
}

class _BudgetAllergies extends StatelessWidget {
  const _BudgetAllergies({required this.budget, required this.allergies});

  final TextEditingController budget;
  final TextEditingController allergies;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        TextFormField(
          controller: budget,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: l.weeklyBudgetLabel,
            prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
          ),
          validator: (v) {
            final parsed = int.tryParse((v ?? '').trim());
            if (parsed == null || parsed <= 0) {
              return l.weeklyBudgetError;
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: allergies,
          decoration: InputDecoration(
            labelText: l.allergiesLabel,
            hintText: l.allergiesHint,
            prefixIcon: const Icon(Icons.health_and_safety_outlined),
          ),
        ),
      ],
    );
  }
}

class _DietKitchen extends StatelessWidget {
  const _DietKitchen({
    required this.diet,
    required this.kitchen,
    required this.mealsPerDay,
    required this.onChanged,
  });

  final Diet diet;
  final KitchenAccess kitchen;
  final int mealsPerDay;
  final void Function(Diet, KitchenAccess, int) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        DropdownButtonFormField<Diet>(
          initialValue: diet,
          decoration: InputDecoration(
            labelText: l.dietPreferenceLabel,
            prefixIcon: const Icon(Icons.restaurant_outlined),
          ),
          items: Diet.values
              .map(
                (d) => DropdownMenuItem(value: d, child: Text(dietLabel(l, d))),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) {
              onChanged(v, kitchen, mealsPerDay);
            }
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<KitchenAccess>(
          initialValue: kitchen,
          decoration: InputDecoration(
            labelText: l.kitchenAccessLabel,
            prefixIcon: const Icon(Icons.kitchen_outlined),
          ),
          items: KitchenAccess.values
              .map(
                (k) =>
                    DropdownMenuItem(value: k, child: Text(kitchenLabel(l, k))),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) {
              onChanged(diet, v, mealsPerDay);
            }
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          initialValue: mealsPerDay,
          decoration: InputDecoration(
            labelText: l.mealsPerDayLabel,
            prefixIcon: const Icon(Icons.schedule_outlined),
          ),
          items: [
            2,
            3,
            4,
          ].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
          onChanged: (v) {
            if (v != null) {
              onChanged(diet, kitchen, v);
            }
          },
        ),
      ],
    );
  }
}

class _CookTimeSlider extends StatelessWidget {
  const _CookTimeSlider({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.timer_outlined, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(l.cookUpTo(value.round()))),
          ],
        ),
        Slider(
          value: value,
          min: 5,
          max: 90,
          divisions: 17,
          label: l.minutesShort(value.round()),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _MealTimes extends StatelessWidget {
  const _MealTimes({
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  final TextEditingController breakfast;
  final TextEditingController lunch;
  final TextEditingController dinner;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    String? timeValidator(String? v) =>
        isValidTime(v ?? '') ? null : l.timeFormatError;

    Widget field(String label, TextEditingController c) => Expanded(
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(labelText: label),
        validator: timeValidator,
      ),
    );

    return Row(
      children: [
        field(l.slotBreakfast, breakfast),
        const SizedBox(width: 12),
        field(l.slotLunch, lunch),
        const SizedBox(width: 12),
        field(l.slotDinner, dinner),
      ],
    );
  }
}

class _BusySlotEditor extends StatefulWidget {
  const _BusySlotEditor({required this.slots, required this.onChanged});

  final List<BusySlot> slots;
  final ValueChanged<List<BusySlot>> onChanged;

  @override
  State<_BusySlotEditor> createState() => _BusySlotEditorState();
}

class _BusySlotEditorState extends State<_BusySlotEditor> {
  int _weekday = DateTime.wednesday;
  final _label = TextEditingController(text: 'Lectures');
  final _start = TextEditingController(text: '14:00');
  final _end = TextEditingController(text: '17:00');

  @override
  void dispose() {
    _label.dispose();
    _start.dispose();
    _end.dispose();
    super.dispose();
  }

  void _add() {
    final l = AppLocalizations.of(context);
    if (!isValidTime(_start.text.trim()) || !isValidTime(_end.text.trim())) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.busyTimeError)));
      return;
    }
    widget.onChanged([
      ...widget.slots,
      BusySlot(
        weekday: _weekday,
        start: _start.text.trim(),
        end: _end.text.trim(),
        label: _label.text.trim().isEmpty
            ? l.busyDefaultLabel
            : _label.text.trim(),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(Icons.event_busy_outlined, size: 20),
            const SizedBox(width: 8),
            Text(
              l.busyBlocksTitle,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(l.busyBlocksHint),
        const SizedBox(height: 8),
        ...widget.slots.map(
          (s) => _BusySlotRow(
            slot: s,
            onRemove: () =>
                widget.onChanged(widget.slots.where((e) => e != s).toList()),
          ),
        ),
        const SizedBox(height: 8),
        _BusySlotForm(
          weekday: _weekday,
          label: _label,
          start: _start,
          end: _end,
          onWeekday: (v) => setState(() => _weekday = v),
          onAdd: _add,
        ),
      ],
    );
  }
}

class _BusySlotRow extends StatelessWidget {
  const _BusySlotRow({required this.slot, required this.onRemove});

  final BusySlot slot;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.schedule),
      title: Text('${weekdayName(l, slot.weekday)} ${slot.start}–${slot.end}'),
      subtitle: Text(slot.label),
      trailing: IconButton(
        icon: const Icon(Icons.close),
        tooltip: l.busyRemoveTooltip,
        onPressed: onRemove,
      ),
    );
  }
}

class _BusySlotForm extends StatelessWidget {
  const _BusySlotForm({
    required this.weekday,
    required this.label,
    required this.start,
    required this.end,
    required this.onWeekday,
    required this.onAdd,
  });

  final int weekday;
  final TextEditingController label;
  final TextEditingController start;
  final TextEditingController end;
  final ValueChanged<int> onWeekday;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        DropdownButtonFormField<int>(
          initialValue: weekday,
          decoration: InputDecoration(labelText: l.busyWeekdayLabel),
          items: List.generate(
            7,
            (i) => DropdownMenuItem(
              value: i + 1,
              child: Text(weekdayName(l, i + 1)),
            ),
          ),
          onChanged: (v) {
            if (v != null) {
              onWeekday(v);
            }
          },
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: label,
                decoration: InputDecoration(labelText: l.busyScreenLabel),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: start,
                decoration: InputDecoration(labelText: l.busyFromLabel),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: end,
                decoration: InputDecoration(labelText: l.busyToLabel),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: Text(l.busyAddButton),
        ),
      ],
    );
  }
}
