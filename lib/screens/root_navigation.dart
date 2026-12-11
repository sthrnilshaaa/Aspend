import '../core/services/planning_coordinator.dart';
import '../core/view_models/recurring_view_model.dart';

import 'dart:ui';

import 'package:aspends_tracker/core/utils/blur_utils.dart';
import 'package:flutter/material.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../core/view_models/theme_view_model.dart';
import '../core/services/native_bridge.dart';

import 'dart:async';

import 'home_page.dart';
import 'people_page.dart';
import 'chart_page.dart';
import 'settings_page.dart';
import '../core/utils/responsive_utils.dart';
import '../shared/widgets/bottom_inset.dart';
import '../shared/widgets/glass_bottom_navigation.dart';

import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../core/view_models/liquid_navbar_view_model.dart';

import 'package:hive/hive.dart';
import 'package:local_auth/local_auth.dart';
import 'package:showcaseview/showcaseview.dart';

import '../core/const/app_constants.dart';
import '../core/const/app_typography.dart';
import '../widgets/tour_target.dart';

class RootNavigation extends StatefulWidget {
  const RootNavigation({super.key});

  @override
  State<RootNavigation> createState() => _RootNavigationState();
}

class _RootNavigationState extends State<RootNavigation>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  RecurringViewModel? _recurring;
  // Shared with the tabs (via Provider) so any screen can switch tabs.
  final _tab = LiquidNavbarViewModel();
  int get _selectedIndex => _tab.value;
  DateTime? _lastBackPress;
  StreamSubscription<String>? _uiEventSubscription;
  late final AnimationController _pulseController;

  DateTime? _backgroundTime;
  bool _isLocked = false;

  // Cache screens to avoid rebuilds and glitching
  final List<Widget> _screens = [
    const HomePage(),
    const PeopleTab(),
    const ChartPage(),
    const SettingsPage(),
  ];

  @override
  void initState() {
    super.initState();
    _tab.addListener(_onTabChanged);
    // Not started here: this ticks every frame, and RootNavigation lives for
    // the whole app session, so it only runs while the lock overlay is
    // actually shown (see the _isLocked toggles below).
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _uiEventSubscription = NativeBridge.uiEvents.listen((event) {
      if (event == 'SHOW_ADD_INCOME' || event == 'SHOW_ADD_EXPENSE') {
        _onItemTapped(0); // Switch to Home tab
      }
    });

    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _recurring = context.read<RecurringViewModel>()
        ..addListener(_syncReminders);
      _runPlanning();
    });

    // One registration for the whole app session: RootNavigation is the
    // single long-lived ancestor of every tab (they live in a PageView that
    // never disposes them), and Person Details' pointer-hint tour also uses
    // this same default scope, so it must already be registered by the time
    // any of them wants to start a showcase.
    // skipIfTargetNotPresent guards the tour steps that point at the first
    // row of a lazily-built list (People's first card, a person's first
    // transaction) — if that row somehow isn't attached yet when its turn
    // comes up, the tour skips it and carries on instead of stopping early.
    // The Skip / Next-Done buttons are registered once here for every tour.
    ShowcaseView.register(
      skipIfTargetNotPresent: true,
      globalTooltipActions: const [
        TooltipActionButton.custom(button: TourSkipButton()),
        TooltipActionButton.custom(button: TourNextButton()),
      ],
      globalTooltipActionConfig: const TooltipActionConfig(
        alignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
      ),
    );
  }

  @override
  void dispose() {
    _uiEventSubscription?.cancel();
    _tab.removeListener(_onTabChanged);
    _tab.dispose();
    _pulseController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _recurring?.removeListener(_syncReminders);
    ShowcaseView.get().unregister();
    super.dispose();
  }

  /// Records recurring transactions that have come due, then refreshes
  /// the scheduled reminders. Runs at start-up and on every return to the
  /// foreground, since the app may have been asleep across a due date.
  Future<void> _runPlanning() async {
    try {
      final posted = await PlanningCoordinator.postDueRecurring(context);
      if (!mounted) return;
      if (posted > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              AppLocalizations.of(context)!.recurringPostedCount(posted),
            ),
          ),
        );
      }
      await PlanningCoordinator.syncReminders(context);
    } catch (e) {
      debugPrint('Planning pass failed: $e');
    }
  }

  void _syncReminders() {
    if (!mounted) return;
    PlanningCoordinator.syncReminders(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _runPlanning();

    final settingsBox = Hive.box(AppConstants.settingsBox);
    final appLockEnabled = settingsBox.get(
      'appLockEnabled',
      defaultValue: false,
    );

    if (!appLockEnabled) return;

    if (state == AppLifecycleState.paused) {
      _backgroundTime = DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      if (_backgroundTime != null) {
        final elapsed = DateTime.now().difference(_backgroundTime!);
        if (elapsed.inSeconds >= 15) {
          setState(() {
            _isLocked = true;
          });
          _pulseController.repeat(reverse: true);
          _authenticate();
        }
      }
      _backgroundTime = null;
    }
  }

  Future<void> _authenticate() async {
    try {
      final localAuth = LocalAuthentication();
      final canCheckDeviceSupport = await localAuth.isDeviceSupported();

      if (canCheckDeviceSupport && mounted) {
        final l10n = AppLocalizations.of(context)!;
        final didAuthenticate = await localAuth.authenticate(
          localizedReason: l10n.appLockDesc,
          biometricOnly: false,
          persistAcrossBackgrounding: true,
        );
        if (didAuthenticate) {
          setState(() {
            _isLocked = false;
          });
          _pulseController.stop();
        }
      } else {
        setState(() {
          _isLocked = false;
        });
        _pulseController.stop();
      }
    } catch (e) {
      debugPrint('RootNavigation: Authentication error: $e');
    }
  }

  void _onTabChanged() {
    if (mounted) setState(() {});
  }

  void _onItemTapped(int index) => _tab.value = index;

  void _onBack(bool didPop, Object? _) {
    if (didPop) return;
    if (_selectedIndex != 0) {
      _onItemTapped(0);
      return;
    }
    final now = DateTime.now();
    if (_lastBackPress != null &&
        now.difference(_lastBackPress!) < const Duration(seconds: 2)) {
      SystemNavigator.pop();
      return;
    }
    _lastBackPress = now;
    Fluttertoast.showToast(
      msg: AppLocalizations.of(context)!.pressBackAgainToExit,
    );
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final isDark = context.watch<ThemeViewModel>().isDarkMode;
    final isLargeScreen = !ResponsiveUtils.isMobile(context);
    final l10n = AppLocalizations.of(context)!;

    final destinations = [
      GlassNavDestination(
        Icons.home_outlined,
        Icons.home_rounded,
        l10n.appName,
      ),
      GlassNavDestination(
        Icons.group_outlined,
        Icons.group_rounded,
        l10n.people,
      ),
      GlassNavDestination(
        Icons.auto_graph_outlined,
        Icons.auto_graph_rounded,
        l10n.charts,
      ),
      GlassNavDestination(
        Icons.settings_outlined,
        Icons.settings_rounded,
        l10n.settings,
      ),
    ];

    // IndexedStack keeps every tab (and its scroll position) alive.
    final tabs = IndexedStack(index: _selectedIndex, children: _screens);

    // resizeToAvoidBottomInset: false keeps the shell (and nav bar) fixed when
    // a tab's search field opens the keyboard; the tabs scroll themselves.
    final Widget shell = isLargeScreen
        ? Scaffold(
            resizeToAvoidBottomInset: false,
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onItemTapped,
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: theme.scaffoldBackgroundColor,
                  indicatorColor: theme.colorScheme.primary.withValues(
                    alpha: 0.15,
                  ),
                  minWidth: 80,
                  selectedIconTheme: IconThemeData(
                    color: theme.colorScheme.primary,
                    size: 28,
                  ),
                  unselectedIconTheme: IconThemeData(
                    color: isDark ? Colors.white38 : Colors.black38,
                    size: 24,
                  ),
                  selectedLabelTextStyle: GoogleFonts.dmSans(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  unselectedLabelTextStyle: GoogleFonts.dmSans(
                    color: isDark ? Colors.white38 : Colors.black38,
                    fontSize: 12,
                  ),
                  destinations: [
                    for (final d in destinations)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        selectedIcon: Icon(d.activeIcon),
                        label: Text(d.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1, thickness: 1),
                Expanded(child: tabs),
              ],
            ),
          )
        : GlassScaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            resizeToAvoidBottomInset: false,
            // The bar sits inside a SafeArea, so the gesture-nav inset is
            // added on top of the bar's own 92.
            body: BottomInset(
              bottom: 92 + MediaQuery.paddingOf(context).bottom,
              child: tabs,
            ),
            bottomBar: GlassBottomNavigation(
              selectedIndex: _selectedIndex,
              onTabSelected: _onItemTapped,
              destinations: destinations,
              tabSemanticLabel: l10n.navTabSemantic,
            ),
          );

    Widget mainContent = PopScope(
      canPop: false,
      onPopInvokedWithResult: _onBack,
      child: ChangeNotifierProvider.value(value: _tab, child: shell),
    );

    if (_isLocked) {
      return Stack(
        children: [
          mainContent,
          Positioned.fill(
            child: ConditionalBackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                color: theme.scaffoldBackgroundColor.withValues(alpha: 0.9),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ScaleTransition(
                        scale: Tween(
                          begin: 1.0,
                          end: 1.1,
                        ).animate(_pulseController),
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.colorScheme.primary.withValues(
                                alpha: 0.3,
                              ),
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.lock_outline_rounded,
                            size: 48,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.appLock,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeLarge,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.appLockDesc,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.6,
                          ),
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 32),
                      ZoomTapAnimation(
                        onTap: _authenticate,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            l10n.tapToUnlock,
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return mainContent;
  }
}
