import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'analytics/analytics_style.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/money_format.dart';
import '../core/utils/trend_calculator.dart';
import '../l10n/generated/app_localizations.dart';
import 'modern_card.dart';

/// A line of income minus spending accumulating over the selected period,
/// with the savings rate and — when a previous period exists to compare
/// with — how spending changed against it.
class NetFlowCard extends StatelessWidget {
  final List<NetFlowPoint> points;
  final String currencySymbol;
  final double? savingsRate;

  /// Null for ranges with no "previous period" (All time).
  final PeriodComparison? comparison;

  const NetFlowCard({
    super.key,
    required this.points,
    required this.currencySymbol,
    required this.savingsRate,
    required this.comparison,
  });

  static String _percent(double ratio) {
    final value = (ratio * 100).round();
    return '${value > 0 ? '+' : ''}$value%';
  }

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final end = points.last.cumulative;
    final color = end >= 0
        ? AnalyticsStyle.income(context)
        : AnalyticsStyle.spending(context);

    final values = points.map((p) => p.cumulative);
    var minY = values.reduce((a, b) => a < b ? a : b);
    var maxY = values.reduce((a, b) => a > b ? a : b);
    if (minY > 0) minY = 0;
    if (maxY < 0) maxY = 0;
    // A flat line would otherwise give the chart a zero-height range.
    final pad = (maxY - minY).abs() < 1 ? 1.0 : (maxY - minY) * 0.1;

    final change = comparison?.change;

    return ModernCard(
      padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.netFlowTitle,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeMedium,
                    fontWeight: AppTypography.fontWeightExtraBold,
                  ),
                ),
              ),
              Text(
                '${end >= 0 ? '+' : '-'}'
                '${MoneyFormat.compact(end.abs(), currencySymbol)}',
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeMedium,
                  fontWeight: AppTypography.fontWeightExtraBold,
                  color: color,
                ),
              ),
            ],
          ),
          Text(
            l10n.netFlowDesc,
            style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeXSmall, color: muted),
          ),
          const SizedBox(height: AppDimensions.spacingStandard),
          SizedBox(
            height: 160,
            child: points.length < 2
                ? Center(
                    child: Text(l10n.netFlowNeedsMoreDays,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(color: muted)),
                  )
                : LineChart(
                    LineChartData(
                      minY: minY - pad,
                      maxY: maxY + pad,
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      extraLinesData: ExtraLinesData(horizontalLines: [
                        HorizontalLine(
                          y: 0,
                          color: AnalyticsStyle.rule(context),
                          strokeWidth: 1,
                        ),
                      ]),
                      lineTouchData: LineTouchData(
                        touchTooltipData: LineTouchTooltipData(
                          getTooltipColor: (_) => theme.colorScheme.surface,
                          getTooltipItems: (spots) => [
                            for (final spot in spots)
                              LineTooltipItem(
                                '${DateFormat.MMMd(locale).format(points[spot.spotIndex].day)}\n'
                                '${MoneyFormat.compact(spot.y, currencySymbol)}',
                                GoogleFonts.dmSans(
                                  fontWeight: AppTypography.fontWeightBold,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                          ],
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: [
                            for (var i = 0; i < points.length; i++)
                              FlSpot(i.toDouble(), points[i].cumulative),
                          ],
                          isCurved: true,
                          preventCurveOverShooting: true,
                          color: color,
                          barWidth: 2,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                color.withValues(alpha: 0.12),
                                color.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          if (savingsRate != null || change != null) ...[
            const SizedBox(height: AppDimensions.spacingStandard),
            Wrap(
              spacing: AppDimensions.spacingMedium,
              runSpacing: AppDimensions.spacingSmall,
              children: [
                if (savingsRate != null)
                  _Insight(
                    label: l10n.savingsRate,
                    value: '${(savingsRate! * 100).round()}%',
                    color: savingsRate! >= 0
                        ? AnalyticsStyle.income(context)
                        : AnalyticsStyle.spending(context),
                  ),
                if (change != null)
                  _Insight(
                    label: l10n.spendingVsPrevious,
                    value: _percent(change),
                    // Spending going up is the bad direction.
                    color: change > 0
                        ? AnalyticsStyle.spending(context)
                        : AnalyticsStyle.income(context),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Insight extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _Insight(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeXSmall,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spacingSmall),
          Text(
            value,
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeSmall,
              fontWeight: AppTypography.fontWeightExtraBold,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
