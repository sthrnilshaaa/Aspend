import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/const/app_currencies.dart';
import '../core/const/app_dimensions.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'sheet_scaffold.dart';

/// Opens the sheet that sets which currency [account] holds and, for a
/// currency other than the app's base one, the exchange rate used to
/// include that wallet in totals.
Future<void> showWalletCurrencySheet(BuildContext context, String account) {
  return BlurUtils.showBlurredBottomSheet<void>(
    context: context,
    child: WalletCurrencySheet(account: account),
  );
}

class WalletCurrencySheet extends StatefulWidget {
  final String account;

  const WalletCurrencySheet({super.key, required this.account});

  @override
  State<WalletCurrencySheet> createState() => _WalletCurrencySheetState();
}

class _WalletCurrencySheetState extends State<WalletCurrencySheet> {
  late AppCurrency _currency;
  final _rate = TextEditingController();
  String? _rateError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final converter = context.read<ThemeViewModel>().converter;
    _currency = converter.currencyOf(widget.account);
    _fillRate();
  }

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  /// Shows the rate already stored for the selected currency, if any.
  void _fillRate() {
    final stored =
        context.read<ThemeViewModel>().converter.storedRate(_currency.code);
    _rate.text = stored == null ? '' : _trim(stored);
  }

  static String _trim(double value) {
    final text = value.toStringAsFixed(6);
    return text.contains('.')
        ? text.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '')
        : text;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<ThemeViewModel>();
    final ledger = context.read<TransactionViewModel>();
    final isBase = _currency.code == settings.currencyCode;

    double? rate;
    if (!isBase) {
      rate = MoneyFormat.parse(_rate.text, max: 1e9);
      if (rate == null) {
        setState(() => _rateError = l10n.exchangeRateInvalid);
        return;
      }
    }

    setState(() => _saving = true);
    try {
      final previous = settings.converter;
      await settings.setAccountCurrency(widget.account, isBase ? null : _currency,
          rate: rate);
      // The stored total was built at the old rate; bring it in line.
      await ledger.rebaseBalance(previous);
      if (!mounted) return;
      AppHaptics.lightImpact();
      Navigator.pop(context);
      ErrorHandler.showSuccessSnackBar(context, l10n.walletCurrencySaved);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.showErrorSnackBar(context, l10n.errorWithDetails('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<ThemeViewModel>();
    final base = settings.currency;
    final isBase = _currency.code == base.code;

    return SheetScaffold(
      title: l10n.walletCurrencyTitle(widget.account),
      children: [
        Text(l10n.walletCurrencyDesc),
        const SizedBox(height: AppDimensions.spacingStandard),
        DropdownButtonFormField<AppCurrency>(
          initialValue: _currency,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.currency),
          items: [
            for (final c in AppCurrencies.all)
              DropdownMenuItem(
                value: c,
                child: Text('${c.flag}  ${c.code} · ${c.name}',
                    overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _currency = value;
              _rateError = null;
              _fillRate();
            });
          },
        ),
        if (!isBase) ...[
          const SizedBox(height: AppDimensions.spacingStandard),
          TextField(
            controller: _rate,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              LengthLimitingTextInputFormatter(14),
            ],
            decoration: InputDecoration(
              labelText: l10n.exchangeRateLabel(_currency.code, base.code),
              helperText: l10n.exchangeRateHelp,
              helperMaxLines: 3,
              suffixText: base.code,
              errorText: _rateError,
            ),
            onChanged: (_) {
              if (_rateError != null) setState(() => _rateError = null);
            },
          ),
        ],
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
