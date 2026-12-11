import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/utils/money_format.dart';
import 'analytics_style.dart';

/// Spending per day of the week. The heaviest day is drawn in the accent
/// and the rest recede, because the point of the chart is that one day.
class WeekdayChart extends StatelessWidget {
  /// Seven totals, Monday first.
  final List<double> totals;
  final String currencySymbol;
  final double height;

  const WeekdayChart({
    super.key,
    required this.totals,
    required this.currencySymbol,
    this.height = 160,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final accent = Theme.of(context).colorScheme.primary;
    final peak = totals.reduce((a, b) => a > b ? a : b);
    final maxY = AnalyticsStyle.niceCeiling(peak);
    // 5 Jan 2026 is a Monday; used only to get localised weekday names.
    String name(int i, {bool long = false}) => (long
            ? DateFormat.EEEE(locale)
            : DateFormat.E(locale))
        .format(DateTime(2026, 1, 5 + i));

    return SizedBox(
      height: height,
      child: BarChart(
        BarChartData(
          maxY: maxY,
          minY: 0,
          alignment: BarChartAlignment.spaceAround,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: maxY / 2,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: AnalyticsStyle.rule(context), strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(name(value.toInt()),
                      style: AnalyticsStyle.axisLabel(context)),
                ),
              ),
            ),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Theme.of(context).colorScheme.surface,
              tooltipBorder: BorderSide(color: AnalyticsStyle.rule(context)),
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipItem: (group, _, rod, __) => BarTooltipItem(
                '${name(group.x, long: true)}\n'
                '${MoneyFormat.compact(rod.toY, currencySymbol)}',
                AnalyticsStyle.tooltip(context),
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < 7; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: totals[i],
                    width: 18,
                    color: peak > 0 && totals[i] == peak
                        ? accent
                        : AnalyticsStyle.deEmphasis(context),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
