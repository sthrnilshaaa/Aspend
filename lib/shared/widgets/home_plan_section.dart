import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/const/app_colors.dart';
import '../../core/const/app_dimensions.dart';
import '../../core/theme/app_accent.dart';
import '../../core/const/app_typography.dart';
import '../../core/utils/app_haptics.dart';
import '../../core/view_models/goal_view_model.dart';
import '../../core/view_models/theme_view_model.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../screens/budgets_page.dart';
import '../../screens/goals_page.dart';
import '../../widgets/goal_card.dart';

/// Home-screen entry to planning: shortcuts to Budgets and Goals, plus a
/// horizontal strip of the goals the user has pinned.
class HomePlanSection extends StatelessWidget {
  const HomePlanSection({super.key});

  static const double _pinnedCardWidth = 260;
  static const double _pinnedStripHeight = 168;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final goalsVm = context.watch<GoalViewModel>();
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    final pinned = goalsVm.pinnedGoals;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingStandard,
              vertical: AppDimensions.paddingXSmall),
          child: Row(
            children: [
              Expanded(
                child: _Shortcut(
                  icon: Icons.donut_large_rounded,
                  label: l10n.budgets,
                  onTap: () => _open(context, const BudgetsPage()),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingMedium),
              Expanded(
                child: _Shortcut(
                  icon: Icons.flag_rounded,
                  label: l10n.goals,
                  onTap: () => _open(context, const GoalsPage()),
                ),
              ),
            ],
          ),
        ),
        if (pinned.isNotEmpty)
          SizedBox(
            height: _pinnedStripHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingStandard,
                  vertical: AppDimensions.paddingSmall),
              itemCount: pinned.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: AppDimensions.spacingMedium),
              itemBuilder: (context, index) {
                final goal = pinned[index];
                return SizedBox(
                  width: _pinnedCardWidth,
                  child: GoalCard(
                    compact: true,
                    progress: goalsVm.progressFor(goal),
                    currencySymbol: symbol,
                    onTap: () => openGoalDetail(context, goal.id),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  static void _open(BuildContext context, Widget page) {
    AppHaptics.lightImpact();
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class _Shortcut extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _Shortcut(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(AppDimensions.borderRadiusRegular);
    // Same surface as the search bar's filter button beside it on this
    // screen: the soft green tile with a faint outline and an accent icon.
    return Material(
      color: isDark
          ? AppColors.balanceCardDarkModePositive
          : AppColors.balanceCardLightModePositive,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.15),
          width: 1.4,
        ),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingStandard, vertical: 12),
          child: Row(
            children: [
              Icon(icon,
                  size: AppDimensions.iconSizeMedium,
                  color: AppAccent.of(context)),
              const SizedBox(width: AppDimensions.spacingSmall),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontWeight: AppTypography.fontWeightBold,
                    fontSize: AppTypography.fontSizeSmall,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  size: AppDimensions.iconSizeMedium,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
            ],
          ),
        ),
      ),
    );
  }
}
