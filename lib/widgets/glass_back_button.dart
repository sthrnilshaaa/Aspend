import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/const/app_assets.dart';
import '../core/const/app_dimensions.dart';
import '../core/utils/app_haptics.dart';

/// The round outlined back button used as a [GlassAppBar] `leading`.
class GlassBackButton extends StatelessWidget {
  const GlassBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        AppHaptics.lightImpact();
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.only(left: AppDimensions.paddingSmall * 2),
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: theme.dividerColor.withValues(alpha: 0.1),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: SvgPicture.asset(SvgAppIcons.backButtonIcon),
            ),
          ),
        ),
      ),
    );
  }
}
