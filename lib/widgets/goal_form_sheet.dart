import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/const/app_dimensions.dart';
import '../core/models/goal.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/goal_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'sheet_scaffold.dart';

/// Longest goal or checklist-item title the forms accept.
const int goalTitleMaxLength = 60;

/// Opens the add/edit form for a goal.
Future<void> showGoalFormSheet(BuildContext context, {Goal? existing}) {
  return BlurUtils.showBlurredBottomSheet<void>(
    context: context,
    child: GoalFormSheet(existing: existing),
  );
}

String plainAmount(double value) => value <= 0
    ? ''
    : value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(2);

class GoalFormSheet extends StatefulWidget {
  final Goal? existing;

  const GoalFormSheet({super.key, this.existing});

  @override
  State<GoalFormSheet> createState() => _GoalFormSheetState();
}

class _GoalFormSheetState extends State<GoalFormSheet> {
  late final TextEditingController _title;
  late final TextEditingController _note;
  late final TextEditingController _target;
  DateTime? _deadline;
  String? _titleError;
  String? _targetError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final g = widget.existing;
    _title = TextEditingController(text: g?.title ?? '');
    _note = TextEditingController(text: g?.note ?? '');
    _target = TextEditingController(text: plainAmount(g?.targetAmount ?? 0));
    _deadline = g?.deadline;
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    _target.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = _deadline ?? today.add(const Duration(days: 30));
    final picked = await showDatePicker(
      context: context,
      // An existing goal may already be past its date; keep that selectable.
      firstDate: initial.isBefore(today) ? initial : today,
      lastDate: DateTime(now.year + 30),
      initialDate: initial,
    );
    if (picked != null && mounted) setState(() => _deadline = picked);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final goals = context.read<GoalViewModel>();
    final title = _title.text.trim();
    final targetText = _target.text.trim();
    final target = targetText.isEmpty ? 0.0 : MoneyFormat.parse(targetText);

    setState(() {
      _titleError = title.isEmpty ? l10n.goalItemRequired : null;
      _targetError = target == null ? l10n.invalidAmount : null;
    });
    if (title.isEmpty || target == null) return;

    setState(() => _saving = true);
    try {
      final existing = widget.existing;
      if (existing == null) {
        await goals.addGoal(Goal(
          title: title,
          note: _note.text.trim(),
          targetAmount: target,
          deadline: _deadline,
        ));
      } else {
        await goals.updateGoal(
          existing,
          title: title,
          note: _note.text.trim(),
          targetAmount: target,
          deadline: _deadline,
        );
      }
      if (!mounted) return;
      AppHaptics.lightImpact();
      Navigator.pop(context);
      ErrorHandler.showSuccessSnackBar(context, l10n.goalSaved);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.showErrorSnackBar(context, l10n.errorWithDetails('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    final dateText = _deadline == null
        ? l10n.goalNoDeadline
        : DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
            .format(_deadline!);

    return SheetScaffold(
      title: widget.existing == null ? l10n.addGoal : l10n.editGoal,
      children: [
        TextField(
          controller: _title,
          autofocus: widget.existing == null,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [
            LengthLimitingTextInputFormatter(goalTitleMaxLength),
          ],
          decoration: InputDecoration(
            labelText: l10n.goalTitleLabel,
            errorText: _titleError,
          ),
          onChanged: (_) {
            if (_titleError != null) setState(() => _titleError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _target,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            LengthLimitingTextInputFormatter(14),
          ],
          decoration: InputDecoration(
            labelText: l10n.goalTargetLabel,
            helperText: l10n.goalTargetHelp,
            helperMaxLines: 2,
            prefixText: '$symbol ',
            errorText: _targetError,
          ),
          onChanged: (_) {
            if (_targetError != null) setState(() => _targetError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        InkWell(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
          onTap: _pickDeadline,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.goalDeadlineLabel,
              suffixIcon: _deadline == null
                  ? const Icon(Icons.event_rounded)
                  : IconButton(
                      tooltip: l10n.clear,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => setState(() => _deadline = null),
                    ),
            ),
            child: Text(dateText),
          ),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _note,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [LengthLimitingTextInputFormatter(300)],
          decoration: InputDecoration(labelText: l10n.note),
        ),
        const SizedBox(height: AppDimensions.spacingLarge),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
