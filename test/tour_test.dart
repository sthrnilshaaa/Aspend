import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/services/tour_service.dart';
import 'package:aspends_tracker/core/utils/tab_tour_mixin.dart';
import 'package:aspends_tracker/core/view_models/liquid_navbar_view_model.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/widgets/tour_target.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';

/// A showcase target that reports the rectangle it was measured at.
class _Target extends StatelessWidget {
  const _Target(this.stopKey, {this.onRect, this.boxKey});

  final GlobalKey stopKey;
  final ValueChanged<Rect>? onRect;
  final Key? boxKey;

  @override
  Widget build(BuildContext context) => Showcase(
        key: stopKey,
        title: 'title',
        description: 'description',
        onTargetRectUpdate: onRect,
        child: SizedBox(key: boxKey, width: 100, height: 40),
      );
}

/// A tab that plays its tour the way the real tabs do.
class _Tab extends StatefulWidget {
  const _Tab({required this.target, required this.onRect, required this.boxKey});

  final GlobalKey target;
  final ValueChanged<Rect> onRect;
  final Key boxKey;

  @override
  State<_Tab> createState() => _TabState();
}

class _TabState extends State<_Tab> with TabTourMixin {
  @override
  Tour get tour => Tour.people;

  @override
  int get tabIndex => 1;

  @override
  List<TourStop> buildTourStops() => [TourStop(widget.target)];

  @override
  Widget build(BuildContext context) {
    maybeStartTour();
    return Center(
      child: _Target(widget.target,
          onRect: widget.onRect, boxKey: widget.boxKey),
    );
  }
}

/// A pushed page that plays its tour once its transition has finished.
class _RoutePage extends StatefulWidget {
  const _RoutePage({required this.target, required this.onRect, required this.boxKey});

  final GlobalKey target;
  final ValueChanged<Rect> onRect;
  final Key boxKey;

  @override
  State<_RoutePage> createState() => _RoutePageState();
}

class _RoutePageState extends State<_RoutePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TourService.play(
        Tour.personDetails,
        context: context,
        isActive: () => mounted,
        stops: () => [TourStop(widget.target)],
      );
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: _Target(widget.target,
              onRect: widget.onRect, boxKey: widget.boxKey),
        ),
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late Box settings;
  late LiquidNavbarViewModel nav;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspend_tour_test');
    Hive.init(tempDir.path);
  });

  setUp(() async {
    // In-memory box: file writes can't complete under a widget test's fake clock.
    settings = await Hive.openBox(AppConstants.settingsBox, bytes: Uint8List(0));
    await settings.clear();

    nav = LiquidNavbarViewModel();

    ShowcaseView.register(
      skipIfTargetNotPresent: true,
      disableMovingAnimation: true,
      disableScaleAnimation: true,
      globalTooltipActions: const [
        TooltipActionButton.custom(button: TourSkipButton()),
        TooltipActionButton.custom(button: TourNextButton()),
      ],
      globalTooltipActionConfig: const TooltipActionConfig(
        alignment: MainAxisAlignment.spaceBetween,
      ),
    );
  });

  tearDown(() async {
    ShowcaseView.get().unregister();
    nav.dispose();
    await Hive.close();
  });

  tearDownAll(() async {
    await tempDir.delete(recursive: true);
  });

  Widget app(Widget home) => ChangeNotifierProvider<LiquidNavbarViewModel>.value(
        value: nav,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      );

  /// Lets every async hop in [TourService.play] and the showcase's own
  /// post-frame work run.
  Future<void> pumpFor(WidgetTester tester, Duration total) async {
    const step = Duration(milliseconds: 50);
    for (var elapsed = Duration.zero; elapsed < total; elapsed += step) {
      await tester.pump(step);
    }
  }

  bool running() => ShowcaseView.get().isShowcaseRunning;

  group('Tour flags', () {
    test('keep the storage keys existing users already have', () {
      expect(Tour.home.seenKey, 'tourSeen_home');
      expect(Tour.people.seenKey, 'tourSeen_people');
      expect(Tour.personDetails.seenKey, 'tourSeen_personDetails');
    });

    test('are all cleared by resetAll', () async {
      for (final tour in Tour.values) {
        await TourService.markSeen(tour);
        expect(await TourService.hasSeen(tour), isTrue);
      }

      await TourService.resetAll();

      for (final tour in Tour.values) {
        expect(await TourService.hasSeen(tour), isFalse, reason: tour.name);
      }
    });
  });

  group('waiting for the screen to settle', () {
    testWidgets('a tab tour starts after the tab slide, at the resting position',
        (tester) async {
      final pageController = PageController();
      final target = GlobalKey();
      final boxKey = GlobalKey();
      Rect? measured;

      await tester.pumpWidget(app(PageView(
        controller: pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const SizedBox.expand(),
          _Tab(target: target, onRect: (r) => measured = r, boxKey: boxKey),
        ],
      )));

      // What the nav bar does on a tap: select the tab and start the slide
      // in the same instant.
      nav.value = 1;
      unawaited(pageController.animateToPage(1,
          duration: const Duration(milliseconds: 350), curve: Curves.easeInOut));
      await tester.pump();
      await pumpFor(tester, const Duration(milliseconds: 200));

      expect(running(), isFalse, reason: 'still sliding');
      expect(measured, isNull);

      await pumpFor(tester, const Duration(milliseconds: 600));

      expect(running(), isTrue);
      expect(measured, tester.getRect(find.byKey(boxKey)),
          reason: 'measured at the resting position, not mid-slide');
    });

    testWidgets('a pushed page starts after its transition, at the final position',
        (tester) async {
      final target = GlobalKey();
      final boxKey = GlobalKey();
      Rect? measured;

      await tester.pumpWidget(app(const Scaffold(body: Text('root'))));
      tester.state<NavigatorState>(find.byType(Navigator)).push(
            PageRouteBuilder<void>(
              transitionDuration: const Duration(milliseconds: 500),
              pageBuilder: (_, __, ___) => _RoutePage(
                  target: target, onRect: (r) => measured = r, boxKey: boxKey),
              transitionsBuilder: (_, animation, __, child) => SlideTransition(
                position: Tween(begin: const Offset(1, 0), end: Offset.zero)
                    .animate(animation),
                child: child,
              ),
            ),
          );
      await tester.pump();
      await pumpFor(tester, const Duration(milliseconds: 250));

      expect(running(), isFalse, reason: 'still sliding in');
      expect(measured, isNull);

      await pumpFor(tester, const Duration(milliseconds: 700));

      expect(running(), isTrue);
      expect(measured, tester.getRect(find.byKey(boxKey)));
    });

    testWidgets('an aborted tour is not marked seen and can be retried',
        (tester) async {
      final target = GlobalKey();
      await tester.pumpWidget(app(Scaffold(body: _Target(target))));
      final context = tester.element(find.byType(Scaffold));

      final handled = await TourService.play(
        Tour.home,
        context: context,
        isActive: () => false,
        stops: () => [TourStop(target)],
      );

      expect(handled, isFalse);
      expect(running(), isFalse);
      expect(await TourService.hasSeen(Tour.home), isFalse);
    });
  });

  group('what gets played', () {
    testWidgets('a tour that was already seen does not start', (tester) async {
      final target = GlobalKey();
      await TourService.markSeen(Tour.home);
      await tester.pumpWidget(app(Scaffold(body: _Target(target))));

      final handled = await TourService.play(
        Tour.home,
        context: tester.element(find.byType(Scaffold)),
        isActive: () => true,
        stops: () => [TourStop(target)],
      );
      await pumpFor(tester, const Duration(milliseconds: 300));

      expect(handled, isTrue);
      expect(running(), isFalse);
    });

    testWidgets('drops stops whose target is not built, and marks the tour seen',
        (tester) async {
      final present = GlobalKey();
      final missing = GlobalKey();
      await tester.pumpWidget(app(Scaffold(body: _Target(present))));

      await TourService.play(
        Tour.home,
        context: tester.element(find.byType(Scaffold)),
        isActive: () => true,
        stops: () => [TourStop(missing), TourStop(present)],
      );
      await pumpFor(tester, const Duration(milliseconds: 300));

      expect(running(), isTrue);
      expect(ShowcaseView.get().getActiveShowcaseKey, present);
      expect(await TourService.hasSeen(Tour.home), isTrue);
    });

    testWidgets('does nothing, and stays unseen, when no stop is on screen',
        (tester) async {
      await tester.pumpWidget(app(const Scaffold(body: SizedBox())));

      final handled = await TourService.play(
        Tour.home,
        context: tester.element(find.byType(Scaffold)),
        isActive: () => true,
        stops: () => [TourStop(GlobalKey())],
      );

      expect(handled, isTrue);
      expect(running(), isFalse);
      expect(await TourService.hasSeen(Tour.home), isFalse);
    });
  });

  group('stop hooks and buttons', () {
    late GlobalKey a;
    late GlobalKey b;
    late List<String> log;

    Future<void> startTwoStopTour(WidgetTester tester) async {
      a = GlobalKey();
      b = GlobalKey();
      log = [];
      await tester.pumpWidget(app(Scaffold(
        body: Column(children: [_Target(a), _Target(b)]),
      )));
      await TourService.play(
        Tour.home,
        context: tester.element(find.byType(Scaffold)),
        isActive: () => true,
        stops: () => [
          TourStop(a, onEnter: () => log.add('a in'), onLeave: () => log.add('a out')),
          TourStop(b, onEnter: () => log.add('b in'), onLeave: () => log.add('b out')),
        ],
      );
      await pumpFor(tester, const Duration(milliseconds: 300));
    }

    testWidgets('run on entering and leaving each stop', (tester) async {
      await startTwoStopTour(tester);
      expect(log, ['a in']);

      ShowcaseView.get().next();
      await pumpFor(tester, const Duration(milliseconds: 300));
      expect(log, ['a in', 'a out', 'b in']);

      ShowcaseView.get().next();
      await pumpFor(tester, const Duration(milliseconds: 300));
      expect(log, ['a in', 'a out', 'b in', 'b out']);
      expect(running(), isFalse);
    });

    testWidgets('run for the current stop when the tour is skipped',
        (tester) async {
      await startTwoStopTour(tester);

      ShowcaseView.get().dismiss();
      await pumpFor(tester, const Duration(milliseconds: 300));

      expect(log, ['a in', 'a out']);
      expect(running(), isFalse);
      expect(TourService.isLastStop(b), isFalse, reason: 'session is gone');
    });

    testWidgets('Next advances, and the last stop reads Done with no Skip',
        (tester) async {
      await startTwoStopTour(tester);

      expect(find.text('Next'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(TourService.isLastStop(a), isFalse);
      expect(TourService.isLastStop(b), isTrue);

      await tester.tap(find.text('Next'));
      await pumpFor(tester, const Duration(milliseconds: 300));

      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
      expect(tester.widget<Visibility>(find.byType(Visibility)).visible, isFalse);

      await tester.tap(find.text('Done'));
      await pumpFor(tester, const Duration(milliseconds: 300));
      expect(running(), isFalse);
    });

    testWidgets('Skip ends the tour', (tester) async {
      await startTwoStopTour(tester);

      await tester.tap(find.text('Skip'));
      await pumpFor(tester, const Duration(milliseconds: 300));

      expect(running(), isFalse);
    });
  });
}
