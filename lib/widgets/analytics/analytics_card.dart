import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/const/app_dimensions.dart';
import '../../core/const/app_typography.dart';
import '../modern_card.dart';
import 'analytics_style.dart';

/// The frame every analytics chart sits in: a title, an optional line
/// saying what is plotted, an optional trailing control, then the chart.
class AnalyticsCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;

  const AnalyticsCard({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ModernCard(
      padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeMedium,
                        fontWeight: AppTypography.fontWeightExtraBold,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeXSmall,
                          color: AnalyticsStyle.mutedText(context),
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: AppDimensions.spacingStandard),
          child,
        ],
      ),
    );
  }
}

/// A coloured swatch with its label — one entry of a chart legend. The
/// label is ordinary text; only the swatch carries the series colour.
class LegendEntry extends StatelessWidget {
  final Color color;
  final String label;

  const LegendEntry({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: AppTypography.fontSizeXSmall,
            fontWeight: AppTypography.fontWeightSemiBold,
            color: AnalyticsStyle.mutedText(context),
          ),
        ),
      ],
    );
  }
}
