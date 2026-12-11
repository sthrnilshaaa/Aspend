import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import 'package:aspends_tracker/core/const/app_colors.dart';
import 'package:aspends_tracker/core/const/app_currencies.dart';
import 'package:aspends_tracker/core/const/app_dimensions.dart';
import 'package:aspends_tracker/core/const/app_typography.dart';
import 'package:aspends_tracker/core/services/currency_service.dart';
import 'package:aspends_tracker/core/services/native_bridge.dart';
import 'package:aspends_tracker/core/services/transaction_detection_service.dart';
import 'package:aspends_tracker/core/utils/blur_utils.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/screens/root_navigation.dart';

import '../core/const/app_constants.dart';
import '../core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';

/// The 4-step onboarding flow: a welcome/feature overview, a currency
/// picker, an auto-detection trust & permissions setup, and a final ready
/// screen. Every step shares the same chrome (top progress bar + skip,
/// icon badge, title/subtitle, bottom back/next) so the flow reads as one
/// symmetric, cohesive design rather than a string of unrelated screens.
class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _SlideMeta {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _SlideMeta({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });
}

class _IntroPageState extends State<IntroPage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  static const int _pageCount = 4;

  late final PageController _pageController;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  int _currentPage = 0;

  // Currency slide state.
  final TextEditingController _currencySearchController =
      TextEditingController();
  String _currencyQuery = '';

  // Auto-detection slide state — mirrors MonitoringSetupDialog so the
  // permission cards behave identically wherever the user meets them.
  bool _isNotificationGranted = false;
  bool _isSmsGranted = false;
  bool _autoDetectServiceEnabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pageController = PageController();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
    _checkPermissions();
    TransactionDetectionService.isEnabled().then((enabled) {
      if (mounted) setState(() => _autoDetectServiceEnabled = enabled);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    _fadeController.dispose();
    _currencySearchController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Permissions are granted through a system dialog/settings screen that
    // briefly backgrounds the app — re-check as soon as it's back so the
    // cards reflect reality instead of a stale "not granted" state.
    if (state == AppLifecycleState.resumed) _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final notification = await NativeBridge.checkNotificationPermission();
    final sms = await NativeBridge.checkSmsPermission();
    if (!mounted) return;
    setState(() {
      _isNotificationGranted = notification;
      _isSmsGranted = sms;
    });
  }

  void _onPageChanged(int page) {
    AppHaptics.selectionClick();
    setState(() => _currentPage = page);
  }

  void _goNext() {
    AppHaptics.lightImpact();
    if (_currentPage < _pageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeIntro();
    }
  }

  void _goBack() {
    AppHaptics.lightImpact();
    _pageController.previousPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _completeIntro() async {
    AppHaptics.lightImpact();
    final l10n = AppLocalizations.of(context)!;
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return PopScope(
            canPop: false,
            child: Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.settingUpApp,
                      style: GoogleFonts.dmSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );

      final box = await Hive.openBox(AppConstants.settingsBox);
      await box.put(AppConstants.introCompletedKey, true);
      await box.put('introCompletedAt', DateTime.now().millisecondsSinceEpoch);

      if (mounted) {
        Navigator.of(context).pop(); // Close loading dialog
        _navigateToMainApp();
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
      }
      if (mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(
                l10n.error,
                style: GoogleFonts.dmSans(fontWeight: FontWeight.bold),
              ),
              content: Text(l10n.setupFailedRetry, style: GoogleFonts.dmSans()),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _completeIntro();
                  },
                  child: Text(
                    l10n.retry,
                    style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            );
          },
        );
      }
    }
  }

  void _navigateToMainApp() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RootNavigation()),
    );
  }

  List<_SlideMeta> _slideMetas(AppLocalizations l10n) => [
        _SlideMeta(
          icon: Icons.account_balance_wallet,
          color: AppColors.primaryGreen,
          title: l10n.welcomeTitle,
          subtitle: l10n.welcomeSubtitle,
        ),
        _SlideMeta(
          icon: Icons.currency_exchange,
          color: Colors.blue,
          title: l10n.introCurrencyTitle,
          subtitle: l10n.introCurrencySubtitle,
        ),
        _SlideMeta(
          icon: Icons.auto_awesome,
          color: Colors.amber,
          title: l10n.autoDetectTitle,
          subtitle: l10n.autoDetectSubtitle,
        ),
        _SlideMeta(
          icon: Icons.rocket_launch,
          color: Colors.indigo,
          title: l10n.readyTitle,
          subtitle: l10n.readySubtitle,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final metas = _slideMetas(l10n);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              _buildTopBar(theme, l10n),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: _pageCount,
                  itemBuilder: (context, index) =>
                      _buildSlide(context, index, metas[index], theme, isDark, l10n),
                ),
              ),
              _buildBottomBar(theme, l10n),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Chrome shared by every slide.
  // ---------------------------------------------------------------------

  Widget _buildTopBar(ThemeData theme, AppLocalizations l10n) {
    final isLastPage = _currentPage == _pageCount - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 20, 4),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: List.generate(_pageCount, (index) {
                final filled = index <= _currentPage;
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    margin: EdgeInsets.only(
                        right: index == _pageCount - 1 ? 0 : 6),
                    height: 4,
                    decoration: BoxDecoration(
                      color: filled
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outline.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: 16),
          AnimatedOpacity(
            opacity: isLastPage ? 0 : 1,
            duration: const Duration(milliseconds: 200),
            child: IgnorePointer(
              ignoring: isLastPage,
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: _completeIntro,
                child: Text(
                  l10n.skip,
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(ThemeData theme, AppLocalizations l10n) {
    final isLastPage = _currentPage == _pageCount - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AnimatedOpacity(
            opacity: _currentPage > 0 ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: IgnorePointer(
              ignoring: _currentPage == 0,
              child: TextButton(
                onPressed: _goBack,
                child: Text(
                  l10n.backButton,
                  style: GoogleFonts.dmSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ),
          ),
          ZoomTapAnimation(
            onTap: _goNext,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Text(
                isLastPage ? l10n.getStarted : l10n.next,
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Per-slide layout — every slide shares the same icon badge + title +
  // subtitle header so the four steps read as one symmetric sequence.
  // ---------------------------------------------------------------------

  Widget _buildSlide(BuildContext context, int index, _SlideMeta meta,
      ThemeData theme, bool isDark, AppLocalizations l10n) {
    final useAdaptive = context.watch<ThemeViewModel>().useAdaptiveColor;
    final accent = useAdaptive ? theme.colorScheme.primary : meta.color;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
      child: Column(
        children: [
          const SizedBox(height: 8),
          _IconBadge(icon: meta.icon, color: accent),
          const SizedBox(height: 22),
          Text(
            meta.title,
            style: GoogleFonts.dmSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            meta.subtitle,
            style: GoogleFonts.dmSans(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: accent,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          Expanded(
            child: switch (index) {
              0 => _buildWelcomeBody(theme, l10n),
              1 => _buildCurrencyBody(theme, isDark, l10n),
              2 => _buildAutoDetectBody(theme, isDark, l10n),
              _ => _buildReadyBody(theme, isDark, l10n),
            },
          ),
        ],
      ),
    );
  }

  // ---- Slide 1: welcome + feature overview -----------------------------

  Widget _buildWelcomeBody(ThemeData theme, AppLocalizations l10n) {
    final features = [
      (
        icon: Icons.receipt_long,
        color: Colors.blue,
        title: l10n.smartTrackingTitle,
        desc: l10n.smartTrackingSubtitle,
      ),
      (
        icon: Icons.people_alt,
        color: AppColors.accentIndigo,
        title: l10n.peopleTrackingTitle,
        desc: l10n.peopleTrackingSubtitle,
      ),
      (
        icon: Icons.pie_chart,
        color: AppColors.accentAmber,
        title: l10n.analyticsTitle,
        desc: l10n.analyticsSubtitle,
      ),
      (
        icon: Icons.lock_outline,
        color: AppColors.primaryGreen,
        title: l10n.offlineTitle,
        desc: l10n.offlineSubtitle,
      ),
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          Text(
            l10n.welcomeDesc,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 26),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.introFeaturesLabel.toUpperCase(),
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeXSmall,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.05,
            children: features
                .map((f) => _FeatureCard(
                      icon: f.icon,
                      color: f.color,
                      title: f.title,
                      desc: f.desc,
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ---- Slide 2: currency selection --------------------------------------

  Widget _buildCurrencyBody(ThemeData theme, bool isDark, AppLocalizations l10n) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final detected = CurrencyService.detectFromDevice();
    final normalizedQuery = _currencyQuery.trim().toLowerCase();
    final filtered = normalizedQuery.isEmpty
        ? AppCurrencies.all
        : AppCurrencies.all
            .where((currency) =>
                currency.code.toLowerCase().contains(normalizedQuery) ||
                currency.name.toLowerCase().contains(normalizedQuery))
            .toList();
    final popular = AppCurrencies.popularCodes.map(AppCurrencies.byCode).toList();

    // Everything — description, toggle, search field and the currency
    // list itself — lives in ONE scrollable so the whole slide scrolls as
    // a single unit (instead of a fixed header squeezing the list into a
    // tiny, barely-scrollable strip) and so the search field has a
    // Scrollable ancestor: that's what lets Flutter auto-scroll it above
    // the keyboard when it gains focus, which a bare Column can't do.
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        Text(
          l10n.introCurrencyDesc,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        _AutoDetectCurrencyCard(
          theme: theme,
          isDark: isDark,
          l10n: l10n,
          enabled: themeViewModel.currencyAutoDetect,
          detected: detected,
          onChanged: (value) {
            AppHaptics.selectionClick();
            themeViewModel.setCurrencyAutoDetect(value);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _currencySearchController,
          style: GoogleFonts.dmSans(fontSize: 14),
          decoration: InputDecoration(
            hintText: l10n.searchCurrency,
            hintStyle: GoogleFonts.dmSans(fontSize: 14),
            prefixIcon: const Icon(Icons.search, size: 20),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
          onChanged: (value) => setState(() => _currencyQuery = value),
        ),
        const SizedBox(height: 12),
        if (normalizedQuery.isEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: popular.map((currency) {
              final selected = !themeViewModel.currencyAutoDetect &&
                  themeViewModel.currencyCode == currency.code;
              return ChoiceChip(
                label: Text('${currency.flag} ${currency.code}'),
                selected: selected,
                onSelected: (_) {
                  AppHaptics.selectionClick();
                  themeViewModel.setCurrency(currency);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.allCurrencies.toUpperCase(),
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeXSmall,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 4),
        ],
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                l10n.noCurrencyFound,
                style: GoogleFonts.dmSans(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
              ),
            ),
          )
        else
          ...filtered.map((currency) {
            final selected = !themeViewModel.currencyAutoDetect &&
                themeViewModel.currencyCode == currency.code;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Text(currency.flag, style: const TextStyle(fontSize: 22)),
              title: Text(
                '${currency.name} (${currency.code})',
                style: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              subtitle: Text(currency.symbol, style: GoogleFonts.dmSans(fontSize: 12)),
              trailing: selected
                  ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
                  : null,
              onTap: () {
                AppHaptics.selectionClick();
                themeViewModel.setCurrency(currency);
              },
            );
          }),
      ],
    );
  }

  // ---- Slide 3: auto-detection trust & permissions ----------------------

  Widget _buildAutoDetectBody(ThemeData theme, bool isDark, AppLocalizations l10n) {
    final anyGranted = _isNotificationGranted || _isSmsGranted;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.autoDetectDesc,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _TrustBadge(
                  icon: Icons.smartphone,
                  label: l10n.introTrustOffline,
                  theme: theme,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TrustBadge(
                  icon: Icons.cloud_off,
                  label: l10n.introTrustPrivate,
                  theme: theme,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TrustBadge(
                  icon: Icons.toggle_off_outlined,
                  label: l10n.introTrustControl,
                  theme: theme,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: isDark ? 0.15 : 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
              border: Border.all(
                color: Colors.amber.withValues(alpha: isDark ? 0.3 : 0.4),
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded,
                    color: isDark ? Colors.amber[300] : Colors.amber[800], size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.cautionToUse,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.bold,
                          fontSize: AppTypography.fontSizeXSmall,
                          color: isDark ? Colors.amber[200] : Colors.amber[900],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.autoDetectCautionDesc,
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeXSmall - 1,
                          color: isDark
                              ? Colors.amber[100]?.withValues(alpha: 0.8)
                              : Colors.amber[900]?.withValues(alpha: 0.9),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // SMS permission is step 1; notification access is the optional
          // step 2.
          _buildPermissionStep(
            theme: theme,
            isDark: isDark,
            title: l10n.smsPermission,
            description: l10n.smsPermissionDesc,
            icon: Icons.sms_outlined,
            isGranted: _isSmsGranted,
            onGrant: () async {
              await NativeBridge.requestSmsPermission();
              await Future.delayed(const Duration(milliseconds: 500));
              await _checkPermissions();
              await Future.delayed(const Duration(milliseconds: 1000));
              await _checkPermissions();
            },
          ),
          const SizedBox(height: 10),
          _buildPermissionStep(
            theme: theme,
            isDark: isDark,
            title: l10n.notificationAccess,
            description: l10n.notificationAccessDesc,
            icon: Icons.notifications_active_outlined,
            isGranted: _isNotificationGranted,
            onGrant: () async {
              await NativeBridge.requestNotificationPermission();
              await _checkPermissions();
            },
          ),
          const SizedBox(height: 16),
          ZoomTapAnimation(
            onTap: _autoDetectServiceEnabled
                ? null
                : anyGranted
                    ? () async {
                        AppHaptics.mediumImpact();
                        await TransactionDetectionService.setEnabled(true);
                        if (mounted) setState(() => _autoDetectServiceEnabled = true);
                      }
                    : null,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _autoDetectServiceEnabled
                    ? AppColors.primaryGreen.withValues(alpha: 0.12)
                    : anyGranted
                        ? theme.colorScheme.primary
                        : (isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black.withValues(alpha: 0.05)),
                borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
                border: _autoDetectServiceEnabled
                    ? Border.all(color: AppColors.primaryGreen.withValues(alpha: 0.4))
                    : null,
              ),
              child: _autoDetectServiceEnabled
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle,
                            color: AppColors.accentGreen, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          l10n.autoDetectionEnabledSuccess,
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeSmall,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      l10n.finishSetup.toUpperCase(),
                      style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeSmall,
                        fontWeight: AppTypography.fontWeightBold,
                        color: anyGranted
                            ? Colors.white
                            : (isDark ? Colors.white38 : Colors.black38),
                        letterSpacing: 0.8,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionStep({
    required ThemeData theme,
    required bool isDark,
    required String title,
    required String description,
    required IconData icon,
    required bool isGranted,
    required VoidCallback onGrant,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        border: Border.all(
          color: isGranted
              ? AppColors.primaryGreen.withValues(alpha: 0.35)
              : (isDark
                  ? Colors.white.withValues(alpha: 0.14)
                  : Colors.black.withValues(alpha: 0.1)),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: isGranted
                  ? AppColors.primaryGreen.withValues(alpha: 0.12)
                  : (isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.black.withValues(alpha: 0.04)),
              shape: BoxShape.circle,
            ),
            child: Icon(icon,
                size: 18, color: isGranted ? AppColors.accentGreen : (isDark ? Colors.white70 : Colors.black87)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontWeight: AppTypography.fontWeightBold,
                    fontSize: AppTypography.fontSizeSmall,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeXSmall,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (isGranted)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.primaryGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, size: 12, color: Colors.white),
            )
          else
            ZoomTapAnimation(
              onTap: onGrant,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall - 2),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  l10n.grant.toUpperCase(),
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeSmall - 1,
                    fontWeight: AppTypography.fontWeightBold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---- Slide 4: ready & recap --------------------------------------------

  Widget _buildReadyBody(ThemeData theme, bool isDark, AppLocalizations l10n) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final currency = themeViewModel.currency;

    return SingleChildScrollView(
      child: Column(
        children: [
          Text(
            l10n.readyDesc,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.04)
                  : Colors.black.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            child: Column(
              children: [
                _RecapRow(
                  icon: Text(currency.flag, style: const TextStyle(fontSize: 18)),
                  label: l10n.currency,
                  value: '${currency.code} — ${currency.name}',
                  theme: theme,
                ),
                Divider(
                  height: 22,
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.06),
                ),
                _RecapRow(
                  icon: Icon(
                    _autoDetectServiceEnabled
                        ? Icons.auto_awesome
                        : Icons.auto_awesome_outlined,
                    size: 18,
                    color: _autoDetectServiceEnabled
                        ? AppColors.accentGreen
                        : theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                  label: l10n.autoDetection,
                  value: _autoDetectServiceEnabled
                      ? l10n.autoDetectionActive
                      : l10n.introAutoDetectOffLabel,
                  theme: theme,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Shared small building blocks.
// ---------------------------------------------------------------------

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _IconBadge({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
      ),
      child: ClipOval(
        child: ConditionalBackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            alignment: Alignment.center,
            color: color.withValues(alpha: 0.05),
            child: Icon(icon, size: 38, color: color),
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String desc;

  const _FeatureCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            desc,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              fontSize: 11.5,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _AutoDetectCurrencyCard extends StatelessWidget {
  final ThemeData theme;
  final bool isDark;
  final AppLocalizations l10n;
  final bool enabled;
  final AppCurrency detected;
  final ValueChanged<bool> onChanged;

  const _AutoDetectCurrencyCard({
    required this.theme,
    required this.isDark,
    required this.l10n,
    required this.enabled,
    required this.detected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.15)),
      ),
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n.autoDetectCurrency,
              style: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            subtitle: Text(
              l10n.autoDetectCurrencyDesc,
              style: GoogleFonts.dmSans(fontSize: 12),
            ),
            value: enabled,
            onChanged: onChanged,
          ),
          if (enabled)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Icon(Icons.my_location,
                      size: 14, color: theme.colorScheme.primary.withValues(alpha: 0.8)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${l10n.introCurrencyDetectedLabel}: ${detected.flag} ${detected.code} — ${detected.name}',
                      style: GoogleFonts.dmSans(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary.withValues(alpha: 0.85),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final ThemeData theme;
  final bool isDark;

  const _TrustBadge({
    required this.icon,
    required this.label,
    required this.theme,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen.withValues(alpha: isDark ? 0.1 : 0.06),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusStandard),
        border: Border.all(color: AppColors.primaryGreen.withValues(alpha: 0.25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.accentGreen),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecapRow extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;
  final ThemeData theme;

  const _RecapRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 24, child: Center(child: icon)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
