import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/const/app_colors.dart';
import '../../core/const/app_dimensions.dart';
import '../../core/const/app_typography.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/utils/app_haptics.dart';
import '../../core/utils/budget_calculator.dart';
import '../../core/utils/money_format.dart';
import '../../core/view_models/budget_view_model.dart';
import '../../core/view_models/theme_view_model.dart';
import '../../core/view_models/transaction_view_model.dart';
import '../../screens/budgets_page.dart';
import '../../widgets/budget_card.dart';

/// The home screen's budget summary: the overall monthly limit when one is
/// set, otherwise the category budget closest to (or furthest past) its
/// limit. Tapping it opens the budgets screen.
class HomeBudgetProgress extends StatelessWidget {
  final TransactionViewModel viewModel;
  final bool isCompact;

  const HomeBudgetProgress({
    super.key,
    required this.viewModel,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeViewModel = context.watch<ThemeViewModel>();
    final categoryBudgets = context.watch<BudgetViewModel>().budgets;
    final now = DateTime.now();

    final String title;
    final double spent;
    final double budget;
    if (themeViewModel.monthlyBudget > 0) {
      title = l10n.monthlyBudget;
      budget = themeViewModel.monthlyBudget;
      spent = BudgetCalculator.monthSpending(viewModel.transactions, now);
    } else if (categoryBudgets.isNotEmpty) {
      final tightest = categoryBudgets
          .map((b) => BudgetCalculator.progress(b, viewModel.transactions, now,
              expand: themeViewModel.expenseTree.expand))
          .reduce((a, b) => b.spent / (b.limit <= 0 ? 1 : b.limit) >
                  a.spent / (a.limit <= 0 ? 1 : a.limit)
              ? b
              : a);
      title = tightest.budget.category;
      budget = tightest.limit;
      spent = tightest.spent;
    } else {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final symbol = themeViewModel.currencySymbol;
    final ratio = budget <= 0 ? 1.0 : (spent / budget).clamp(0.0, 1.0);
    final isOver = spent > budget;
    final color = isOver
        ? AppColors.accentRed
        : ratio >= 0.8
            ? AppColors.accentAmber
            : theme.colorScheme.primary;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return Padding(
      // No side padding of its own: the parent already insets this card
      // exactly as far as the wallet cards above it.
      padding: const EdgeInsets.only(top: AppDimensions.paddingSmall),
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
          side: BorderSide(
            color: isOver
                ? AppColors.accentRed.withValues(alpha: 0.3)
                : theme.dividerColor.withValues(alpha: 0.1),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            AppHaptics.lightImpact();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BudgetsPage()),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(isCompact
                ? AppDimensions.paddingStandard - 4
                : AppDimensions.paddingStandard),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.donut_large_rounded,
                        size: AppDimensions.iconSizeSmall, color: color),
                    const SizedBox(width: AppDimensions.spacingSmall),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontWeight: AppTypography.fontWeightBold,
                          fontSize: AppTypography.fontSizeSmall,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingSmall),
                    Text(
                      '${(budget <= 0 ? 100 : spent / budget * 100).round()}%',
                      style: GoogleFonts.dmSans(
                        fontWeight: AppTypography.fontWeightExtraBold,
                        fontSize: AppTypography.fontSizeSmall,
                        color: color,
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        size: AppDimensions.iconSizeMedium, color: muted),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingMedium),
                BudgetBar(value: ratio, color: color, height: 8),
                const SizedBox(height: AppDimensions.spacingSmall),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.budgetSpentOf(MoneyFormat.compact(spent, symbol),
                            MoneyFormat.compact(budget, symbol)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeXSmall,
                          color: muted,
                        ),
                      ),
                    ),
                    if (!isCompact) ...[
                      const SizedBox(width: AppDimensions.spacingSmall),
                      Flexible(
                        child: Text(
                          isOver
                              ? l10n.overBudgetBy(
                                  MoneyFormat.compact(spent - budget, symbol))
                              : l10n.budgetLeft(
                                  MoneyFormat.compact(budget - spent, symbol)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            fontWeight: AppTypography.fontWeightSemiBold,
                            color: isOver ? color : muted,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
