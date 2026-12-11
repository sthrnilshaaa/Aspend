import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import '../services/tour_service.dart';
import '../view_models/liquid_navbar_view_model.dart';

/// Plays a tab's one-time tour the first time that tab is actually the
/// visible one.
///
/// Every tab lives in the root [IndexedStack] from launch, so "built" says
/// nothing about "on screen". This waits for the nav bar to select the tab,
/// then for it to settle (see [TourService.untilSettled]) before
/// pointing at anything.
mixin TabTourMixin<T extends StatefulWidget> on State<T> {
  /// The tour this tab plays.
  Tour get tour;

  /// This tab's position in the nav bar.
  int get tabIndex;

  /// The stops to point at, read once the tab has settled. Stops whose target
  /// isn't built (e.g. the first row of an empty list) are skipped for you.
  List<TourStop> buildTourStops();

  bool _tourAttempted = false;

  /// Call from `build()`.
  void maybeStartTour() {
    final isActive = context.select<LiquidNavbarViewModel, bool>(
        (vm) => vm.currentIndex == tabIndex);
    if (_tourAttempted || !isActive) return;
    _tourAttempted = true;
    TourService.play(
      tour,
      context: context,
      isActive: _isTabActive,
      stops: buildTourStops,
    ).then((handled) {
      // The user left the tab before it settled: try again next time.
      if (!handled) _tourAttempted = false;
    });
  }

  bool _isTabActive() =>
      mounted &&
      context.read<LiquidNavbarViewModel>().currentIndex == tabIndex;
}
