import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import '../shared/widgets/glass_bottom_navigation.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import '../core/const/app_typography.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';

class GlassActionButton extends StatelessWidget {
  final dynamic icon;
  final String? label;
  final Color color;
  final VoidCallback onTap;

  const GlassActionButton({
    super.key,
    required this.icon,
    this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ZoomTapAnimation(
      onTap: () {
        AppHaptics.lightImpact();
        onTap();
      },
      // Same liquid-glass surface and rim as the bottom nav bar.
      child: AdaptiveGlass(
        shape: const LiquidOval(),
        settings:
            navGlassSettings(context, tint: color.withValues(alpha: 0.15)),
        child: Container(
          width: 60,
          height: 60,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              icon is String
                  ? SvgPicture.asset(
                      icon,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                      width: 20,
                      height: 20,
                    )
                  : Icon(
                      icon,
                      color: color,
                      size: 30,
                      // fill: 1,
                      // weight: 1,
                      weight: 30,
                    ),
              if (label != null && label!.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(
                  label!,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeSmall,
                    fontWeight: AppTypography.fontWeightBold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class GlassFab extends StatelessWidget {
  final List<Widget> children;
  final double marginBottom;

  const GlassFab({
    super.key,
    required this.children,
    this.marginBottom = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: marginBottom),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: children,
        ),
      ),
    );
  }
}
