import 'dart:async';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:showcaseview/showcaseview.dart';
import '../const/app_constants.dart';

/// The app's one-time pointer-hint tours. Each auto-plays the first time its
/// screen is opened; "Show tips again" in Settings clears them all.
enum Tour {
  home('tourSeen_home'),
  people('tourSeen_people'),
  personDetails('tourSeen_personDetails'),
  charts('tourSeen_charts'),
  settings('tourSeen_settings');

  const Tour(this.seenKey);

  /// Key in the Hive settings box. The first three predate this enum and are
  /// unchanged, so tips someone already dismissed stay dismissed.
  final String seenKey;
}

/// One stop on a tour: the [Showcase] key to point at, plus optional hooks
/// that run when the stop is shown and when it's left — used to demo
/// something (swipe a carousel) and then put the screen back.
class TourStop {
  const TourStop(this.key, {this.onEnter, this.onLeave});

  final GlobalKey key;
  final VoidCallback? onEnter;
  final VoidCallback? onLeave;
}

class TourService {
  TourService._();

  static _TourSession? _session;

  static Future<bool> hasSeen(Tour tour) async =>
      (await _box()).get(tour.seenKey, defaultValue: false) as bool;

  static Future<void> markSeen(Tour tour) async =>
      (await _box()).put(tour.seenKey, true);

  /// Clears every "seen" flag so all tours play again next time their screen
  /// opens — used by the "Show tips again" setting.
  static Future<void> resetAll() async {
    final box = await _box();
    for (final tour in Tour.values) {
      await box.put(tour.seenKey, false);
    }
  }

  static Future<Box> _box() => Hive.openBox(AppConstants.settingsBox);

  /// Whether [key] is the last stop of the tour now playing — its Next
  /// button reads "Done".
  static bool isLastStop(GlobalKey? key) =>
      key != null && _session?.stops.last.key == key;

  /// Plays [tour] once. Waits until the screen has stopped moving (see
  /// [untilSettled]) so every target is measured where it will actually be,
  /// then points at the [stops] that are on screen.
  ///
  /// [stops] is read after the wait, so it reflects what's really there —
  /// stops whose target isn't built (an empty list's first row, a hidden
  /// button) are dropped. [alsoWaitFor] holds the start for an animation the
  /// screen runs itself.
  ///
  /// Returns false only when the screen stopped being the active one while
  /// waiting, so the caller can try again next time; true when the tour
  /// started, was already seen, or had nothing to point at.
  static Future<bool> play(
    Tour tour, {
    required BuildContext context,
    required bool Function() isActive,
    required List<TourStop> Function() stops,
    Future<void>? alsoWaitFor,
  }) async {
    try {
      return await _play(tour, context, isActive, stops, alsoWaitFor);
    } catch (e) {
      // A tour is a nicety: log it, and report "handled" so a broken one
      // isn't retried on every rebuild.
      debugPrint('Could not play the ${tour.name} tour: $e');
      return true;
    }
  }

  static Future<bool> _play(
    Tour tour,
    BuildContext context,
    bool Function() isActive,
    List<TourStop> Function() stops,
    Future<void>? alsoWaitFor,
  ) async {
    if (await hasSeen(tour)) return true;
    if (!context.mounted) return false;
    await untilSettled(context);
    if (alsoWaitFor != null) await alsoWaitFor;
    if (!context.mounted || !isActive() || !_isCurrentRoute(context)) {
      return false;
    }

    final view = ShowcaseView.get();
    if (view.isShowcaseRunning) return false;
    final visible = [
      for (final stop in stops())
        if (view.isTargetRendered(stop.key)) stop,
    ];
    if (visible.isEmpty) return true;

    _session = _TourSession(view, visible);
    view.startShowCase([for (final stop in visible) stop.key]);
    await markSeen(tour);
    return true;
  }

  /// Completes once nothing is still sliding the screen into place: its route
  /// transition (a pushed page, the splash fade), a tab switch in the
  /// enclosing horizontal [PageView], and one painted frame after that.
  ///
  /// The showcase measures its target once, when a stop starts. Starting
  /// mid-slide locks in a position that's a few dozen pixels off by the time
  /// the screen comes to rest.
  static Future<void> untilSettled(BuildContext context) async {
    await _routeSettled(context);
    if (!context.mounted) return;
    await _tabSettled(context);
    await SchedulerBinding.instance.endOfFrame;
  }

  static bool _isCurrentRoute(BuildContext context) =>
      ModalRoute.of(context)?.isCurrent ?? true;

  static Future<void> _routeSettled(BuildContext context) {
    if (!context.mounted) return Future.value();
    final animation = ModalRoute.of(context)?.animation;
    if (animation == null || animation.isCompleted) return Future.value();

    final done = Completer<void>();
    void onStatus(AnimationStatus status) {
      if (status.isCompleted || status.isDismissed) {
        animation.removeStatusListener(onStatus);
        done.complete();
      }
    }

    animation.addStatusListener(onStatus);
    return done.future;
  }

  static Future<void> _tabSettled(BuildContext context) {
    if (!context.mounted) return Future.value();
    final scrolling = Scrollable.maybeOf(context, axis: Axis.horizontal)
        ?.position
        .isScrollingNotifier;
    if (scrolling == null || !scrolling.value) return Future.value();

    final done = Completer<void>();
    void onChange() {
      if (!scrolling.value) {
        scrolling.removeListener(onChange);
        done.complete();
      }
    }

    scrolling.addListener(onChange);
    return done.future;
  }
}

/// Runs the per-stop hooks for the tour that's playing and detaches itself
/// when the tour finishes or is dismissed.
class _TourSession {
  _TourSession(this._view, this.stops) {
    _view
      ..addOnStartCallback(_entered)
      ..addOnCompleteCallback(_left)
      ..addOnDismissCallback(_dismissed)
      ..addOnFinishCallback(_end);
  }

  final ShowcaseView _view;
  final List<TourStop> stops;

  TourStop? _stopFor(GlobalKey? key) {
    for (final stop in stops) {
      if (stop.key == key) return stop;
    }
    return null;
  }

  void _entered(int? index, GlobalKey key) => _stopFor(key)?.onEnter?.call();

  void _left(int? index, GlobalKey key) => _stopFor(key)?.onLeave?.call();

  void _dismissed(GlobalKey? key) {
    _stopFor(key)?.onLeave?.call();
    _end();
  }

  void _end() {
    _view
      ..removeOnStartCallback(_entered)
      ..removeOnCompleteCallback(_left)
      ..removeOnDismissCallback(_dismissed)
      ..removeOnFinishCallback(_end);
    if (TourService._session == this) TourService._session = null;
  }
}
