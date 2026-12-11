import 'package:flutter/material.dart';
import '../shared/widgets/bottom_inset.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/transaction.dart';
import '../core/services/tour_service.dart';
import '../core/utils/analytics_calculator.dart';
import '../core/theme/app_accent.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/money_format.dart';
import '../core/utils/tab_tour_mixin.dart';
import '../core/utils/trend_calculator.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/analytics/analytics_card.dart';
import '../widgets/analytics/analytics_style.dart';
import '../widgets/analytics/category_breakdown.dart';
import '../widgets/analytics/flow_bar_chart.dart';
import '../widgets/analytics/kpi_tile.dart';
import '../widgets/analytics/weekday_chart.dart';
import '../widgets/empty_state_illustrations.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/modern_card.dart';
import '../widgets/net_flow_card.dart';
import '../widgets/tour_target.dart';
import '../widgets/transaction_tile.dart';

/// The analytics tab: headline figures for a period the user can browse,
/// how income and spending moved through it, where the money went, and the
/// transactions behind it all.
class ChartPage extends StatefulWidget {
  const ChartPage({super.key});

  @override
  State<ChartPage> createState() => _ChartPageState();
}

class _ChartPageState extends State<ChartPage> with TabTourMixin {
  final GlobalKey _tourRangeKey = GlobalKey();
  final GlobalKey _tourStatsKey = GlobalKey();
  final GlobalKey _tourChartsKey = GlobalKey();

  /// Widest the content grows; beyond this it is centred.
  static const double _maxContentWidth = 1200;

  /// From this width the charts sit in two columns.
  static const double _twoColumnWidth = 840;

  /// From this width the four headline tiles fit on one row.
  static const double _kpiRowWidth = 640;

  AnalyticsRange _range = AnalyticsRange.month;

  /// Any moment inside the period being shown.
  DateTime _anchor = DateTime.now();

  /// Wallet the figures are limited to; null is every wallet.
  String? _account;

  /// Category the history list is narrowed to.
  String? _category;

  @override
  Tour get tour => Tour.charts;

  @override
  int get tabIndex => 2;

  // With no transactions in the period only the range picker exists; the
  // other stops are dropped when their targets aren't built.
  @override
  List<TourStop> buildTourStops() => [
        TourStop(_tourRangeKey),
        TourStop(_tourStatsKey),
        TourStop(_tourChartsKey),
      ];

  void _setRange(AnalyticsRange range) {
    setState(() {
      _range = range;
      // A new kind of period starts from today, not wherever the old one
      // had been browsed to.
      _anchor = DateTime.now();
      _category = null;
    });
  }

  void _step(AnalyticsPeriod to) {
    AppHaptics.selectionClick();
    setState(() {
      _anchor = to.start;
      _category = null;
    });
  }

  String _periodLabel(AnalyticsPeriod period, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    switch (period.range) {
      case AnalyticsRange.day:
        return DateFormat.yMMMEd(locale).format(period.start);
      case AnalyticsRange.week:
        final last = period.endExclusive.subtract(const Duration(hours: 12));
        return '${DateFormat.MMMd(locale).format(period.start)} – '
            '${DateFormat.yMMMd(locale).format(last)}';
      case AnalyticsRange.month:
        return DateFormat.yMMMM(locale).format(period.start);
      case AnalyticsRange.year:
        return DateFormat.y(locale).format(period.start);
      case AnalyticsRange.all:
        return l10n.rangeAll;
    }
  }

  void _showTransactions(String title, List<Transaction> items) {
    if (items.isEmpty) return;
    AppHaptics.selectionClick();
    final theme = Theme.of(context);
    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, controller) => Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppDimensions.borderRadiusLarge)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.dividerColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingStandard),
                child: Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeRegular,
                    fontWeight: AppTypography.fontWeightExtraBold,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingStandard),
                  itemCount: items.length,
                  itemBuilder: (_, i) =>
                      TransactionTile(transaction: items[i], index: i),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    maybeStartTour();
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<ThemeViewModel>();
    final ledger = context.watch<TransactionViewModel>();
    final now = DateTime.now();

    // A wallet deleted while it was the filter falls back to all wallets.
    final accounts = settings.accounts;
    final account = accounts.contains(_account) ? _account : null;

    final period = AnalyticsPeriod.containing(_range, _anchor);
    final summary = AnalyticsCalculator.summarise(
      ledger.transactions,
      period,
      now: now,
      account: account,
      tree: settings.expenseTree,
    );
    final symbol = settings.currencySymbol;

    final category = _category;
    final history = category == null
        ? summary.transactions
        : summary.transactions
            .where((t) =>
                TrendCalculator.isSpending(t) &&
                settings.expenseTree.rootOf(t.category) == category)
            .toList();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              GlassAppBar(
                title: l10n.analytics,
                centerTitle: true,
                actions: [
                  if (accounts.length > 1)
                    _WalletMenu(
                      accounts: accounts,
                      selected: account,
                      onSelected: (value) => setState(() {
                        _account = value;
                        _category = null;
                      }),
                    ),
                  const SizedBox(width: AppDimensions.paddingSmall),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppDimensions.paddingStandard,
                      AppDimensions.paddingStandard,
                      AppDimensions.paddingStandard,
                      0),
                  // One card holds both period controls: which kind of
                  // period, and which one of that kind.
                  child: ModernCard(
                    borderRadius: AppDimensions.borderRadiusMedium,
                    padding: const EdgeInsets.all(6),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TourTarget(
                          stopKey: _tourRangeKey,
                          title: l10n.tourChartsRangeTitle,
                          description: l10n.tourChartsRangeDesc,
                          radius: BorderRadius.circular(
                              AppDimensions.borderRadiusSmall),
                          child: _RangeSegments(
                            selected: _range,
                            labels: {
                              AnalyticsRange.day: l10n.rangeDay,
                              AnalyticsRange.week: l10n.rangeWeek,
                              AnalyticsRange.month: l10n.rangeMonth,
                              AnalyticsRange.year: l10n.rangeYear,
                              AnalyticsRange.all: l10n.rangeAll,
                            },
                            onSelected: _setRange,
                          ),
                        ),
                        _PeriodNavigator(
                          label: _periodLabel(period, l10n),
                          onPrevious: period.isAllTime
                              ? null
                              : () => _step(period.previous),
                          onNext: period.isCurrent(now)
                              ? null
                              : () => _step(period.next),
                          onToday: period.isCurrent(now)
                              ? null
                              : () => _step(
                                  AnalyticsPeriod.containing(_range, now)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (summary.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    illustration: const ChartEmptyIllustration(
                        color: AppColors.accentAmber),
                    title: l10n.noDataFound,
                    description: l10n.analyticsDesc,
                    accentColor: AppColors.accentAmber,
                  ),
                )
              else ...[
                SliverPadding(
                  padding: const EdgeInsets.all(AppDimensions.paddingStandard),
                  sliver: SliverToBoxAdapter(
                    child: LayoutBuilder(
                      builder: (context, constraints) => _content(
                          context, constraints.maxWidth, summary, symbol),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingXStandard),
                  sliver: SliverToBoxAdapter(
                    child: _HistoryHeader(
                      count: history.length,
                      category: category,
                      onClear: () => setState(() => _category = null),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingStandard),
                  sliver: SliverList.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) => TransactionTile(
                        transaction: history[index], index: index),
                  ),
                ),
              ],
              // Clears the floating nav bar.
              SliverToBoxAdapter(
                  child: SizedBox(height: BottomInset.of(context) + 16)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, double width, AnalyticsSummary summary,
      String symbol) {
    final l10n = AppLocalizations.of(context)!;
    const gap = SizedBox(
        height: AppDimensions.spacingStandard,
        width: AppDimensions.spacingStandard);
    final hasPrevious = summary.previousSpending != null;
    final caption = hasPrevious ? l10n.vsPreviousPeriod : null;

    final tiles = <Widget>[
      KpiTile(
        label: l10n.income,
        value: MoneyFormat.compact(summary.income, symbol),
        icon: Icons.south_west_rounded,
        color: AnalyticsStyle.income(context),
        change: summary.incomeChange,
        caption: caption,
        onTap: () => _showTransactions(l10n.income,
            summary.transactions.where(TrendCalculator.isIncome).toList()),
      ),
      KpiTile(
        label: l10n.expenses,
        value: MoneyFormat.compact(summary.spending, symbol),
        icon: Icons.north_east_rounded,
        color: AnalyticsStyle.spending(context),
        change: summary.spendingChange,
        upIsGood: false,
        caption: caption,
        onTap: () => _showTransactions(l10n.expenses,
            summary.transactions.where(TrendCalculator.isSpending).toList()),
      ),
      KpiTile(
        label: l10n.netLabel,
        value: '${summary.net < 0 ? '-' : ''}'
            '${MoneyFormat.compact(summary.net.abs(), symbol)}',
        icon: Icons.account_balance_wallet_outlined,
        color: KpiColors.net,
        caption: summary.savingsRate == null
            ? null
            : '${l10n.savingsRate} ${(summary.savingsRate! * 100).round()}%',
      ),
      KpiTile(
        label: l10n.avgDailySpend,
        value: MoneyFormat.compact(summary.averagePerDay, symbol),
        icon: Icons.calendar_today_outlined,
        color: KpiColors.average,
        caption: l10n.transactionsCount(summary.transactions.length),
      ),
    ];

    Widget row(List<Widget> items) => IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) gap,
                Expanded(child: items[i]),
              ],
            ],
          ),
        );

    final kpis = TourTarget(
      stopKey: _tourStatsKey,
      title: l10n.tourChartsStatsTitle,
      description: l10n.tourChartsStatsDesc,
      radius: BorderRadius.circular(AppDimensions.borderRadiusMedium + 4),
      child: width >= _kpiRowWidth
          ? row(tiles)
          : Column(
              children: [row(tiles.sublist(0, 2)), gap, row(tiles.sublist(2))],
            ),
    );

    final flow = TourTarget(
      stopKey: _tourChartsKey,
      title: l10n.tourChartsTabsTitle,
      description: l10n.tourChartsTabsDesc,
      radius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
      child: AnalyticsCard(
        title: l10n.incomeVsSpendingTitle,
        child: FlowBarChart(buckets: summary.buckets, currencySymbol: symbol),
      ),
    );

    final categories = AnalyticsCard(
      title: l10n.spendingByCategoryTitle,
      subtitle: l10n.spendingByCategoryDesc,
      child: CategoryBreakdown(
        categories: summary.categories,
        currencySymbol: symbol,
        selected: _category,
        onSelected: (value) {
          AppHaptics.selectionClick();
          setState(() => _category = value);
        },
      ),
    );

    final netFlow = NetFlowCard(
      points: summary.netFlow,
      currencySymbol: symbol,
      savingsRate: summary.savingsRate,
      comparison: summary.previousSpending == null
          ? null
          : PeriodComparison(summary.spending, summary.previousSpending!),
    );

    final weekdays = summary.spending <= 0
        ? null
        : AnalyticsCard(
            title: l10n.weekdayTitle,
            subtitle: l10n.weekdayDesc,
            child: WeekdayChart(
                totals: summary.weekdaySpending, currencySymbol: symbol),
          );

    Widget stack(List<Widget?> cards) {
      final present = cards.whereType<Widget>().toList();
      return Column(
        children: [
          for (var i = 0; i < present.length; i++) ...[
            if (i > 0) gap,
            present[i],
          ],
        ],
      );
    }

    return Column(
      children: [
        kpis,
        gap,
        if (width >= _twoColumnWidth)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: stack([flow, netFlow])),
              gap,
              Expanded(flex: 2, child: stack([categories, weekdays])),
            ],
          )
        else
          stack([flow, categories, netFlow, weekdays]),
      ],
    );
  }
}

/// The five period kinds as equal segments that always fit the width —
/// nothing to scroll sideways to find.
class _RangeSegments extends StatelessWidget {
  final AnalyticsRange selected;
  final Map<AnalyticsRange, String> labels;
  final ValueChanged<AnalyticsRange> onSelected;

  const _RangeSegments({
    required this.selected,
    required this.labels,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = AppAccent.of(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: Row(
        children: [
          for (final entry in labels.entries)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (entry.key == selected) return;
                  AppHaptics.lightImpact();
                  onSelected(entry.key);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: entry.key == selected ? accent : Colors.transparent,
                    borderRadius: BorderRadius.circular(
                        AppDimensions.borderRadiusSmall - 3),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      entry.value,
                      maxLines: 1,
                      style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeSmall - 1,
                        fontWeight: entry.key == selected
                            ? AppTypography.fontWeightExtraBold
                            : AppTypography.fontWeightSemiBold,
                        color: entry.key == selected
                            ? AppAccent.onAccent(context)
                            : theme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Steps the period back and forward, with a shortcut back to today. The
/// arrows keep their place even when one is unavailable, so the label
/// stays centred and doesn't jump as the user steps.
class _PeriodNavigator extends StatelessWidget {
  final String label;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onToday;

  const _PeriodNavigator({
    required this.label,
    required this.onPrevious,
    required this.onNext,
    required this.onToday,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final muted =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    // All time has nothing to step through.
    final steppable = onPrevious != null;

    Widget arrow(IconData icon, String tooltip, VoidCallback? onPressed) =>
        Visibility(
          visible: steppable,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: IconButton(
            tooltip: tooltip,
            visualDensity: VisualDensity.compact,
            icon: Icon(icon),
            onPressed: onPressed,
          ),
        );

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          arrow(Icons.chevron_left_rounded, l10n.previousPeriod, onPrevious),
          Expanded(
            // Tapping the label is the way back to the current period.
            child: InkWell(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusSmall),
              onTap: onToday,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall,
                          fontWeight: AppTypography.fontWeightBold,
                        ),
                      ),
                    ),
                    if (onToday != null) ...[
                      const SizedBox(width: 6),
                      Tooltip(
                        message: l10n.jumpToCurrent,
                        child: Icon(Icons.restore_rounded,
                            size: 16, color: muted),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          arrow(Icons.chevron_right_rounded, l10n.nextPeriod, onNext),
        ],
      ),
    );
  }
}

/// App-bar control choosing which wallet the figures cover.
class _WalletMenu extends StatelessWidget {
  final List<String> accounts;
  final String? selected;
  final ValueChanged<String?> onSelected;

  const _WalletMenu({
    required this.accounts,
    required this.selected,
    required this.onSelected,
  });

  /// Stands in for "all wallets" in the menu, where null means "dismissed".
  static const String _all = '\u0000all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final filtered = selected != null;
    final accent = AppAccent.of(context);

    return PopupMenuButton<String>(
      tooltip: l10n.account,
      onSelected: (value) {
        AppHaptics.selectionClick();
        onSelected(value == _all ? null : value);
      },
      itemBuilder: (_) => [
        CheckedPopupMenuItem(
            value: _all, checked: !filtered, child: Text(l10n.allAccounts)),
        for (final a in accounts)
          CheckedPopupMenuItem(
              value: a, checked: a == selected, child: Text(a)),
      ],
      child: Container(
        constraints: const BoxConstraints(maxWidth: 140),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: filtered ? accent.withValues(alpha: 0.14) : null,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusFull),
          border: Border.all(
            color: filtered
                ? accent
                : theme.dividerColor.withValues(alpha: 0.15),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.account_balance_wallet_outlined, size: 16),
            // The name appears only while a wallet is selected, so the
            // control stays small next to the title otherwise.
            if (filtered) ...[
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  selected!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeXSmall,
                    fontWeight: AppTypography.fontWeightBold,
                  ),
                ),
              ),
            ],
            const Icon(Icons.arrow_drop_down_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}

class _HistoryHeader extends StatelessWidget {
  final int count;
  final String? category;
  final VoidCallback onClear;

  const _HistoryHeader({
    required this.count,
    required this.category,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(
          top: AppDimensions.paddingSmall, bottom: AppDimensions.paddingSmall),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${l10n.history} · ${l10n.transactionsCount(count)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeMedium,
                fontWeight: AppTypography.fontWeightExtraBold,
              ),
            ),
          ),
          if (category != null)
            InputChip(
              label: Text(category!),
              onDeleted: onClear,
              deleteButtonTooltipMessage: l10n.clear,
            ),
        ],
      ),
    );
  }
}
