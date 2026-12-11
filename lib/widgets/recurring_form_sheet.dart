import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/const/app_dimensions.dart';
import '../core/models/recurring_rule.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/confirm_dialog.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/utils/recurrence_calculator.dart';
import '../core/view_models/recurring_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'goal_form_sheet.dart' show plainAmount;
import 'sheet_scaffold.dart';

/// Localised label for how often a rule repeats.
String recurrenceLabel(AppLocalizations l10n, RecurrenceFrequency frequency) {
  switch (frequency) {
    case RecurrenceFrequency.daily:
      return l10n.periodDaily;
    case RecurrenceFrequency.weekly:
      return l10n.periodWeekly;
    case RecurrenceFrequency.monthly:
      return l10n.periodMonthly;
    case RecurrenceFrequency.yearly:
      return l10n.periodYearly;
  }
}

/// Opens the add/edit form for a recurring transaction.
Future<void> showRecurringFormSheet(BuildContext context,
    {RecurringRule? existing}) {
  return BlurUtils.showBlurredBottomSheet<void>(
    context: context,
    child: RecurringFormSheet(existing: existing),
  );
}

class RecurringFormSheet extends StatefulWidget {
  final RecurringRule? existing;

  const RecurringFormSheet({super.key, this.existing});

  @override
  State<RecurringFormSheet> createState() => _RecurringFormSheetState();
}

class _RecurringFormSheetState extends State<RecurringFormSheet> {
  late final TextEditingController _amount;
  late final TextEditingController _note;
  late bool _isIncome;
  String? _category;
  String? _account;
  late RecurrenceFrequency _frequency;
  late DateTime _nextDue;
  DateTime? _endDate;
  late bool _autoPost;
  String? _amountError;
  String? _categoryError;
  String? _accountError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final rule = widget.existing;
    _amount = TextEditingController(text: plainAmount(rule?.amount ?? 0));
    _note = TextEditingController(text: rule?.note ?? '');
    _isIncome = rule?.isIncome ?? false;
    _category = rule?.category;
    _account = rule?.account;
    _frequency = rule?.frequency ?? RecurrenceFrequency.monthly;
    _nextDue = rule?.nextDue ?? RecurrenceCalculator.dateOnly(DateTime.now());
    _endDate = rule?.endDate;
    _autoPost = rule?.autoPost ?? true;
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool end}) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = end ? (_endDate ?? _nextDue) : _nextDue;
    // A start date may be up to a year back, to catch up on a schedule
    // that began before it was set up here; an end date can't precede the
    // next occurrence.
    final first = end ? _nextDue : DateTime(today.year - 1, today.month, today.day);
    final picked = await showDatePicker(
      context: context,
      firstDate: initial.isBefore(first) ? initial : first,
      lastDate: DateTime(now.year + 30),
      initialDate: initial,
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (end) {
        _endDate = picked;
      } else {
        _nextDue = picked;
        if (_endDate != null && _endDate!.isBefore(picked)) _endDate = null;
      }
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final recurring = context.read<RecurringViewModel>();
    final amount = MoneyFormat.parse(_amount.text);
    final category = _category;
    final account = _account;

    setState(() {
      _amountError = amount == null ? l10n.invalidAmount : null;
      _categoryError = category == null ? l10n.selectCategoryPrompt : null;
      _accountError = account == null ? l10n.selectAccountPrompt : null;
    });
    if (amount == null || category == null || account == null) return;

    setState(() => _saving = true);
    try {
      final existing = widget.existing;
      if (existing == null) {
        await recurring.addRule(RecurringRule(
          amount: amount,
          note: _note.text.trim(),
          category: category,
          account: account,
          isIncome: _isIncome,
          frequencyName: _frequency.name,
          nextDue: _nextDue,
          endDate: _endDate,
          autoPost: _autoPost,
        ));
      } else {
        final dateChanged =
            RecurrenceCalculator.dateOnly(existing.nextDue) != _nextDue;
        existing
          ..amount = amount
          ..note = _note.text.trim()
          ..category = category
          ..account = account
          ..isIncome = _isIncome
          ..frequencyName = _frequency.name
          ..nextDue = _nextDue
          ..endDate = _endDate
          ..autoPost = _autoPost
          // Editing a rule that had run out revives it if it now has
          // occurrences left.
          ..active = existing.active ||
              (_endDate == null || !_nextDue.isAfter(_endDate!));
        // Re-anchor only when the user actually moved the date, so a rule
        // on the 31st that is currently clamped to the 28th keeps its 31.
        if (dateChanged) existing.anchorDay = _nextDue.day;
        await recurring.saveRule(existing);
      }
      if (!mounted) return;
      AppHaptics.lightImpact();
      Navigator.pop(context);
      ErrorHandler.showSuccessSnackBar(context, l10n.recurringSaved);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.showErrorSnackBar(context, l10n.errorWithDetails('$e'));
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    final rule = widget.existing;
    if (rule == null) return;
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteRecurringTitle,
      content: l10n.deleteRecurringDesc,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final recurring = context.read<RecurringViewModel>();
    Navigator.pop(context);
    await recurring.deleteRule(rule);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.watch<ThemeViewModel>();
    final dateFormat =
        DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag());

    final source = _isIncome ? theme.incomeCategories : theme.expenseCategories;
    final categories = <String>{...source, if (_category != null) _category!}
        .toList();
    final accounts =
        <String>{...theme.accounts, if (_account != null) _account!}.toList();

    return SheetScaffold(
      title:
          widget.existing == null ? l10n.addRecurring : l10n.editRecurring,
      children: [
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(value: false, label: Text(l10n.expense)),
            ButtonSegment(value: true, label: Text(l10n.income)),
          ],
          selected: {_isIncome},
          onSelectionChanged: (selection) => setState(() {
            _isIncome = selection.first;
            // Income and expense have separate category lists.
            _category = null;
          }),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _amount,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            LengthLimitingTextInputFormatter(14),
          ],
          decoration: InputDecoration(
            labelText: l10n.amount,
            prefixText: '${theme.currencySymbol} ',
            errorText: _amountError,
          ),
          onChanged: (_) {
            if (_amountError != null) setState(() => _amountError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _note,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [LengthLimitingTextInputFormatter(80)],
          decoration: InputDecoration(labelText: l10n.recurringNameLabel),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        DropdownButtonFormField<String>(
          // Rebuilt when the type flips, since the list behind it changes.
          key: ValueKey('category-$_isIncome'),
          initialValue: _category,
          isExpanded: true,
          decoration: InputDecoration(
              labelText: l10n.category, errorText: _categoryError),
          items: [
            for (final c in categories)
              DropdownMenuItem(value: c, child: Text(c)),
          ],
          onChanged: (value) => setState(() {
            _category = value;
            _categoryError = null;
          }),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        DropdownButtonFormField<String>(
          initialValue: _account,
          isExpanded: true,
          decoration: InputDecoration(
              labelText: l10n.account, errorText: _accountError),
          items: [
            for (final a in accounts)
              DropdownMenuItem(value: a, child: Text(a)),
          ],
          onChanged: (value) => setState(() {
            _account = value;
            _accountError = null;
          }),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        SegmentedButton<RecurrenceFrequency>(
          showSelectedIcon: false,
          segments: [
            for (final f in RecurrenceFrequency.values)
              ButtonSegment(
                  value: f,
                  label: FittedBox(child: Text(recurrenceLabel(l10n, f)))),
          ],
          selected: {_frequency},
          onSelectionChanged: (selection) =>
              setState(() => _frequency = selection.first),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        Row(
          children: [
            Expanded(
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusSmall),
                onTap: () => _pickDate(end: false),
                child: InputDecorator(
                  decoration:
                      InputDecoration(labelText: l10n.recurringNextDateLabel),
                  child: Text(dateFormat.format(_nextDue)),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spacingMedium),
            Expanded(
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusSmall),
                onTap: () => _pickDate(end: true),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.recurringEndDateLabel,
                    suffixIcon: _endDate == null
                        ? null
                        : IconButton(
                            tooltip: l10n.clear,
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () => setState(() => _endDate = null),
                          ),
                  ),
                  child: Text(_endDate == null
                      ? l10n.recurringNoEnd
                      : dateFormat.format(_endDate!)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingSmall),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _autoPost,
          onChanged: (value) => setState(() => _autoPost = value),
          title: Text(l10n.recurringAutoPostTitle),
          subtitle: Text(_autoPost
              ? l10n.recurringAutoPostOnDesc
              : l10n.recurringAutoPostOffDesc),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(l10n.save),
        ),
        if (widget.existing != null) ...[
          const SizedBox(height: AppDimensions.spacingSmall),
          TextButton(
            onPressed: _saving ? null : _delete,
            style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error),
            child: Text(l10n.delete),
          ),
        ],
      ],
    );
  }
}
