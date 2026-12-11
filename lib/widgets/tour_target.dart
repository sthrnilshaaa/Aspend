import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showcaseview/showcaseview.dart';
import '../core/const/app_colors.dart';
import '../core/const/tour_style.dart';
import '../core/services/tour_service.dart';
import '../l10n/generated/app_localizations.dart';

/// A pointer-hint target: a [Showcase] wearing the tour's shared look, so a
/// call site only says what it points at and what to tell the user.
class TourTarget extends StatelessWidget {
  const TourTarget({
    super.key,
    required this.stopKey,
    required this.title,
    required this.description,
    required this.child,
    this.radius,
    this.circle = false,
    this.padding = EdgeInsets.zero,
    this.autoScroll = false,
    this.warning = false,
  });

  /// The key listed in a [TourStop].
  final GlobalKey stopKey;
  final String title;
  final String description;
  final Widget child;

  /// Corner radius of the highlight; match the target's own.
  final BorderRadius? radius;

  /// Round highlight, for circular buttons.
  final bool circle;

  /// Breathing room around the highlight.
  final EdgeInsets padding;

  /// Scroll the target into view when its stop starts. Leave off for anything
  /// pinned or fixed (app bars, pinned headers, FABs): revealing those would
  /// scroll the page for no reason.
  final bool autoScroll;

  /// Red tooltip for the one destructive gesture in a tour.
  final bool warning;

  @override
  Widget build(BuildContext context) {
    return Showcase(
      key: stopKey,
      title: title,
      description: description,
      titleTextStyle: TourStyle.title(color: warning ? Colors.white : Colors.black),
      descTextStyle:
          TourStyle.description(color: warning ? Colors.white : Colors.black87),
      tooltipBackgroundColor: warning ? AppColors.accentRed : Colors.white,
      targetShapeBorder: circle
          ? const CircleBorder()
          : const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
      targetBorderRadius: radius,
      targetPadding: padding,
      enableAutoScroll: autoScroll,
      child: child,
    );
  }
}

/// "Skip" under every tour tooltip; hidden (but still taking its space, so
/// Next stays put) on the last stop.
class TourSkipButton extends StatelessWidget {
  const TourSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    final view = ShowcaseView.get();
    final isLast = TourService.isLastStop(view.getActiveShowcaseKey);
    return Visibility(
      visible: !isLast,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      child: TextButton(
        onPressed: view.dismiss,
        style: TextButton.styleFrom(
          foregroundColor: Colors.black87,
          minimumSize: Size.zero,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          textStyle:
              GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        child: Text(AppLocalizations.of(context)!.skip),
      ),
    );
  }
}

/// "Next" under every tour tooltip; "Done" on the last stop.
class TourNextButton extends StatelessWidget {
  const TourNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final view = ShowcaseView.get();
    final isLast = TourService.isLastStop(view.getActiveShowcaseKey);
    return FilledButton(
      onPressed: view.next,
      style: FilledButton.styleFrom(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        minimumSize: Size.zero,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const StadiumBorder(),
        textStyle: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.bold),
      ),
      child: Text(isLast ? l10n.done : l10n.next),
    );
  }
}
