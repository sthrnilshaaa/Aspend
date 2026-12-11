import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/utils/blur_utils.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';

/// Opens the dialog for the single overall monthly spending limit and shows
/// a confirmation once it has been changed.
Future<void> showMonthlyBudgetDialog(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final saved = await BlurUtils.showBlurredDialog<bool>(
    context: context,
    child: const _MonthlyBudgetDialog(),
  );
  if (saved == true && context.mounted) {
    ErrorHandler.showSuccessSnackBar(context, l10n.budgetUpdated);
  }
}

class _MonthlyBudgetDialog extends StatefulWidget {
  const _MonthlyBudgetDialog();

  @override
  State<_MonthlyBudgetDialog> createState() => _MonthlyBudgetDialogState();
}

class _MonthlyBudgetDialogState extends State<_MonthlyBudgetDialog> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    final current = context.read<ThemeViewModel>().monthlyBudget;
    _controller = TextEditingController(
      text: current <= 0
          ? ''
          : current == current.roundToDouble()
              ? current.toStringAsFixed(0)
              : current.toStringAsFixed(2),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = AppLocalizations.of(context)!;
    final text = _controller.text.trim();
    // Empty or zero clears the limit; anything else must be a real amount.
    final cleared = text.isEmpty || double.tryParse(text) == 0;
    final value = cleared ? 0.0 : MoneyFormat.parse(text);
    if (value == null) {
      setState(() => _error = l10n.invalidAmount);
      return;
    }
    context.read<ThemeViewModel>().setMonthlyBudget(value);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    return AlertDialog(
      title: Text(l10n.setMonthlyBudgetTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          LengthLimitingTextInputFormatter(14),
        ],
        decoration: InputDecoration(
          labelText: l10n.budgetAmountLabel,
          prefixText: '$symbol ',
          errorText: _error,
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
