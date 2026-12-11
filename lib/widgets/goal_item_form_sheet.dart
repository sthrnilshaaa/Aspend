import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/const/app_dimensions.dart';
import '../core/models/goal.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/confirm_dialog.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/goal_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'goal_form_sheet.dart';
import 'sheet_scaffold.dart';

/// Opens the add/edit form for one checklist item of [goal].
Future<void> showGoalItemFormSheet(BuildContext context,
    {required Goal goal, GoalItem? existing}) {
  return BlurUtils.showBlurredBottomSheet<void>(
    context: context,
    child: GoalItemFormSheet(goal: goal, existing: existing),
  );
}

class GoalItemFormSheet extends StatefulWidget {
  final Goal goal;
  final GoalItem? existing;

  const GoalItemFormSheet({super.key, required this.goal, this.existing});

  @override
  State<GoalItemFormSheet> createState() => _GoalItemFormSheetState();
}

class _GoalItemFormSheetState extends State<GoalItemFormSheet> {
  late final TextEditingController _title;
  late final TextEditingController _price;
  late final TextEditingController _link;
  String? _titleError;
  String? _priceError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _title = TextEditingController(text: item?.title ?? '');
    _price = TextEditingController(text: plainAmount(item?.price ?? 0));
    _link = TextEditingController(text: item?.link ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _link.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    setState(() => _link.text = text.length > 500 ? text.substring(0, 500) : text);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final goals = context.read<GoalViewModel>();
    final title = _title.text.trim();
    final priceText = _price.text.trim();
    final price = priceText.isEmpty ? 0.0 : MoneyFormat.parse(priceText);
    final link = _link.text.trim();

    setState(() {
      _titleError = title.isEmpty ? l10n.goalItemRequired : null;
      _priceError = price == null ? l10n.invalidAmount : null;
    });
    if (title.isEmpty || price == null) return;

    setState(() => _saving = true);
    try {
      final existing = widget.existing;
      if (existing == null) {
        await goals.addItem(GoalItem(
          goalId: widget.goal.id,
          title: title,
          price: price,
          link: link.isEmpty ? null : link,
        ));
      } else {
        await goals.updateItem(existing,
            title: title, price: price, link: link.isEmpty ? null : link);
      }
      if (!mounted) return;
      AppHaptics.lightImpact();
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.showErrorSnackBar(context, l10n.errorWithDetails('$e'));
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    final item = widget.existing;
    if (item == null) return;
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteItemTitle,
      content: item.title,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final goals = context.read<GoalViewModel>();
    Navigator.pop(context);
    await goals.deleteItem(item);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final symbol = context.watch<ThemeViewModel>().currencySymbol;

    return SheetScaffold(
      title: widget.existing == null ? l10n.addItem : l10n.editItem,
      children: [
        TextField(
          controller: _title,
          autofocus: widget.existing == null,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [
            LengthLimitingTextInputFormatter(goalTitleMaxLength),
          ],
          decoration: InputDecoration(
            labelText: l10n.goalItemTitleLabel,
            errorText: _titleError,
          ),
          onChanged: (_) {
            if (_titleError != null) setState(() => _titleError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _price,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            LengthLimitingTextInputFormatter(14),
          ],
          decoration: InputDecoration(
            labelText: l10n.goalItemPriceLabel,
            prefixText: '$symbol ',
            errorText: _priceError,
          ),
          onChanged: (_) {
            if (_priceError != null) setState(() => _priceError = null);
          },
        ),
        const SizedBox(height: AppDimensions.spacingStandard),
        TextField(
          controller: _link,
          keyboardType: TextInputType.url,
          autocorrect: false,
          inputFormatters: [LengthLimitingTextInputFormatter(500)],
          decoration: InputDecoration(
            labelText: l10n.goalItemLinkLabel,
            suffixIcon: IconButton(
              tooltip: l10n.paste,
              icon: const Icon(Icons.content_paste_rounded),
              onPressed: _paste,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spacingLarge),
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
