import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/const/app_colors.dart';
import '../../core/const/app_dimensions.dart';
import '../../core/const/app_typography.dart';
import '../modern_card.dart';
import 'analytics_style.dart';

/// One headline figure: a label, the value, and — when there is a previous
/// period to compare with — how it changed.
class KpiTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  /// Tint of the small icon badge only; the value stays in normal ink.
  final Color color;

  /// Relative change against the previous period (0.12 = up 12%).
  final double? change;

  /// Whether a rise is good news (income) or bad news (spending). Decides
  /// the colour of the change, never its arrow.
  final bool upIsGood;

  final String? caption;
  final VoidCallback? onTap;

  const KpiTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.change,
    this.upIsGood = true,
    this.caption,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final muted = AnalyticsStyle.mutedText(context);
    final change = this.change;

    Widget? footer;
    if (change != null) {
      final percent = (change.abs() * 100).round();
      final up = change > 0;
      final flat = percent == 0;
      final good = flat ? null : (up == upIsGood);
      final tone = good == null
          ? muted
          : good
              ? AnalyticsStyle.income(context)
              : AnalyticsStyle.spending(context);
      // The arrow says the direction and the colour says whether that is
      // good, so neither is carried by colour alone.
      footer = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            flat
                ? Icons.remove_rounded
                : up
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
            size: 12,
            color: tone,
          ),
          const SizedBox(width: 2),
          Flexible(
            child: Text(
              caption == null ? '$percent%' : '$percent% $caption',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: 11,
                fontWeight: AppTypography.fontWeightSemiBold,
                color: muted,
              ),
            ),
          ),
        ],
      );
    } else if (caption != null) {
      footer = Text(
        caption!,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.dmSans(fontSize: 11, color: muted),
      );
    }

    return InkWell(
      borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      onTap: onTap,
      child: ModernCard(
        borderRadius: AppDimensions.borderRadiusMedium,
        padding: const EdgeInsets.all(AppDimensions.paddingStandard - 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(icon, size: 14, color: color),
                ),
                const SizedBox(width: 8),
                Expanded(
                  // Shrinks a long label slightly rather than cutting it.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeXSmall,
                        fontWeight: AppTypography.fontWeightSemiBold,
                        color: muted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingSmall + 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeLarge,
                  fontWeight: AppTypography.fontWeightExtraBold,
                ),
              ),
            ),
            const SizedBox(height: 2),
            // Reserved even when empty so tiles in a row keep one height.
            SizedBox(height: 16, child: footer),
          ],
        ),
      ),
    );
  }
}

/// Tints for the four headline tiles.
class KpiColors {
  KpiColors._();
  static const Color net = AppColors.accentIndigo;
  static const Color average = AppColors.accentAmber;
}
