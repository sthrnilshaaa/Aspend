import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/const/app_dimensions.dart';
import '../../core/utils/analytics_calculator.dart';
import '../../core/utils/money_format.dart';
import '../../l10n/generated/app_localizations.dart';
import 'analytics_card.dart';
import 'analytics_style.dart';

/// Income and spending side by side for each slice of the period.
class FlowBarChart extends StatelessWidget {
  final List<FlowBucket> buckets;
  final String currencySymbol;
  final double height;

  const FlowBarChart({
    super.key,
    required this.buckets,
    required this.currencySymbol,
    this.height = 220,
  });

  /// The axis label for a bucket, in the form its size calls for.
  static String labelFor(FlowBucket bucket, String locale) {
    final d = bucket.start;
    switch (bucket.unit) {
      case BucketUnit.hours:
        return DateFormat.j(locale).format(d);
      case BucketUnit.day:
        return DateFormat.E(locale).format(d);
      case BucketUnit.weekOfMonth:
        final last = DateTime(d.year, d.month + 1, 0).day;
        final end = (d.day + 6).clamp(1, last);
        return end == d.day ? '${d.day}' : '${d.day}–$end';
      case BucketUnit.month:
        return DateFormat.MMM(locale).format(d);
      case BucketUnit.year:
        return DateFormat.y(locale).format(d);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final incomeColor = AnalyticsStyle.income(context);
    final spendingColor = AnalyticsStyle.spending(context);

    final peak = buckets.fold(
        0.0,
        (m, b) => [m, b.income, b.spending].reduce((a, c) => a > c ? a : c));
    final maxY = AnalyticsStyle.niceCeiling(peak);
    // With many columns only some labels fit; show an even subset.
    final labelEvery = (buckets.length / 6).ceil().clamp(1, 12);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: AppDimensions.spacingStandard,
          runSpacing: AppDimensions.spacingXSmall,
          children: [
            LegendEntry(color: incomeColor, label: l10n.income),
            LegendEntry(color: spendingColor, label: l10n.expenses),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingMedium),
        SizedBox(
          height: height,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Two rods and a 2px gap per group; never wider than the cap,
              // and thinner when the slot is narrow.
              final slot = constraints.maxWidth / (buckets.length + 1);
              final rod = ((slot - 2) / 2 * 0.7)
                  .clamp(3.0, AnalyticsStyle.maxBarWidth);

              BarChartRodData bar(double value, Color color) => BarChartRodData(
                    toY: value,
                    color: color,
                    width: rod,
                    // Rounded at the data end, square on the baseline.
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  );

              return BarChart(
                BarChartData(
                  maxY: maxY,
                  minY: 0,
                  alignment: BarChartAlignment.spaceAround,
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: maxY / 4,
                    getDrawingHorizontalLine: (_) => FlLine(
                        color: AnalyticsStyle.rule(context), strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        interval: maxY / 4,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text(
                            AnalyticsStyle.compact(value, locale),
                            style: AnalyticsStyle.axisLabel(context),
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 26,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 ||
                              i >= buckets.length ||
                              i % labelEvery != 0) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(labelFor(buckets[i], locale),
                                style: AnalyticsStyle.axisLabel(context)),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) =>
                          Theme.of(context).colorScheme.surface,
                      tooltipBorder:
                          BorderSide(color: AnalyticsStyle.rule(context)),
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItem: (group, _, rod, rodIndex) =>
                          BarTooltipItem(
                        '${labelFor(buckets[group.x], locale)}\n'
                        '${rodIndex == 0 ? l10n.income : l10n.expenses}: '
                        '${MoneyFormat.compact(rod.toY, currencySymbol)}',
                        AnalyticsStyle.tooltip(context),
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < buckets.length; i++)
                      BarChartGroupData(
                        x: i,
                        barsSpace: 2,
                        barRods: [
                          bar(buckets[i].income, incomeColor),
                          bar(buckets[i].spending, spendingColor),
                        ],
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
