import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/weekday_label.dart';
import '../../../l10n/app_localizations.dart';
import '../../dishes/data/dish.dart';
import '../../dishes/ui/dish_localized_name.dart';
import '../../preferences/data/user_preferences.dart';
import '../data/meal_plan_item.dart';
import '../state/plan_notifier.dart';

/// Add/edit a planned meal. The time validator depends on the chosen
/// slot: a breakfast at 19:00 is flagged beside the time field.
class PlanFormScreen extends StatefulWidget {
  const PlanFormScreen({super.key, this.dish, this.item});

  /// Preselected from the catalogue detail screen.
  final Dish? dish;

  /// Existing item when editing from the plan list.
  final MealPlanItem? item;

  @override
  State<PlanFormScreen> createState() => _PlanFormScreenState();
}

class _PlanFormScreenState extends State<PlanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _time;
  late final TextEditingController _cost;
  late final TextEditingController _note;
  int _weekday = DateTime.now().weekday;
  MealSlot _slot = MealSlot.lunch;
  PlanItemStatus _status = PlanItemStatus.planned;
  bool _localizedTitle = false;

  bool get _editing => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    final dish = widget.dish;
    _title = TextEditingController(text: item?.dishTitle ?? dish?.title ?? '');
    _time = TextEditingController(text: item?.timeLabel ?? '13:00');
    _cost = TextEditingController(
      text:
          item?.estimatedCostKzt?.toString() ??
          dish?.estimatedCostKzt?.toString() ??
          '',
    );
    _note = TextEditingController(text: item?.note ?? '');
    if (item != null) {
      _weekday = item.weekday;
      _slot = item.slot;
      _status = item.status;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_localizedTitle) {
      return;
    }
    _localizedTitle = true;
    // Prefill in the current locale once localizations are available
    // (initState cannot depend on inherited widgets yet).
    final l = AppLocalizations.of(context);
    final dish = widget.dish;
    if (dish != null) {
      _title.text = localizedDishTitle(l, dish);
    }
    final item = widget.item;
    if (item != null) {
      _title.text = localizedDishTitleById(l, item.dishId, item.dishTitle);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _time.dispose();
    _cost.dispose();
    _note.dispose();
    super.dispose();
  }

  String? _timeValidator(String? value) {
    final l = AppLocalizations.of(context);
    final minutes = minutesOf(value ?? '');
    if (minutes == null) {
      return l.timeFormatError;
    }
    final window = _slot.window;
    // Inclusive end: a window edge like 11:30 is still lunch-adjacent.
    if (minutes < window.start || minutes > window.end) {
      return l.timeOutsideWindow(mealSlotLabel(l, _slot).toLowerCase());
    }
    return null;
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    final dish = widget.dish;
    final existing = widget.item;
    final costText = _cost.text.trim();
    final item = MealPlanItem(
      id: existing?.id ?? '',
      dishId: existing?.dishId ?? dish?.id ?? 'custom-meal',
      dishTitle: _title.text.trim(),
      dishCategory: existing?.dishCategory ?? dish?.category ?? 'My meal',
      thumbnailUrl: existing?.thumbnailUrl ?? dish?.thumbnailUrl,
      weekday: _weekday,
      slot: _slot,
      timeLabel: _time.text.trim(),
      estimatedCostKzt: costText.isEmpty ? null : int.parse(costText),
      note: _note.text.trim(),
      status: _status,
    );
    final notifier = context.read<PlanNotifier>();
    final ok = _editing
        ? await notifier.update(item)
        : await notifier.add(item);
    if (!mounted) {
      return;
    }
    if (ok) {
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.couldNotSave)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final busy = context.watch<PlanNotifier>().isBusy;
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing ? l.editPlannedMealTitle : l.addToPlanTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TitleField(controller: _title),
                const SizedBox(height: 12),
                _DaySlotPickers(
                  weekday: _weekday,
                  slot: _slot,
                  onWeekday: (v) => setState(() => _weekday = v),
                  onSlot: (v) => setState(() => _slot = v),
                ),
                const SizedBox(height: 12),
                _TimeCostFields(
                  time: _time,
                  cost: _cost,
                  timeValidator: _timeValidator,
                ),
                const SizedBox(height: 12),
                _StatusAndNote(
                  status: _status,
                  note: _note,
                  onStatus: (v) => setState(() => _status = v),
                ),
                const SizedBox(height: 16),
                Text(l.planFormDisclaimer),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: busy ? null : _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_editing ? l.saveMeal : l.addMeal),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleField extends StatelessWidget {
  const _TitleField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: l.mealFieldLabel,
        prefixIcon: const Icon(Icons.restaurant_outlined),
      ),
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? l.mealRequiredError : null,
    );
  }
}

class _DaySlotPickers extends StatelessWidget {
  const _DaySlotPickers({
    required this.weekday,
    required this.slot,
    required this.onWeekday,
    required this.onSlot,
  });

  final int weekday;
  final MealSlot slot;
  final ValueChanged<int> onWeekday;
  final ValueChanged<MealSlot> onSlot;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        DropdownButtonFormField<int>(
          initialValue: weekday,
          decoration: InputDecoration(
            labelText: l.dayFieldLabel,
            prefixIcon: const Icon(Icons.calendar_month_outlined),
          ),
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
        const SizedBox(height: 12),
        DropdownButtonFormField<MealSlot>(
          initialValue: slot,
          decoration: InputDecoration(
            labelText: l.mealSlotFieldLabel,
            prefixIcon: const Icon(Icons.schedule_outlined),
          ),
          items: MealSlot.values
              .map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Text(mealSlotLabel(l, s)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) {
              onSlot(v);
            }
          },
        ),
      ],
    );
  }
}

class _TimeCostFields extends StatelessWidget {
  const _TimeCostFields({
    required this.time,
    required this.cost,
    required this.timeValidator,
  });

  final TextEditingController time;
  final TextEditingController cost;
  final String? Function(String?) timeValidator;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: time,
            decoration: InputDecoration(
              labelText: l.timeFieldLabel,
              prefixIcon: const Icon(Icons.access_time_outlined),
            ),
            validator: timeValidator,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextFormField(
            controller: cost,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l.costOptionalLabel,
              prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
            ),
            validator: (v) {
              final text = (v ?? '').trim();
              if (text.isEmpty) {
                return null;
              }
              final parsed = int.tryParse(text);
              return (parsed == null || parsed < 0) ? l.costInvalidError : null;
            },
          ),
        ),
      ],
    );
  }
}

class _StatusAndNote extends StatelessWidget {
  const _StatusAndNote({
    required this.status,
    required this.note,
    required this.onStatus,
  });

  final PlanItemStatus status;
  final TextEditingController note;
  final ValueChanged<PlanItemStatus> onStatus;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        DropdownButtonFormField<PlanItemStatus>(
          initialValue: status,
          decoration: InputDecoration(
            labelText: l.planStatusLabel,
            prefixIcon: const Icon(Icons.flag_outlined),
          ),
          items: PlanItemStatus.values
              .map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Text(planStatusLabel(l, s)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) {
              onStatus(v);
            }
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: note,
          decoration: InputDecoration(
            labelText: l.noteOptionalLabel,
            prefixIcon: const Icon(Icons.note_outlined),
          ),
        ),
      ],
    );
  }
}
