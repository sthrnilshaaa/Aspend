import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../core/const/app_typography.dart';

/// Colours and text styles shared by the analytics charts.
///
/// The income/spending pair keeps the app's green-for-in, red-for-out
/// meaning but uses steps picked for charts: each pair was checked for
/// lightness, chroma and contrast against its surface, and for separation
/// under colour-vision deficiency. Red and green stay close for some
/// viewers, so the charts never rely on colour alone — there is always a
/// legend, a fixed left/right order and values in the tooltip.
class AnalyticsStyle {
  AnalyticsStyle._();

  static const Color _incomeLight = Color(0xFF1BAF7A);
  static const Color _spendingLight = Color(0xFFE34948);
  static const Color _incomeDark = Color(0xFF199E70);
  static const Color _spendingDark = Color(0xFFE66767);

  static bool _dark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color income(BuildContext context) =>
      _dark(context) ? _incomeDark : _incomeLight;

  static Color spending(BuildContext context) =>
      _dark(context) ? _spendingDark : _spendingLight;

  /// Recessive ink for the bars that are context, not the point.
  static Color deEmphasis(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.18);

  /// Hairline for grid and axis rules: solid and quiet.
  static Color rule(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08);

  static Color mutedText(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);

  static TextStyle axisLabel(BuildContext context) => GoogleFonts.dmSans(
        fontSize: 10,
        fontWeight: AppTypography.fontWeightSemiBold,
        color: mutedText(context),
      );

  static TextStyle tooltip(BuildContext context) => GoogleFonts.dmSans(
        fontSize: AppTypography.fontSizeXSmall,
        fontWeight: AppTypography.fontWeightBold,
        color: Theme.of(context).colorScheme.onSurface,
      );

  /// Widest a column may be drawn; any slack in its slot is left as air.
  static const double maxBarWidth = 24;

  /// Short axis figure: 950, 1.2K, 3.4M.
  static String compact(double value, String locale) =>
      NumberFormat.compact(locale: locale).format(value);

  /// A round upper bound a little above [max], so the tallest bar doesn't
  /// touch the top and the axis ticks land on clean numbers.
  static double niceCeiling(double max) {
    if (max <= 0) return 100;
    var magnitude = 1.0;
    while (magnitude * 10 <= max) {
      magnitude *= 10;
    }
    for (final step in const [1.0, 1.5, 2.0, 2.5, 4.0, 5.0, 8.0, 10.0]) {
      if (step * magnitude >= max * 1.05) return step * magnitude;
    }
    return magnitude * 10;
  }
}
