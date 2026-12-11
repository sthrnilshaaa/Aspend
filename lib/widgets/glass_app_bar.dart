import 'dart:ui';
import 'package:aspends_tracker/core/utils/blur_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/const/app_dimensions.dart';
import '../core/utils/responsive_utils.dart';

class GlassAppBar extends StatelessWidget {
  final String title;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool floating;

  final Widget? leading;
  final bool automaticallyImplyLeading;

  /// False lets the bar scroll away with the content.
  final bool pinned;

  /// False when something above already covers the status bar, so the bar
  /// shouldn't add its own top padding.
  final bool primary;

  const GlassAppBar({
    super.key,
    required this.title,
    this.actions,
    this.floating = true,
    this.centerTitle = false,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.pinned = true,
    this.primary = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverAppBar(
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingStandard,
          ),
          child: Container(
            color: theme.dividerColor.withValues(alpha: 0.1),
            height: 1,
          ),
        ),
      ),
      toolbarHeight: ResponsiveUtils.isMobile(context) ? 80 : 80,
      expandedHeight: ResponsiveUtils.isMobile(context) ? 80 : 80,
      floating: floating,
      pinned: pinned,
      primary: primary,
      scrolledUnderElevation: 0.0,
      elevation: 0,
      backgroundColor: Colors.transparent,
      actions: actions,
      leading: leading,
      leadingWidth: 70,
      titleSpacing: 4,
      centerTitle: centerTitle,
      title: Text(
        title,
        style: GoogleFonts.dmSans(
          fontSize: ResponsiveUtils.getResponsiveFontSize(context,
              mobile: 20, tablet: 24, desktop: 28),
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
      ),
      automaticallyImplyLeading: automaticallyImplyLeading,
      flexibleSpace: Stack(
        fit: StackFit.expand,
        children: [
          // Persistent Glass Effect Layer
          ClipRRect(
            child: ConditionalBackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                decoration: BoxDecoration(
                 
                  color: theme.colorScheme.surface.withValues(alpha: 0.15),
                ),
              ),
            ),
          ),
          const FlexibleSpaceBar(
            centerTitle: false,
          ),
        ],
      ),
    );
  }
}
