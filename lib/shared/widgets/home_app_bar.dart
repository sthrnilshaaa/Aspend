import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../core/const/app_dimensions.dart';
import '../../core/const/app_assets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/glass_app_bar.dart';
import '../../widgets/tour_target.dart';
import '../../screens/detection_history_page.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';

class HomeAppBar extends StatelessWidget {
  /// Tour stop for the auto-detection button.
  final GlobalKey detectionKey;
  final bool isDark;
  final double turns;
  final bool isSyncing;
  final VoidCallback onLeadingTap;

  const HomeAppBar({
    super.key,
    required this.detectionKey,
    required this.isDark,
    required this.turns,
    required this.isSyncing,
    required this.onLeadingTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassAppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      floating: false,
      // Scrolls away with the page; only the search header stays pinned.
      pinned: false,
      primary: false,
      title: AppLocalizations.of(context)!.appNameShort,
      leading: GestureDetector(
        onTap: onLeadingTap,
        child: Padding(
          padding: const EdgeInsets.only(
              left: AppDimensions.paddingSmall + AppDimensions.paddingSmall),
          child: AnimatedRotation(
            turns: turns,
            duration: const Duration(seconds: 1),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.dividerColor.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: SvgPicture.asset(
                    SvgAppIcons.appBarIcon,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: isSyncing
              // In an app that markets itself as fully offline, an
              // unexplained spinner reads as "is this talking to a server?"
              // — the tooltip says what it's actually doing: reading the
              // on-device SMS/notification queue, nothing leaves the phone.
              ? Tooltip(
                  message: AppLocalizations.of(context)!.syncingTooltip,
                  child: const SizedBox(
                    width: 50,
                    height: 50,
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ),
                )
              : TourTarget(
                  stopKey: detectionKey,
                  title: AppLocalizations.of(context)!.tourDetectionTitle,
                  description: AppLocalizations.of(context)!.tourDetectionDesc,
                  circle: true,
                  child: Tooltip(
                    message: AppLocalizations.of(context)!.autoDetection,
                    child: GestureDetector(
                      onTap: () {
                        AppHaptics.lightImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const DetectionHistoryPage()),
                        );
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color:
                              theme.colorScheme.surface.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.dividerColor.withValues(alpha: 0.1),
                            width: 1.3,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: SvgPicture.asset(
                            SvgAppIcons.notificationLogoIcon,
                            colorFilter: ColorFilter.mode(
                                theme.colorScheme.onSurface, BlendMode.srcIn),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
