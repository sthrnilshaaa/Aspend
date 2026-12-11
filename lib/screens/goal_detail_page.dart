import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/goal.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/confirm_dialog.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/goal_calculator.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/goal_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/add_transaction_dialog.dart';
import '../widgets/budget_card.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/goal_card.dart';
import '../widgets/goal_form_sheet.dart';
import '../widgets/goal_item_form_sheet.dart';
import '../widgets/modern_card.dart';

/// One goal in depth: how much of it is funded, what it takes to get there
/// on time, and the checklist of things to buy.
class GoalDetailPage extends StatefulWidget {
  /// Looked up by id on every build so the page follows edits and closes
  /// itself cleanly if the goal is deleted.
  final String goalId;

  const GoalDetailPage({super.key, required this.goalId});

  @override
  State<GoalDetailPage> createState() => _GoalDetailPageState();
}

class _GoalDetailPageState extends State<GoalDetailPage> {
  GoalItemSort _sort = GoalItemSort.pendingFirst;

  Future<void> _delete(Goal goal) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteGoalTitle,
      content: l10n.deleteGoalDesc,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final goals = context.read<GoalViewModel>();
    // Leave first: once the goal is gone this page has nothing to show.
    Navigator.pop(context);
    await goals.deleteGoal(goal);
  }

  Future<void> _editSavings(Goal goal) async {
    final l10n = AppLocalizations.of(context)!;
    final goals = context.read<GoalViewModel>();
    final symbol = context.read<ThemeViewModel>().currencySymbol;
    final amount = await BlurUtils.showBlurredDialog<double>(
      context: context,
      child: _SavingsDialog(initial: goal.savedAmount, symbol: symbol),
    );
    if (amount == null) return;
    await goals.setSavedAmount(goal, amount);
    if (mounted) ErrorHandler.showSuccessSnackBar(context, l10n.goalSaved);
  }

  Future<void> _toggle(GoalItem item) async {
    final l10n = AppLocalizations.of(context)!;
    final goals = context.read<GoalViewModel>();
    AppHaptics.selectionClick();
    await goals.toggleItem(item);
    if (!mounted || !item.done || item.price <= 0) return;

    // Buying something on the list is real spending: offer to record it.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        // An action would otherwise keep the bar up until tapped.
        persist: false,
        duration: const Duration(seconds: 5),
        content: Text(l10n.goalItemBought(item.title)),
        action: SnackBarAction(
          label: l10n.goalLogExpense,
          onPressed: () {
            if (!mounted) return;
            BlurUtils.showBlurredBottomSheet(
              context: context,
              child: AddTransactionDialog(
                isIncome: false,
                initialAmount: item.price,
                initialNote: item.title,
              ),
            );
          },
        ),
      ));
  }

  Future<void> _openLink(Uri uri) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final opened =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        ErrorHandler.showErrorSnackBar(context, l10n.couldNotLaunchUrl);
      }
    } catch (_) {
      if (mounted) {
        ErrorHandler.showErrorSnackBar(context, l10n.couldNotLaunchUrl);
      }
    }
  }

  String _sortLabel(AppLocalizations l10n, GoalItemSort sort) {
    switch (sort) {
      case GoalItemSort.added:
        return l10n.sortAdded;
      case GoalItemSort.titleAZ:
        return l10n.sortByNameAZ;
      case GoalItemSort.cheapest:
        return l10n.sortCheapest;
      case GoalItemSort.mostExpensive:
        return l10n.sortMostExpensive;
      case GoalItemSort.pendingFirst:
        return l10n.sortPendingFirst;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    final goalsVm = context.watch<GoalViewModel>();
    final goal = goalsVm.goalById(widget.goalId);

    if (goal == null) return const Scaffold(body: SizedBox.shrink());

    final progress = goalsVm.progressFor(goal);
    final items = GoalCalculator.sorted(progress.items, _sort);
    final color = goalStatusColor(context, progress);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final now = DateTime.now();
    final perMonth = progress.neededPerMonth(now);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          AppHaptics.mediumImpact();
          showGoalItemFormSheet(context, goal: goal);
        },
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addItem),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: goal.title,
            centerTitle: true,
            leading: const GlassBackButton(),
            actions: [
              IconButton(
                tooltip: goal.pinned ? l10n.unpinGoal : l10n.pinGoal,
                icon: Icon(goal.pinned
                    ? Icons.push_pin_rounded
                    : Icons.push_pin_outlined),
                onPressed: () {
                  AppHaptics.lightImpact();
                  goalsVm.togglePinned(goal);
                },
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    showGoalFormSheet(context, existing: goal);
                  } else {
                    _delete(goal);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'edit', child: Text(l10n.editGoal)),
                  PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
                ],
              ),
              const SizedBox(width: AppDimensions.paddingSmall),
            ],
          ),
          SliverPadding(
            // Bottom space keeps the last row clear of the FAB.
            padding: const EdgeInsets.fromLTRB(AppDimensions.paddingStandard,
                AppDimensions.paddingStandard, AppDimensions.paddingStandard, 96),
            sliver: SliverList.list(
              children: [
                ModernCard(
                  padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (progress.target > 0)
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            l10n.goalFundedOf(
                              MoneyFormat.compact(progress.funded, symbol),
                              MoneyFormat.compact(progress.target, symbol),
                            ),
                            style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeLarge,
                              fontWeight: AppTypography.fontWeightExtraBold,
                              color: color,
                            ),
                          ),
                        ),
                      const SizedBox(height: AppDimensions.spacingMedium),
                      BudgetBar(
                          value: progress.ratio, color: color, height: 12),
                      const SizedBox(height: AppDimensions.spacingMedium),
                      Text(
                        goalStatusLine(context, progress, symbol),
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall,
                          fontWeight: AppTypography.fontWeightSemiBold,
                          color: color,
                        ),
                      ),
                      if (perMonth != null) ...[
                        const SizedBox(height: AppDimensions.spacingXSmall),
                        Text(
                          l10n.goalPerMonth(
                              MoneyFormat.compact(perMonth, symbol)),
                          style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeXSmall,
                              color: muted),
                        ),
                      ],
                      if (goal.note.trim().isNotEmpty) ...[
                        const SizedBox(height: AppDimensions.spacingMedium),
                        Text(goal.note,
                            style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeSmall,
                                color: muted)),
                      ],
                      const Divider(height: AppDimensions.paddingXLarge),
                      Row(
                        children: [
                          _Stat(
                              label: l10n.goalSavedLabel,
                              value: MoneyFormat.compact(
                                  goal.savedAmount, symbol)),
                          _Stat(
                              label: l10n.goalBoughtLabel,
                              value: MoneyFormat.compact(
                                  progress.boughtTotal, symbol)),
                          _Stat(
                              label: l10n.goalRemainingLabel,
                              value: MoneyFormat.compact(
                                  progress.remaining, symbol)),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.spacingStandard),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _editSavings(goal),
                          icon: const Icon(Icons.savings_outlined, size: 18),
                          label: Text(l10n.goalUpdateSavings),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppDimensions.paddingXSmall,
                      AppDimensions.paddingLarge,
                      0,
                      AppDimensions.paddingXSmall),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${l10n.goalChecklist} · '
                          '${l10n.goalChecklistProgress(progress.doneCount, items.length)}',
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeMedium,
                            fontWeight: AppTypography.fontWeightExtraBold,
                          ),
                        ),
                      ),
                      PopupMenuButton<GoalItemSort>(
                        tooltip: l10n.sortBy,
                        icon: const Icon(Icons.sort_rounded),
                        initialValue: _sort,
                        onSelected: (value) => setState(() => _sort = value),
                        itemBuilder: (_) => [
                          for (final sort in GoalItemSort.values)
                            PopupMenuItem(
                                value: sort,
                                child: Text(_sortLabel(l10n, sort))),
                        ],
                      ),
                    ],
                  ),
                ),
                if (items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingLarge),
                    child: Text(
                      l10n.goalNoItems,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dmSans(color: muted),
                    ),
                  )
                else
                  for (final item in items)
                    _ItemRow(
                      key: ValueKey(item.id),
                      item: item,
                      symbol: symbol,
                      onToggle: () => _toggle(item),
                      onEdit: () => showGoalItemFormSheet(context,
                          goal: goal, existing: item),
                      onOpenLink: _openLink,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final muted =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeXSmall, color: muted)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value,
                style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeMedium,
                    fontWeight: AppTypography.fontWeightBold)),
          ),
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  final GoalItem item;
  final String symbol;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final ValueChanged<Uri> onOpenLink;

  const _ItemRow({
    super.key,
    required this.item,
    required this.symbol,
    required this.onToggle,
    required this.onEdit,
    required this.onOpenLink,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final link = item.link?.trim();
    final webLink = GoalCalculator.webLink(link);
    // A web link is shown as its host only; a shop name is shown as typed.
    final place = webLink?.host ?? (link == null || link.isEmpty ? null : link);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onToggle,
      onLongPress: onEdit,
      leading: Checkbox(value: item.done, onChanged: (_) => onToggle()),
      title: Text(
        item.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.dmSans(
          fontWeight: AppTypography.fontWeightSemiBold,
          decoration: item.done ? TextDecoration.lineThrough : null,
          color: item.done ? muted : null,
        ),
      ),
      subtitle: place == null
          ? null
          : Text(place,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeXSmall, color: muted)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (item.price > 0)
            Text(MoneyFormat.compact(item.price, symbol),
                style: GoogleFonts.dmSans(
                    fontWeight: AppTypography.fontWeightBold,
                    color: item.done ? muted : null)),
          if (webLink != null)
            IconButton(
              tooltip: l10n.openLink,
              icon: const Icon(Icons.open_in_new_rounded, size: 20),
              onPressed: () => onOpenLink(webLink),
            ),
          IconButton(
            tooltip: l10n.editItem,
            icon: const Icon(Icons.more_vert_rounded, size: 20),
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}

class _SavingsDialog extends StatefulWidget {
  final double initial;
  final String symbol;

  const _SavingsDialog({required this.initial, required this.symbol});

  @override
  State<_SavingsDialog> createState() => _SavingsDialogState();
}

class _SavingsDialogState extends State<_SavingsDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: plainAmount(widget.initial));
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final text = _controller.text.trim();
    final cleared = text.isEmpty || double.tryParse(text) == 0;
    final value = cleared ? 0.0 : MoneyFormat.parse(text);
    if (value == null) {
      setState(
          () => _error = AppLocalizations.of(context)!.invalidAmount);
      return;
    }
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.goalUpdateSavings),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          LengthLimitingTextInputFormatter(14),
        ],
        decoration: InputDecoration(
          labelText: l10n.goalSavingsLabel,
          prefixText: '${widget.symbol} ',
          errorText: _error,
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
