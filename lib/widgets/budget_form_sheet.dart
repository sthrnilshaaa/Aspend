import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/const/app_dimensions.dart';
import '../core/models/budget.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/budget_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'budget_card.dart';
import 'sheet_scaffold.dart';

/// Opens the add/edit form for a category budget.
Future<void> showBudgetFormSheet(BuildContext context, {Budget? existing}) {
  return BlurUtils.showBlurredBottomSheet<void>(
    context: context,
    child: BudgetFormSheet(existing: existing),
  );
}

class BudgetFormSheet extends StatefulWidget {
  final Budget? existing;

  const BudgetFormSheet({super.key, this.existing});

  @override
  State<BudgetFormSheet> createState() => _BudgetFormSheetState();
}

class _BudgetFormSheetState extends State<BudgetFormSheet> {
  late final TextEditingController _amountController;
  String? _category;
  String? _account;
  BudgetPeriod _period = BudgetPeriod.monthly;
  String? _amountError;
  String? _categoryError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _amountController = TextEditingController(
      text: existing == null ? '' : _plain(existing.amount),
    );
    _category = existing?.category;
    _account = existing?.account;
    _period = existing?.period ?? BudgetPeriod.monthly;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  static String _plain(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final budgets = context.read<BudgetViewModel>();
    final amount = MoneyFormat.parse(_amountController.text);
    final category = _category;

    setState(() {
      _amountError = amount == null ? l10n.invalidAmount : null;
      _categoryError = category == null ? l10n.selectCategoryPrompt : null;
    });
    if (amount == null || category == null) return;

    if (budgets.isDuplicate(
      category: category,
      account: _account,
      period: _period,
      ignoring: widget.existing,
    )) {
      setState(() => _categoryError = l10n.budgetDuplicate);
      return;
    }

    setState(() => _saving = true);
    try {
      final existing = widget.existing;
      if (existing == null) {
        await budgets.addBudget(Budget(
          category: category,
          amount: amount,
          periodName: _period.name,
          account: _account,
        ));
      } else {
        await budgets.updateBudget(
          existing,
          category: category,
          amount: amount,
          period: _period,
          account: _account,
        );
      }
      if (!mounted) return;
      AppHaptics.lightImpact();
      Navigator.pop(context);
      ErrorHandler.showSuccessSnackBar(context, l10n.budgetSaved);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.showErrorSnackBar(context, l10n.errorWithDetails('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.watch<ThemeViewModel>();

    // A budget can outlive its category (deleted in Settings); keep the
    // saved name selectable so the form still opens and can be re-pointed.
    final categories = <String>{
      ...theme.expenseCategories,
      if (_category != null) _category!,
    }.toList();
    final accounts = <String>{
      ...theme.accounts,
      if (_account != null) _account!,
    }.toList();

    return SheetScaffold(
      title: widget.existing == null ? l10n.addBudget : l10n.editBudget,
      children: [
        DropdownButtonFormField<String>(
          initialValue: _category,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.category,
            errorText: _categoryError,
          ),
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
        TextField(
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            LengthLimitingTextInputFormatter(14),
          ],
          decoration: InputDecoration(
            labelText: l10n.budgetAmountLabel,
            prefixText: '${theme.currencySymbol} ',
            errorText: _amountError,
          ),
          onChanged: (_) {
            if (_amountError != null) setState(() => _amountError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        SegmentedButton<BudgetPeriod>(
          showSelectedIcon: false,
          segments: [
            for (final p in BudgetPeriod.values)
              ButtonSegment(value: p, label: Text(budgetPeriodLabel(l10n, p))),
          ],
          selected: {_period},
          onSelectionChanged: (selection) => setState(() {
            _period = selection.first;
            _categoryError = null;
          }),
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        DropdownButtonFormField<String?>(
          initialValue: _account,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.account),
          items: [
            DropdownMenuItem<String?>(
                value: null, child: Text(l10n.allAccounts)),
            for (final a in accounts)
              DropdownMenuItem<String?>(value: a, child: Text(a)),
          ],
          onChanged: (value) => setState(() {
            _account = value;
            _categoryError = null;
          }),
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
