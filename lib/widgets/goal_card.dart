import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/goal_calculator.dart';
import '../core/utils/money_format.dart';
import '../l10n/generated/app_localizations.dart';
import 'budget_card.dart';
import 'modern_card.dart';

/// Colour for a goal's progress: green once reached, red when its date has
/// passed, the theme colour otherwise.
Color goalStatusColor(BuildContext context, GoalProgress progress) {
  if (progress.isReached) return AppColors.accentGreen;
  if (progress.isOverdue(DateTime.now())) return AppColors.accentRed;
  return Theme.of(context).colorScheme.primary;
}

/// The one-line status under a goal's bar: reached, overdue, days left, or
/// how far through the checklist it is.
String goalStatusLine(
    BuildContext context, GoalProgress progress, String symbol) {
  final l10n = AppLocalizations.of(context)!;
  final now = DateTime.now();
  if (progress.isReached) return l10n.goalReached;
  if (progress.isOverdue(now)) return l10n.goalOverdue;
  final days = progress.daysLeft(now);
  if (days != null) return l10n.goalDaysLeft(days);
  if (progress.items.isNotEmpty) {
    return l10n.goalChecklistProgress(
        progress.doneCount, progress.items.length);
  }
  return l10n.goalNoDeadline;
}

/// A goal summarised as a card. [compact] is the narrower version used in
/// the home screen's pinned strip.
class GoalCard extends StatelessWidget {
  final GoalProgress progress;
  final String currencySymbol;
  final VoidCallback onTap;
  final bool compact;

  const GoalCard({
    super.key,
    required this.progress,
    required this.currencySymbol,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final goal = progress.goal;
    final color = goalStatusColor(context, progress);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final deadline = goal.deadline;

    final amounts = progress.target > 0
        ? l10n.goalFundedOf(
            MoneyFormat.compact(progress.funded, currencySymbol),
            MoneyFormat.compact(progress.target, currencySymbol),
          )
        : l10n.goalChecklistProgress(
            progress.doneCount, progress.items.length);

    return InkWell(
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
      onTap: onTap,
      child: ModernCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.borderRadiusSmall),
                  ),
                  child: Icon(
                    progress.isReached
                        ? Icons.check_circle_rounded
                        : Icons.flag_rounded,
                    color: color,
                    size: AppDimensions.iconSizeLarge,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMedium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontWeight: AppTypography.fontWeightBold,
                          fontSize: AppTypography.fontSizeMedium,
                        ),
                      ),
                      if (deadline != null)
                        Text(
                          DateFormat.yMMMd(Localizations.localeOf(context)
                                  .toLanguageTag())
                              .format(deadline),
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            color: muted,
                          ),
                        ),
                    ],
                  ),
                ),
                if (goal.pinned && !compact)
                  Icon(Icons.push_pin_rounded,
                      size: AppDimensions.iconSizeSmall, color: muted),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            BudgetBar(value: progress.ratio, color: color),
            const SizedBox(height: AppDimensions.spacingSmall),
            Text(
              amounts,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                fontWeight: AppTypography.fontWeightSemiBold,
              ),
            ),
            Text(
              goalStatusLine(context, progress, currencySymbol),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeXSmall,
                color: progress.isReached || progress.isOverdue(DateTime.now())
                    ? color
                    : muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
