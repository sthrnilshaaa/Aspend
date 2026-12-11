import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/utils/app_haptics.dart';
import '../core/view_models/goal_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/goal_card.dart';
import '../widgets/goal_form_sheet.dart';
import 'goal_detail_page.dart';

/// Every goal, pinned ones first, each with its progress.
class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    final goalsVm = context.watch<GoalViewModel>();
    final goals = goalsVm.goals;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          AppHaptics.mediumImpact();
          showGoalFormSheet(context);
        },
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addGoal),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.goals,
            centerTitle: true,
            leading: const GlassBackButton(),
          ),
          if (goals.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                icon: Icons.flag_rounded,
                title: l10n.goalNoGoalsTitle,
                description: l10n.goalNoGoalsDesc,
                accentColor: AppColors.accentIndigo,
              ),
            )
          else
            SliverPadding(
              // Bottom space keeps the last card clear of the FAB.
              padding: const EdgeInsets.fromLTRB(
                  AppDimensions.paddingStandard,
                  AppDimensions.paddingStandard,
                  AppDimensions.paddingStandard,
                  96),
              sliver: SliverList.separated(
                itemCount: goals.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppDimensions.spacingMedium),
                itemBuilder: (context, index) {
                  final goal = goals[index];
                  return GoalCard(
                    progress: goalsVm.progressFor(goal),
                    currencySymbol: symbol,
                    onTap: () => openGoalDetail(context, goal.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

void openGoalDetail(BuildContext context, String goalId) {
  AppHaptics.lightImpact();
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => GoalDetailPage(goalId: goalId)),
  );
}
