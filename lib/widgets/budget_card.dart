import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/budget.dart';
import '../core/utils/budget_calculator.dart';
import '../core/utils/money_format.dart';
import '../l10n/generated/app_localizations.dart';
import 'category_avatar.dart';
import 'modern_card.dart';

/// Localised label for how often a budget resets.
String budgetPeriodLabel(AppLocalizations l10n, BudgetPeriod period) {
  switch (period) {
    case BudgetPeriod.weekly:
      return l10n.periodWeekly;
    case BudgetPeriod.monthly:
      return l10n.periodMonthly;
    case BudgetPeriod.yearly:
      return l10n.periodYearly;
  }
}

/// Colour for a budget bar: the theme colour while comfortable, amber once
/// most of the limit is used, red when over.
Color budgetStatusColor(BuildContext context, BudgetProgress progress) {
  if (progress.isOver) return AppColors.accentRed;
  if (progress.ratio >= 0.8) return AppColors.accentAmber;
  return Theme.of(context).colorScheme.primary;
}

/// A rounded progress bar tinted by [color].
class BudgetBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;

  const BudgetBar({
    super.key,
    required this.value,
    required this.color,
    this.height = 10,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.paddingSmall),
      child: LinearProgressIndicator(
        value: value,
        minHeight: height,
        backgroundColor: Theme.of(context).dividerColor.withValues(alpha: 0.1),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

/// One category budget in the budgets list: icon, name, how often it
/// resets, spent against the limit and what is left.
class BudgetCard extends StatelessWidget {
  final BudgetProgress progress;
  final String currencySymbol;
  final VoidCallback onTap;

  const BudgetCard({
    super.key,
    required this.progress,
    required this.currencySymbol,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final budget = progress.budget;
    final color = budgetStatusColor(context, progress);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    final scope = [
      budgetPeriodLabel(l10n, budget.period),
      if (budget.account != null) budget.account!,
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
        onTap: onTap,
        child: ModernCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryAvatar(category: budget.category),
                  const SizedBox(width: AppDimensions.spacingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          budget.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.dmSans(
                            fontWeight: AppTypography.fontWeightBold,
                            fontSize: AppTypography.fontSizeMedium,
                          ),
                        ),
                        Text(
                          scope,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  // Flexible + scale-down: a large amount or a long
                  // translation shrinks to fit instead of overflowing.
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        progress.isOver
                            ? l10n.overBudgetBy(MoneyFormat.compact(
                                -progress.remaining, currencySymbol))
                            : l10n.budgetLeft(MoneyFormat.compact(
                                progress.remaining, currencySymbol)),
                        style: GoogleFonts.dmSans(
                          fontWeight: AppTypography.fontWeightBold,
                          fontSize: AppTypography.fontSizeSmall,
                          color: color,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              BudgetBar(value: progress.ratio, color: color),
              const SizedBox(height: AppDimensions.spacingSmall),
              Text(
                l10n.budgetSpentOf(
                  MoneyFormat.compact(progress.spent, currencySymbol),
                  MoneyFormat.compact(progress.limit, currencySymbol),
                ),
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeXSmall,
                  color: muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
