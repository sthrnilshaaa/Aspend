import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/budget.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/budget_calculator.dart';
import '../core/utils/confirm_dialog.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/budget_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/budget_card.dart';
import '../widgets/budget_form_sheet.dart';
import '../widgets/category_avatar.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/modern_card.dart';

/// One budget in depth: where it stands this period, what is safe to spend
/// per remaining day, and the expenses that used it up.
class BudgetDetailPage extends StatelessWidget {
  /// Looked up by id on every build so the page follows edits and closes
  /// itself cleanly if the budget is deleted.
  final String budgetId;

  const BudgetDetailPage({super.key, required this.budgetId});

  static const int _maxTransactions = 20;

  Future<void> _delete(BuildContext context, Budget budget) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteBudgetTitle,
      content: l10n.deleteBudgetDesc,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final budgets = context.read<BudgetViewModel>();
    // Leave first: once the budget is gone this page has nothing to show.
    Navigator.pop(context);
    await budgets.deleteBudget(budget);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final themeVm = context.watch<ThemeViewModel>();
    final symbol = themeVm.currencySymbol;
    final transactions = context.watch<TransactionViewModel>().transactions;
    final budget = context
        .watch<BudgetViewModel>()
        .budgets
        .where((b) => b.id == budgetId)
        .firstOrNull;

    if (budget == null) return const Scaffold(body: SizedBox.shrink());

    final now = DateTime.now();
    final progress = BudgetCalculator.progress(budget, transactions, now,
        expand: themeVm.expenseTree.expand);
    final includes = themeVm.expenseTree.childrenOf(budget.category);
    final color = budgetStatusColor(context, progress);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final dateFormat =
        DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag());
    final shown = progress.transactions.take(_maxTransactions).toList();

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: budget.category,
            centerTitle: true,
            leading: const GlassBackButton(),
            actions: [
              IconButton(
                tooltip: l10n.editBudget,
                icon: const Icon(Icons.edit_outlined),
                onPressed: () {
                  AppHaptics.lightImpact();
                  showBudgetFormSheet(context, existing: budget);
                },
              ),
              IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _delete(context, budget),
              ),
              const SizedBox(width: AppDimensions.paddingSmall),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppDimensions.paddingStandard),
            sliver: SliverList.list(
              children: [
                ModernCard(
                  padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CategoryAvatar(category: budget.category, size: 52),
                          const SizedBox(width: AppDimensions.spacingMedium),
                          Expanded(
                            child: Text(
                              [
                                budgetPeriodLabel(l10n, budget.period),
                                budget.account ?? l10n.allAccounts,
                              ].join(' · '),
                              style: GoogleFonts.dmSans(
                                  fontSize: AppTypography.fontSizeSmall,
                                  color: muted),
                            ),
                          ),
                        ],
                      ),
                      if (includes.isNotEmpty) ...[
                        const SizedBox(height: AppDimensions.spacingSmall),
                        Text(
                          l10n.budgetIncludes(includes.join(', ')),
                          style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeXSmall,
                              color: muted),
                        ),
                      ],
                      const SizedBox(height: AppDimensions.spacingStandard),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          l10n.budgetSpentOf(
                            MoneyFormat.compact(progress.spent, symbol),
                            MoneyFormat.compact(progress.limit, symbol),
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
                        progress.isOver
                            ? l10n.overBudgetBy(MoneyFormat.compact(
                                -progress.remaining, symbol))
                            : l10n.budgetDailyAllowance(MoneyFormat.compact(
                                progress.dailyAllowance(now), symbol)),
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall,
                          fontWeight: AppTypography.fontWeightSemiBold,
                          color: progress.isOver ? color : null,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacingXSmall),
                      Text(
                        l10n.budgetDaysLeft(progress.window.daysLeft(now)),
                        style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            color: muted),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppDimensions.paddingXSmall,
                      AppDimensions.paddingLarge,
                      AppDimensions.paddingXSmall,
                      AppDimensions.paddingSmall),
                  child: Text(
                    l10n.budgetBiggestExpenses,
                    style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeMedium,
                      fontWeight: AppTypography.fontWeightExtraBold,
                    ),
                  ),
                ),
                if (shown.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingLarge),
                    child: Text(
                      l10n.budgetNoSpendingYet,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dmSans(color: muted),
                    ),
                  )
                else
                  for (final t in shown)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingXSmall),
                      title: Text(
                        t.note.trim().isEmpty ? t.category : t.note,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                            fontWeight: AppTypography.fontWeightSemiBold),
                      ),
                      subtitle: Text(
                        '${dateFormat.format(t.date)} · ${t.account}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            color: muted),
                      ),
                      trailing: Text(
                        MoneyFormat.full(
                            t.amount, themeVm.converter.symbolFor(t.account)),
                        style: GoogleFonts.dmSans(
                            fontWeight: AppTypography.fontWeightBold),
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
