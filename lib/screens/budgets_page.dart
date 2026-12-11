import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/budget_calculator.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/budget_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/budget_card.dart';
import '../widgets/budget_form_sheet.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/modern_card.dart';
import '../widgets/monthly_budget_dialog.dart';
import 'budget_detail_page.dart';

/// The overall monthly limit plus every category budget, each measured
/// against the current period's spending.
class BudgetsPage extends StatelessWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final themeVm = context.watch<ThemeViewModel>();
    final transactions = context.watch<TransactionViewModel>().transactions;
    final budgets = context.watch<BudgetViewModel>().budgets;
    final symbol = themeVm.currencySymbol;
    final now = DateTime.now();

    final progress = [
      for (final b in budgets)
        BudgetCalculator.progress(b, transactions, now,
            expand: themeVm.expenseTree.expand),
    ]..sort((a, b) => b.ratio.compareTo(a.ratio));

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          AppHaptics.mediumImpact();
          showBudgetFormSheet(context);
        },
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addBudget),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.budgets,
            centerTitle: true,
            leading: const GlassBackButton(),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppDimensions.paddingStandard,
                AppDimensions.paddingStandard,
                AppDimensions.paddingStandard,
                0),
            sliver: SliverToBoxAdapter(
              child: _OverallBudgetCard(
                limit: themeVm.monthlyBudget,
                spent: BudgetCalculator.monthSpending(transactions, now),
                symbol: symbol,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppDimensions.paddingXStandard,
                AppDimensions.paddingLarge,
                AppDimensions.paddingXStandard,
                AppDimensions.paddingSmall),
            sliver: SliverToBoxAdapter(
              child: Text(
                l10n.categoryBudgets,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeMedium,
                  fontWeight: AppTypography.fontWeightExtraBold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
          if (progress.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                icon: Icons.donut_large_rounded,
                title: l10n.budgetNoBudgetsTitle,
                description: l10n.budgetNoBudgetsDesc,
                accentColor: AppColors.accentAmber,
              ),
            )
          else
            SliverPadding(
              // Bottom space keeps the last card clear of the FAB.
              padding: const EdgeInsets.fromLTRB(AppDimensions.paddingStandard,
                  0, AppDimensions.paddingStandard, 96),
              sliver: SliverList.builder(
                itemCount: progress.length,
                itemBuilder: (context, index) {
                  final item = progress[index];
                  return BudgetCard(
                    progress: item,
                    currencySymbol: symbol,
                    onTap: () {
                      AppHaptics.lightImpact();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BudgetDetailPage(budgetId: item.budget.id),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _OverallBudgetCard extends StatelessWidget {
  final double limit;
  final double spent;
  final String symbol;

  const _OverallBudgetCard({
    required this.limit,
    required this.spent,
    required this.symbol,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final hasLimit = limit > 0;
    final isOver = hasLimit && spent > limit;
    final color = isOver ? AppColors.accentRed : theme.colorScheme.primary;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return InkWell(
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
      onTap: () {
        AppHaptics.lightImpact();
        showMonthlyBudgetDialog(context);
      },
      child: ModernCard(
        padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.monthlyBudget,
                    style: GoogleFonts.dmSans(
                      fontWeight: AppTypography.fontWeightExtraBold,
                      fontSize: AppTypography.fontSizeMedium,
                    ),
                  ),
                ),
                Icon(Icons.edit_outlined,
                    size: AppDimensions.iconSizeSmall, color: muted),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            if (!hasLimit)
              Text(
                l10n.setMonthlySpendingLimit,
                style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeSmall, color: muted),
              )
            else ...[
              Text(
                l10n.budgetSpentOf(MoneyFormat.compact(spent, symbol),
                    MoneyFormat.compact(limit, symbol)),
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeRegular,
                  fontWeight: AppTypography.fontWeightBold,
                  color: color,
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              BudgetBar(
                  value: (spent / limit).clamp(0.0, 1.0),
                  color: color,
                  height: 12),
              const SizedBox(height: AppDimensions.spacingSmall),
              Text(
                isOver
                    ? l10n.overBudgetBy(
                        MoneyFormat.compact(spent - limit, symbol))
                    : l10n.budgetLeft(
                        MoneyFormat.compact(limit - spent, symbol)),
                style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeXSmall, color: muted),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
