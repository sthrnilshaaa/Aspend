import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:provider/provider.dart';

import '../../core/const/app_colors.dart';
import '../../core/view_models/theme_view_model.dart';

/// The nav bar's glass, shared with other floating glass controls so they
/// match. [tint] replaces the default glass color. With the app's
/// "Glass Blur Effects" setting off, the glass turns clear (no frost, no
/// tint) but keeps its liquid refraction.
LiquidGlassSettings navGlassSettings(BuildContext context, {Color? tint}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final blurOn =
      context.select<ThemeViewModel, bool>((vm) => vm.enableBlurEffects);
  // The specced light glass; a dark tint keeps icons legible in dark mode.
  final color =
      tint ?? (isDark ? const Color(0xCC121417) : const Color(0xC9E5EDFA));
  return LiquidGlassSettings(
    glassColor: blurOn ? color : Colors.transparent,
    blur: blurOn ? 16 : 0,
    thickness: 20,
    whitenStrength: blurOn && !isDark ? .3 : 0,
    // Tones down the rim shine (package defaults: 0.5 and 1.0).
    lightIntensity: isDark ? .15 : .3,
    fresnelStrength: isDark ? .3 : .6,
  );
}

class GlassNavDestination {
  const GlassNavDestination(this.icon, this.activeIcon, this.label);

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// iOS-26 style floating liquid-glass tab bar.
/// All motion (indicator spring, jelly drag, glow, blending) comes from
/// [GlassTabBar.bottom].
class GlassBottomNavigation extends StatelessWidget
    implements PreferredSizeWidget {
  const GlassBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.destinations,
    required this.tabSemanticLabel,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final List<GlassNavDestination> destinations;
  final String Function(String label) tabSemanticLabel;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    // Vibrant green in dark mode; the deep step keeps it readable on the
    // white indicator in light mode.
    final selected = isDark ? AppColors.accentGreen : AppColors.accentGreenDeep;

    // Needed so the labels don't fall back to the yellow-underline debug style.
    return Material(
      type: MaterialType.transparency,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          // Old bar width (310) plus the 20px side padding on each side.
          constraints: const BoxConstraints(maxWidth: 350),
          child: GlassTabBar.bottom(
            selectedIndex: selectedIndex,
            onTabSelected: onTabSelected,
            horizontalPadding: 20,
            verticalPadding: 8,
            spacing: 12,
            barHeight: 64,
            settings: navGlassSettings(context),
            // Standard is a flat tint at rest; premium refracts all the time,
            // not only while the bar is pressed.
            quality: GlassQuality.premium,
            indicatorColor: isDark ? Colors.white12 : Colors.white,
            selectedIconColor: selected,
            unselectedIconColor: scheme.onSurfaceVariant,
            selectedLabelColor: selected,
            unselectedLabelColor: scheme.onSurfaceVariant,
            textStyle:
                (theme.textTheme.labelSmall ?? const TextStyle()).copyWith(
              fontSize: 11,
              height: 16 / 11,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.none,
            ),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            tabs: [
              for (final d in destinations)
                GlassTab(
                  icon: Icon(d.icon),
                  activeIcon: Icon(d.activeIcon),
                  label: d.label,
                  semanticLabel: tabSemanticLabel(d.label),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
