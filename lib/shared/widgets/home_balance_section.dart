import 'package:flutter/material.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/view_models/transaction_view_model.dart';
import '../../core/const/app_dimensions.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/tour_target.dart';
import '../../widgets/wallet_carousel.dart';
import '../../l10n/generated/app_localizations.dart';
import './home_budget_progress.dart';
import './home_plan_section.dart';

class HomeBalanceSection extends StatelessWidget {
  final TransactionViewModel viewModel;

  /// Owned by the page so the tour can swipe it to demo the account cards.
  final PageController walletController;

  /// Tour stops: the balance card (tap for details, long-press to edit) and
  /// the swipeable carousel as a whole (the account cards).
  final GlobalKey showcaseKey;
  final GlobalKey walletsKey;

  const HomeBalanceSection({
    super.key,
    required this.viewModel,
    required this.walletController,
    required this.showcaseKey,
    required this.walletsKey,
  });

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = !ResponsiveUtils.isMobile(context);
    final balanceCard = BalanceCard(
      balance: viewModel.totalBalance,
      onBalanceUpdate: (newBalance) => viewModel.updateBalance(newBalance),
    );
    final l10n = AppLocalizations.of(context)!;
    final walletCarousel = TourTarget(
      stopKey: walletsKey,
      title: l10n.tourWalletsTitle,
      description: l10n.tourWalletsDesc,
      radius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
      child: WalletCarousel(
        controller: walletController,
        totalCard: TourTarget(
          stopKey: showcaseKey,
          title: l10n.tourBalanceCardTitle,
          description: l10n.tourBalanceCardDesc,
          radius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
          child: balanceCard,
        ),
      ),
    );

    return SliverToBoxAdapter(
      child: Column(
        children: [
          const SizedBox(
            height: AppDimensions.paddingSmall,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingStandard,
            ),
            child: isLargeScreen
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: walletCarousel,
                      ),
                      Expanded(
                        flex: 1,
                        child: HomeBudgetProgress(
                          viewModel: viewModel,
                          isCompact: true,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      walletCarousel,
                      HomeBudgetProgress(
                        viewModel: viewModel,
                      ),
                    ],
                  ),
          ),
          const HomePlanSection(),
        ],
      ),
    );
  }
}
