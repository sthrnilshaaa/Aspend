import 'dart:io';
import '../shared/widgets/bottom_inset.dart';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:local_auth/local_auth.dart';
import '../core/view_models/theme_view_model.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:hive/hive.dart';
//import 'dart:io';

import '../core/services/backup_service.dart';
import '../core/view_models/transaction_view_model.dart';
import '../core/view_models/person_view_model.dart';
import '../core/view_models/budget_view_model.dart';
import 'budgets_page.dart';
import 'goals_page.dart';
import 'recurring_page.dart';
import '../core/view_models/recurring_view_model.dart';
import '../core/services/reminder_service.dart';
import '../core/services/planning_coordinator.dart';
import '../core/view_models/goal_view_model.dart';
import '../widgets/monthly_budget_dialog.dart';
import '../widgets/app_color_selector.dart';
import '../core/theme/app_accent.dart';
import '../widgets/backup_password_dialog.dart';
import '../core/services/pdf_service.dart';
import '../core/const/app_typography.dart';
import '../core/repositories/settings_repository.dart';
import '../core/services/transaction_detection_service.dart';
import '../core/services/native_bridge.dart';
import '../core/services/tour_service.dart';
import '../core/utils/transaction_parser.dart';
import '../core/utils/responsive_utils.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/tab_tour_mixin.dart';
import 'detection_history_page.dart';
import 'about_page.dart';
import 'sms_import_page.dart';
import '../../widgets/glass_app_bar.dart';
import '../../widgets/settings_widgets.dart';
import '../../widgets/tour_target.dart';
import '../../widgets/monitoring_setup_dialog.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/transaction_utils.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_constants.dart';
import '../core/const/app_currencies.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/category_icon_options.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';
import '../core/utils/confirm_dialog.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> with TabTourMixin {
  final GlobalKey _tourSearchKey = GlobalKey();
  final GlobalKey _tourDetectionKey = GlobalKey();
  final GlobalKey _tourBackupKey = GlobalKey();
  final GlobalKey _tourReplayKey = GlobalKey();

  @override
  Tour get tour => Tour.settings;

  @override
  int get tabIndex => 3;

  // Searching filters the sections away; stops whose target isn't built are
  // dropped.
  @override
  List<TourStop> buildTourStops() => [
        TourStop(_tourSearchKey),
        TourStop(_tourDetectionKey),
        TourStop(_tourBackupKey),
        TourStop(_tourReplayKey),
      ];

  /// A [SettingTile] as a tour stop. The tile carries its own 8px bottom
  /// margin, which the negative padding takes back out of the highlight.
  Widget _tourTile({
    required GlobalKey key,
    required String title,
    required String description,
    required Widget tile,
  }) {
    return TourTarget(
      stopKey: key,
      title: title,
      description: description,
      radius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
      padding: const EdgeInsets.only(bottom: -8),
      autoScroll: true,
      child: tile,
    );
  }

  bool _appLockEnabled = false;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadAppLockSetting();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAppLockSetting() async {
    final box = await Hive.openBox(AppConstants.settingsBox);
    if (!mounted) return;
    setState(() {
      _appLockEnabled = box.get('appLockEnabled', defaultValue: false);
    });
  }

  Future<void> _setAppLockEnabled(bool enabled) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      if (enabled) {
        final localAuth = LocalAuthentication();
        final canCheckBiometrics = await localAuth.canCheckBiometrics;
        final canCheckDeviceSupport = await localAuth.isDeviceSupported();

        if (!canCheckDeviceSupport) {
          if (!mounted) return;
          ErrorHandler.showErrorSnackBar(context, l10n.biometricNotSupported);
          return;
        }

        if (!canCheckBiometrics) {
          if (!mounted) return;
          ErrorHandler.showErrorSnackBar(context, l10n.noBiometricMethods);
          return;
        }

        final didAuthenticate = await localAuth.authenticate(
          localizedReason: l10n.authenticateReason,
          biometricOnly: false,
          persistAcrossBackgrounding: true,
        );

        if (!didAuthenticate) {
          if (!mounted) return;
          ErrorHandler.showErrorSnackBar(
              context, l10n.authFailedAppLockNotEnabled);
          return;
        }
      }

      final box = await Hive.openBox(AppConstants.settingsBox);
      await box.put('appLockEnabled', enabled);
      if (!mounted) return;
      setState(() {
        _appLockEnabled = enabled;
      });

      if (!mounted) return;
      ErrorHandler.showSuccessSnackBar(context,
          enabled ? l10n.appLockEnabledSuccess : l10n.appLockDisabledSuccess);
    } catch (e) {
      if (!mounted) return;
      ErrorHandler.handleError(context, e,
          customMessage: enabled
              ? l10n.failedToEnableAppLock
              : l10n.failedToDisableAppLock);
    }
  }

  @override
  Widget build(BuildContext context) {
    maybeStartTour();
    final themeViewModel = context.watch<ThemeViewModel>();
    final theme = Theme.of(context);
    final isDark = themeViewModel.isDarkMode;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        //controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.settings,
            centerTitle: true,
          ),

          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: ResponsiveUtils.getResponsiveEdgeInsets(context,
                      horizontal: 16, vertical: 10),
                  child: TourTarget(
                    stopKey: _tourSearchKey,
                    title: l10n.tourSettingsSearchTitle,
                    description: l10n.tourSettingsSearchDesc,
                    radius: BorderRadius.circular(
                        AppDimensions.borderRadiusMinLarge),
                    child: _buildSearchField(context),
                  ),
                ),
              ),
            ),
          ),

          // Settings Content
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: ResponsiveUtils.getResponsiveEdgeInsets(context,
                      horizontal: 16, vertical: 10),
                  child: _buildSectionList(context, l10n, isDark),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: BottomInset.of(context) + 16),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: l10n.searchSettingsHint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _searchController.clear(),
              )
            : null,
        filled: true,
        fillColor: theme.colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
          borderSide: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1)),
        ),
      ),
    );
  }

  List<_SettingsSectionEntry> _allSections(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    return [
      _appearanceSection(context, l10n, isDark),
      _securitySection(context, l10n),
      _autoDetectionSection(context, l10n),
      _backupSection(context, l10n, isDark),
      _dataManagementSection(context, l10n, isDark),
      _budgetSection(context, l10n),
      _remindersSection(context, l10n),
      _customDropdownsSection(context, l10n),
      _appInfoSection(context, l10n, isDark),
    ];
  }

  _SettingsSectionEntry _appearanceSection(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    return _SettingsSectionEntry(
      '${l10n.appearance} theme dark light language currency blur color haptic vibration hide balance privacy',
      TitledSection(
        title: l10n.appearance,
        icon: Icons.palette,
        children: [
          _buildThemeCard(context, isDark),
          const SizedBox(height: 4),
          _buildLanguagePicker(context),
          const SizedBox(height: 4),
          _buildCurrencyPicker(context),
          const SizedBox(height: 4),
          _buildBlurEffectsToggle(context),
          const SizedBox(height: 4),
          _buildHapticsToggle(context),
          const SizedBox(height: 4),
          _buildHideBalanceToggle(context),
        ],
      ),
    );
  }

  _SettingsSectionEntry _securitySection(
      BuildContext context, AppLocalizations l10n) {
    return _SettingsSectionEntry(
      '${l10n.security} app lock biometric fingerprint pin upi',
      TitledSection(
        title: l10n.security,
        icon: Icons.security,
        children: [
          _buildAppLockSection(context),
          _buildUpiSettingsTile(context),
        ],
      ),
    );
  }

  _SettingsSectionEntry _autoDetectionSection(
      BuildContext context, AppLocalizations l10n) {
    return _SettingsSectionEntry(
      '${l10n.autoDetection} sms notification bank listener haptic',
      TitledSection(
        title: l10n.autoDetection,
        icon: Icons.auto_awesome,
        children: [_buildAutoDetectionSection(context)],
      ),
    );
  }

  _SettingsSectionEntry _backupSection(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    return _SettingsSectionEntry(
      '${l10n.backupExport} backup restore csv pdf export json',
      TitledSection(
        title: l10n.backupExport,
        icon: Icons.backup,
        children: [_buildBackupSection(context, isDark)],
      ),
    );
  }

  _SettingsSectionEntry _dataManagementSection(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    return _SettingsSectionEntry(
      '${l10n.dataManagement} delete reset replay tips tour',
      TitledSection(
        title: l10n.dataManagement,
        icon: Icons.storage,
        children: [_buildDataManagementSection(context, isDark)],
      ),
    );
  }

  _SettingsSectionEntry _budgetSection(
      BuildContext context, AppLocalizations l10n) {
    return _SettingsSectionEntry(
      '${l10n.budgetingBalance} ${l10n.categoryBudgets} ${l10n.goals} goals savings checklist budget balance monthly limit category',
      TitledSection(
        title: l10n.budgetingBalance,
        icon: Icons.wallet_membership,
        children: [
          _buildBudgetSection(context),
          _buildCategoryBudgetsTile(context),
          _buildGoalsTile(context),
          _buildBalanceCalculationTile(context),
        ],
      ),
    );
  }

  _SettingsSectionEntry _remindersSection(
      BuildContext context, AppLocalizations l10n) {
    return _SettingsSectionEntry(
      '${l10n.remindersSection} ${l10n.recurringTitle} '
      '${l10n.dailyReminderSettingTitle} recurring reminder notification '
      'subscription rent salary bill',
      TitledSection(
        title: l10n.remindersSection,
        icon: Icons.event_repeat_rounded,
        children: [
          _buildRecurringTile(context),
          _buildDailyReminderTile(context),
        ],
      ),
    );
  }

  Widget _buildRecurringTile(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final active = context
        .watch<RecurringViewModel>()
        .rules
        .where((r) => r.active)
        .length;
    return SettingTile(
      icon: Icons.event_repeat_rounded,
      title: l10n.recurringTitle,
      subtitle: active > 0 ? l10n.recurringCount(active) : l10n.recurringDesc,
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        AppHaptics.lightImpact();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RecurringPage()),
        );
      },
    );
  }

  Widget _buildDailyReminderTile(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<ThemeViewModel>();
    final minutes = viewModel.dailyReminderMinutes;
    final time = TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);

    Future<void> apply({required bool enabled, required int at}) async {
      if (enabled && !viewModel.dailyReminderEnabled) {
        await ReminderService.instance
            .init(channelName: l10n.remindersChannelName);
        final allowed = await ReminderService.instance.requestPermission();
        if (!allowed) {
          if (context.mounted) {
            _showSnackBar(context, l10n.notificationsDenied);
          }
          return;
        }
      }
      await viewModel.setDailyReminder(enabled: enabled, minutes: at);
      if (context.mounted) await PlanningCoordinator.syncReminders(context);
    }

    return SettingTile(
      icon: Icons.notifications_active_outlined,
      title: l10n.dailyReminderSettingTitle,
      subtitle: viewModel.dailyReminderEnabled
          ? l10n.dailyReminderSettingDesc(time.format(context))
          : l10n.dailyReminderOffDesc,
      // Tapping the row changes the time; the switch turns it on or off.
      onTap: () async {
        AppHaptics.lightImpact();
        final picked =
            await showTimePicker(context: context, initialTime: time);
        if (picked == null) return;
        await apply(enabled: true, at: picked.hour * 60 + picked.minute);
      },
      trailing: Switch(
        value: viewModel.dailyReminderEnabled,
        onChanged: (value) {
          AppHaptics.lightImpact();
          apply(enabled: value, at: minutes);
        },
      ),
    );
  }

  _SettingsSectionEntry _customDropdownsSection(
      BuildContext context, AppLocalizations l10n) {
    return _SettingsSectionEntry(
      '${l10n.customDropdowns} category categories account accounts',
      TitledSection(
        title: l10n.customDropdowns,
        icon: Icons.list_alt,
        children: [_buildCustomOptionsSection(context)],
      ),
    );
  }

  _SettingsSectionEntry _appInfoSection(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    return _SettingsSectionEntry(
      '${l10n.appInformation} about version license privacy telegram rate',
      TitledSection(
        title: l10n.appInformation,
        icon: Icons.info,
        children: [_buildAppInfoSection(context, isDark)],
      ),
    );
  }

  Widget _buildSectionList(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    final sections = _allSections(context, l10n, isDark);

    final visible = _searchQuery.isEmpty
        ? sections
        : sections
            .where((s) => s.searchText.toLowerCase().contains(_searchQuery))
            .toList();

    if (visible.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Center(
          child: Text(
            l10n.noSettingsFound,
            style: GoogleFonts.dmSans(color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final s in visible) ...[s.widget, const SizedBox(height: 12)],
      ],
    );
  }

  Widget _buildThemeCard(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 6),
      color: AppAccent.of(context).withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
        side: BorderSide(color: AppAccent.of(context).withValues(alpha: 0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.palette, size: 18, color: AppAccent.of(context)),
                const SizedBox(width: 8),
                Text(
                  l10n.theme,
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.bold,
                    fontSize: AppTypography.fontSizeMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildThemeSegmentedControl(context),
            const AppColorSelector(),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguagePicker(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;

    String languageName = l10n.systemDefault;
    if (themeViewModel.locale?.languageCode == 'en') languageName = 'English';
    if (themeViewModel.locale?.languageCode == 'hi') languageName = 'हिन्दी';
    if (themeViewModel.locale?.languageCode == 'es') languageName = 'Español';
    if (themeViewModel.locale?.languageCode == 'fr') languageName = 'Français';
    if (themeViewModel.locale?.languageCode == 'de') languageName = 'Deutsch';
    if (themeViewModel.locale?.languageCode == 'ja') languageName = '日本語';
    if (themeViewModel.locale?.languageCode == 'zh') languageName = '中文';
    if (themeViewModel.locale?.languageCode == 'ar') languageName = 'العربية';
    if (themeViewModel.locale?.languageCode == 'pt') languageName = 'Português';
    if (themeViewModel.locale?.languageCode == 'ru') languageName = 'Русский';
    if (themeViewModel.locale?.languageCode == 'fa') languageName = 'فارسی';

    return SettingTile(
      icon: Icons.language_rounded,
      title: l10n.language,
      subtitle: languageName,
      onTap: () {
        _showLanguageDialog(context);
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final themeViewModel = context.read<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    final primary = AppAccent.of(context);

    final List<Map<String, String>> langs = [
      {'code': 'en', 'name': 'English'},
      {'code': 'hi', 'name': 'हिन्दी'},
      {'code': 'es', 'name': 'Español'},
      {'code': 'fr', 'name': 'Français'},
      {'code': 'de', 'name': 'Deutsch'},
      {'code': 'ja', 'name': '日本語'},
      {'code': 'zh', 'name': '中文'},
      {'code': 'ar', 'name': 'العربية'},
      {'code': 'pt', 'name': 'Português'},
      {'code': 'ru', 'name': 'Русский'},
      {'code': 'fa', 'name': 'فارسی'},
    ];

    BlurUtils.showBlurredDialog(
      context: context,
      child: AlertDialog(
        title: Text(l10n.language),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: Text(l10n.systemDefault),
                trailing: themeViewModel.locale == null
                    ? Icon(Icons.check, color: primary)
                    : null,
                onTap: () {
                  themeViewModel.setLocale(null);
                  Navigator.pop(context);
                },
              ),
              ...langs.map((l) => ListTile(
                    title: Text(l['name']!),
                    trailing: themeViewModel.locale?.languageCode == l['code']
                        ? Icon(Icons.check, color: primary)
                        : null,
                    onTap: () {
                      themeViewModel.setLocale(Locale(l['code']!, ''));
                      Navigator.pop(context);
                    },
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrencyPicker(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    final currency = themeViewModel.currency;

    final subtitle = themeViewModel.currencyAutoDetect
        ? '${currency.flag} ${currency.code} — ${currency.name} (${l10n.autoDetectCurrency})'
        : '${currency.flag} ${currency.code} — ${currency.name}';

    return SettingTile(
      icon: Icons.currency_exchange,
      title: l10n.currency,
      subtitle: subtitle,
      onTap: () => _showCurrencyPicker(context),
    );
  }

  Widget _buildBlurEffectsToggle(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;

    return SettingTile(
      icon: Icons.blur_on,
      title: l10n.glassBlurEffectsTitle,
      subtitle: l10n.glassBlurEffectsSubtitle,
      onTap: null,
      trailing: Switch(
        value: themeViewModel.enableBlurEffects,
        onChanged: (value) {
          AppHaptics.lightImpact();
          themeViewModel.setEnableBlurEffects(value);
        },
      ),
    );
  }

  Future<void> _applyCurrency(BuildContext pageContext, BuildContext sheetContext,
      ThemeViewModel themeViewModel, AppCurrency currency) async {
    final l10n = AppLocalizations.of(pageContext)!;
    final hasHistory =
        pageContext.read<TransactionViewModel>().transactions.isNotEmpty;
    if (hasHistory) {
      final confirmed = await confirmDialog(
        sheetContext,
        title: l10n.currencyChangeWarningTitle,
        content: l10n.currencyChangeWarningDesc,
        cancelLabel: l10n.cancel,
        confirmLabel: l10n.confirm,
      );
      if (!confirmed) return;
    }
    themeViewModel.setCurrency(currency);
    if (sheetContext.mounted) Navigator.pop(sheetContext);
  }

  Future<void> _exportPdf(
    BuildContext context, {
    required Future<File> Function({DateTimeRange? range}) generate,
    required String filename,
    required String successMsg,
    required String Function(String) failMsg,
  }) async {
    AppHaptics.lightImpact();
    final (proceed, range) = await _pickPdfRange(context);
    if (!proceed || !mounted) return;
    try {
      final file = await generate(range: range);
      if (!mounted) return;
      await Printing.sharePdf(bytes: await file.readAsBytes(), filename: filename);
      if (!mounted) return;
      _showSnackBar(context, successMsg);
    } catch (e) {
      if (!mounted) return;
      _showSnackBar(context, failMsg(e.toString()));
    }
  }

  Future<(bool, DateTimeRange?)> _pickPdfRange(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: Text(l10n.exportRangeTitle),
        children: [
          SimpleDialogOption(
              onPressed: () => Navigator.pop(c, 'all'),
              child: Text(l10n.exportRangeAll)),
          SimpleDialogOption(
              onPressed: () => Navigator.pop(c, 'custom'),
              child: Text(l10n.exportRangeCustom)),
        ],
      ),
    );
    if (choice == 'all') return (true, null);
    if (choice == 'custom') {
      final now = DateTime.now();
      final picked = await showDateRangePicker(
          context: context, firstDate: DateTime(2000), lastDate: now);
      if (picked == null) return (false, null);
      return (true, picked);
    }
    return (false, null);
  }

  Widget _toggleTile(IconData icon, String title, String subtitle, bool value,
      ValueChanged<bool> onChanged) {
    return SettingTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: null,
      trailing: Switch(
        value: value,
        onChanged: (v) {
          AppHaptics.lightImpact();
          onChanged(v);
        },
      ),
    );
  }

  Widget _buildHapticsToggle(BuildContext context) {
    final tvm = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    return _toggleTile(Icons.vibration, l10n.hapticFeedbackTitle,
        l10n.hapticFeedbackDesc, tvm.hapticsEnabled, tvm.setHapticsEnabled);
  }

  Widget _buildHideBalanceToggle(BuildContext context) {
    final tvm = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    return _toggleTile(Icons.visibility_off_outlined, l10n.hideAmounts, '',
        tvm.hideBalance, tvm.setHideBalance);
  }

  void _showCurrencyPicker(BuildContext context) {
    final themeViewModel = context.read<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    String query = '';

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: StatefulBuilder(
        builder: (c, setSheetState) {
          final theme = Theme.of(c);
          final normalizedQuery = query.trim().toLowerCase();
          final filtered = normalizedQuery.isEmpty
              ? AppCurrencies.all
              : AppCurrencies.all
                  .where((currency) =>
                      currency.code.toLowerCase().contains(normalizedQuery) ||
                      currency.name.toLowerCase().contains(normalizedQuery))
                  .toList();
          final popular =
              AppCurrencies.popularCodes.map(AppCurrencies.byCode).toList();

          return DraggableScrollableSheet(
            initialChildSize: 0.8,
            minChildSize: 0.5,
            maxChildSize: 0.92,
            expand: false,
            builder: (sheetContext, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppDimensions.borderRadiusLarge)),
                ),
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 12,
                  bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Text(
                      l10n.selectCurrency,
                      style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeLarge - 2,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color:
                            AppAccent.of(context).withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.autoDetectCurrency,
                          style: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                        subtitle: Text(
                          l10n.autoDetectCurrencyDesc,
                          style: GoogleFonts.dmSans(fontSize: 12),
                        ),
                        value: themeViewModel.currencyAutoDetect,
                        onChanged: (value) {
                          themeViewModel.setCurrencyAutoDetect(value);
                          setSheetState(() {});
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: l10n.searchCurrency,
                        prefixIcon: const Icon(Icons.search, size: 20),
                        isDense: true,
                      ),
                      onChanged: (value) => setSheetState(() => query = value),
                    ),
                    const SizedBox(height: 14),
                    if (normalizedQuery.isEmpty) ...[
                      Text(
                        l10n.popularCurrencies.toUpperCase(),
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeXSmall,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.5),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: popular.map((currency) {
                          final selected = !themeViewModel.currencyAutoDetect &&
                              themeViewModel.currencyCode == currency.code;
                          return ChoiceChip(
                            label: Text('${currency.flag} ${currency.code}'),
                            selected: selected,
                            onSelected: (_) =>
                                _applyCurrency(context, c, themeViewModel, currency),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.allCurrencies.toUpperCase(),
                        style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeXSmall,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                l10n.noCurrencyFound,
                                style: GoogleFonts.dmSans(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.6)),
                              ),
                            )
                          : ListView.builder(
                              controller: scrollController,
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final currency = filtered[index];
                                final selected =
                                    !themeViewModel.currencyAutoDetect &&
                                        themeViewModel.currencyCode ==
                                            currency.code;
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Text(
                                    currency.flag,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                  title: Text(
                                    '${currency.name} (${currency.code})',
                                    style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  subtitle: Text(currency.symbol),
                                  trailing: selected
                                      ? Icon(Icons.check,
                                          color: AppAccent.of(context))
                                      : null,
                                  onTap: () => _applyCurrency(
                                      context, c, themeViewModel, currency),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildThemeSegmentedControl(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildThemeOption(context, ThemeMode.system,
              Icons.settings_suggest_rounded, l10n.systemDefault),
          _buildThemeOption(context, ThemeMode.light, Icons.light_mode_rounded,
              l10n.lightMode),
          _buildThemeOption(
              context, ThemeMode.dark, Icons.dark_mode_rounded, l10n.darkMode),
        ],
      ),
    );
  }

  Widget _buildThemeOption(
      BuildContext context, ThemeMode mode, IconData icon, String label) {
    final viewModel = context.watch<ThemeViewModel>();
    final isSelected = viewModel.themeMode == mode;
    final theme = Theme.of(context);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          AppHaptics.mediumImpact();
          viewModel.setThemeMode(mode);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected ? AppAccent.of(context) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          // Icon beside the label, not above it, to keep the control short.
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? AppAccent.onAccent(context)
                    : theme.colorScheme.onSurfaceVariant,
                size: 16,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected
                        ? AppAccent.onAccent(context)
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppLockSection(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SettingTile(
      icon: Icons.lock,
      title: l10n.appLock,
      subtitle: l10n.appLockDesc,
      trailing: Switch(
        value: _appLockEnabled,
        onChanged: (value) async {
          final localAuth = LocalAuthentication();
          try {
            if (value) {
              final canCheck = await localAuth.canCheckBiometrics ||
                  await localAuth.isDeviceSupported();
              if (!mounted) return;
              if (!canCheck) {
                _showSnackBar(context, l10n.deviceNotSupportBiometricsOrAuth);
                return;
              }
              final didAuthenticate = await localAuth.authenticate(
                localizedReason: l10n.authenticateReason,
                biometricOnly: false,
                persistAcrossBackgrounding: true,
              );
              if (!mounted) return;
              if (!didAuthenticate) {
                _showSnackBar(context, l10n.authFailedAppLockNotEnabled);
                return;
              }
            }
            await _setAppLockEnabled(value);
            if (!mounted) return;
            _showSnackBar(context,
                value ? l10n.appLockEnabledDot : l10n.appLockDisabledDot);
          } catch (e) {
            if (!mounted) return;
            _showSnackBar(context, l10n.errorWithDetails(e.toString()));
          }
        },
      ),
    );
  }

  Widget _buildUpiSettingsTile(BuildContext context) {
    final viewModel = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    // UPI is India's payment network — these settings only apply, and only
    // show, while the app's currency is set to Indian Rupee (₹).
    if (viewModel.currencyCode != 'INR') return const SizedBox.shrink();
    return Column(
      children: [
        SettingTile(
          icon: Icons.qr_code_2_rounded,
          title: l10n.upiId,
          subtitle: viewModel.upiId ?? l10n.upiIdDesc,
          onTap: () => _showUpiInputDialog(context, l10n.upiId, viewModel.upiId,
              (val) => viewModel.setUpiId(val)),
        ),
        SettingTile(
          icon: Icons.person_pin_outlined,
          title: l10n.upiName,
          subtitle: viewModel.upiName ?? l10n.upiNameDesc,
          onTap: () => _showUpiInputDialog(context, l10n.upiName,
              viewModel.upiName, (val) => viewModel.setUpiName(val)),
        ),
      ],
    );
  }

  void _showUpiInputDialog(BuildContext context, String title,
      String? currentValue, Function(String) onSave) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentValue);
    BlurUtils.showBlurredDialog(
      context: context,
      child: AlertDialog(
        title: Text(l10n.editFieldTitle(title)),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n.enterFieldHint(title),
            border: const OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            child: Text(l10n.cancel),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: Text(l10n.save),
            onPressed: () {
              onSave(controller.text.trim());
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAutoDetectionSection(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: isDark ? 0.15 : 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.amber.withValues(alpha: isDark ? 0.3 : 0.4),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: isDark ? Colors.amber[300] : Colors.amber[800],
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.cautionToUse,
                      style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDark ? Colors.amber[200] : Colors.amber[900],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.autoDetectCautionDesc,
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        color: isDark
                            ? Colors.amber[100]?.withValues(alpha: 0.8)
                            : Colors.amber[900]?.withValues(alpha: 0.9),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        _tourTile(
          key: _tourDetectionKey,
          title: l10n.tourSettingsDetectionTitle,
          description: l10n.tourSettingsDetectionDesc,
          tile: SettingTile(
            icon: Icons.auto_awesome,
            title: l10n.autoDetectTitle,
            subtitle: l10n.autoDetectSettingSubtitle,
            trailing: FutureBuilder<bool>(
              future: TransactionDetectionService.isEnabled(),
              builder: (context, snapshot) {
                final isEnabled = snapshot.data ?? false;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isEnabled)
                      Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppAccent.of(context),
                          shape: BoxShape.circle,
                        ),
                      ),
                    Switch(
                      value: isEnabled,
                      onChanged: (value) async {
                        AppHaptics.lightImpact();
                        try {
                          if (value) {
                            final hasNotification =
                                await NativeBridge.checkNotificationPermission();
                            final hasSms =
                                await NativeBridge.checkSmsPermission();

                            if (!hasNotification && !hasSms) {
                              final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (context) => ConditionalBackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                  isRouteBarrier: true,
                                  child: const MonitoringSetupDialog(),
                                ),
                              );
                              if (confirmed != true) {
                                if (mounted) setState(() {});
                                return;
                              }
                            }

                            final notificationAccess =
                                await NativeBridge.checkNotificationPermission();
                            final smsAccess =
                                await NativeBridge.checkSmsPermission();

                            if (!notificationAccess && !smsAccess) {
                              if (mounted) {
                                ErrorHandler.showErrorSnackBar(
                                    context, l10n.permissionsRequiredNoAccess);
                                setState(() {});
                              }
                              return;
                            }

                            if (!notificationAccess && mounted) {
                              ErrorHandler.showWarningSnackBar(
                                  context, l10n.noteNotificationAccessMissing);
                            } else if (!smsAccess && mounted) {
                              ErrorHandler.showWarningSnackBar(
                                  context, l10n.noteSmsPermissionMissing);
                            }

                            await NativeBridge.requestBatteryOptimization();
                          }

                          await TransactionDetectionService.setEnabled(value);

                          if (!mounted) return;

                          if (!mounted) return;

                          ErrorHandler.showSuccessSnackBar(
                              context,
                              value
                                  ? l10n.autoDetectionEnabledExclaim
                                  : l10n.autoDetectionDisabledExclaim);

                          setState(() {});
                        } catch (e) {
                          if (mounted) {
                            ErrorHandler.handleError(context, e,
                                customMessage: l10n.failedUpdateAutoDetection);
                          }
                        }
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        SettingTile(
          icon: Icons.key_outlined,
          title: l10n.detectionKeywordsTitle,
          subtitle: l10n.detectionKeywordsSubtitle,
          onTap: () => _showDetectionKeywordsSheet(context),
        ),
        SettingTile(
          icon: Icons.history,
          title: l10n.processRecentDataTitle,
          subtitle: l10n.processRecentDataSubtitle,
          onTap: () async {
            AppHaptics.lightImpact();
            try {
              await TransactionDetectionService.processRecentSms();
              if (mounted) {
                ErrorHandler.showSuccessSnackBar(
                    context, l10n.recentDataProcessed);
              }
            } catch (e) {
              if (!mounted) return;
              ErrorHandler.handleError(context, e,
                  customMessage: l10n.errorProcessingData);
            }
          },
        ),
        SettingTile(
          icon: Icons.sms_outlined,
          title: l10n.importSmsTitle,
          subtitle: l10n.importSmsSubtitle,
          onTap: () {
            AppHaptics.lightImpact();
            SmsImportPage.open(context);
          },
        ),
        SettingTile(
          icon: Icons.bug_report_outlined,
          title: l10n.testDetectionLogicTitle,
          subtitle: l10n.testDetectionLogicSubtitle,
          onTap: () => _showTestDetectionDialog(context),
        ),
        SettingTile(
          icon: Icons.manage_history,
          title: l10n.showDetectionHistoryTitle,
          subtitle: l10n.showDetectionHistorySubtitle,
          onTap: () {
            AppHaptics.lightImpact();
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const DetectionHistoryPage()),
            );
          },
        ),
        SettingTile(
          icon: Icons.auto_delete_outlined,
          title: l10n.autoDeleteUndetectedTitle,
          subtitle: l10n.autoDeleteUndetectedSubtitle,
          trailing: Switch(
            value: context.watch<ThemeViewModel>().autoDeleteUndetected,
            onChanged: (value) {
              AppHaptics.lightImpact();
              context.read<ThemeViewModel>().setAutoDeleteUndetected(value);
            },
          ),
        ),
      ],
    );
  }

  void _showTestDetectionDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController controller = TextEditingController(
      text:
          'Alert: Your account XX1234 has been debited by Rs. 500.00 for a purchase at AMAZON. Ref: 12345678.',
    );

    ParsedTransaction? result;

    BlurUtils.showBlurredDialog(
      context: context,
      child: StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(l10n.testParserDiagnosticTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.testParserDiagnosticDesc,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: l10n.pasteNotificationHint,
                    border: const OutlineInputBorder(),
                  ),
                ),
                if (result != null) ...[
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  Text(
                      l10n.statusLabel(result!.isBalanceUpdate
                          ? l10n.statusBalanceSync
                          : result!.amount > 0
                              ? l10n.transactionDetected
                              : l10n.statusNoActionDetected),
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: result!.amount > 0 || result!.isBalanceUpdate
                              ? Colors.green
                              : Colors.orange)),
                  const SizedBox(height: 8),
                  _resultItem(
                      l10n.amount, '₹${result!.amount.toStringAsFixed(2)}'),
                  _resultItem(l10n.transactionType,
                      result!.isIncome ? l10n.income : l10n.expense),
                  _resultItem(l10n.resultLabelMerchant,
                      result!.merchant ?? l10n.unknown),
                  _resultItem(l10n.category, result!.category ?? l10n.general),
                  _resultItem(
                      l10n.resultLabelBank, result!.bank ?? l10n.unknown),
                  _resultItem(
                      l10n.account, result!.account ?? l10n.notAvailable),
                  _resultItem(
                      l10n.balanceLabel,
                      result!.balance != null
                          ? '₹${result!.balance}'
                          : l10n.notAvailable),
                  _resultItem(l10n.resultLabelConfidence,
                      '${(result!.confidence * 100).toInt()}%'),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.close),
            ),
            ElevatedButton(
              onPressed: () {
                final text = controller.text;
                final parsed =
                    TransactionParser.parse(text, packageName: 'com.test.bank');
                setDialogState(() {
                  result = parsed;
                });

                if (parsed == null) {
                  ErrorHandler.showErrorSnackBar(
                      context, l10n.patternNotMatched);
                }
              },
              child: Text(l10n.parseText),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:',
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(value,
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildBackupSection(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        SettingTile(
          icon: Icons.upload_file,
          title: l10n.exportCsvTitle,
          subtitle: l10n.exportCsvDesc,
          onTap: () async {
            AppHaptics.lightImpact();
            try {
              await BackupService.exportToCsvAndShare();
              if (!mounted) return;
              _showSnackBar(context, l10n.exportCsvSuccess);
            } catch (e) {
              if (!mounted) return;
              _showSnackBar(context, l10n.exportCsvFailed(e.toString()));
            }
          },
        ),
        _tourTile(
          key: _tourBackupKey,
          title: l10n.tourSettingsBackupTitle,
          description: l10n.tourSettingsBackupDesc,
          tile: SettingTile(
            icon: Icons.backup,
            title: l10n.fullBackupTitle,
            subtitle: l10n.fullBackupDesc,
            onTap: () async {
              AppHaptics.lightImpact();
              final password = await showCreateBackupPasswordDialog(context);
              if (password == null) return;
              try {
                await BackupService.exportFullBackupAndShare(
                    password: password);
                if (!mounted) return;
                _showSnackBar(context, l10n.backupCompleted);
              } catch (e) {
                if (!mounted) return;
                _showSnackBar(context, l10n.backupFailed(e.toString()));
              }
            },
          ),
        ),
        SettingTile(
          icon: Icons.restore,
          title: l10n.restoreBackupTitle,
          subtitle: l10n.restoreBackupDesc,
          onTap: () async {
            AppHaptics.lightImpact();
            try {
              final strategy =
                  await _showConflictResolutionSheet(context, l10n);
              if (strategy == null) {
                if (!mounted) return;
                _showSnackBar(context, l10n.restoreFailedCancelled);
                return;
              }
              final success = await BackupService.restoreFromPickedFile(
                strategy: strategy == 'overwrite'
                    ? RestoreStrategy.overwrite
                    : RestoreStrategy.merge,
                askPassword: ({required bool wasWrong}) async {
                  if (!mounted) return null;
                  return showRestoreBackupPasswordDialog(context,
                      wasWrong: wasWrong);
                },
              );
              if (!mounted) return;
              if (success) {
                _showSnackBar(context, l10n.restoreCompleted);
              } else {
                _showSnackBar(context, l10n.restoreFailedCancelled);
              }
            } catch (e) {
              if (!mounted) return;
              _showSnackBar(
                  context,
                  l10n.restoreFailed(
                      e is FormatException ? e.message : e.toString()));
            }
          },
        ),
        SettingTile(
          icon: Icons.picture_as_pdf,
          title: l10n.exportPdfTitle,
          subtitle: l10n.exportPdfDesc,
          onTap: () => _exportPdf(
            context,
            generate: PDFService.generateHomeTransactionPDF,
            filename: 'home_transactions.pdf',
            successMsg: l10n.pdfExported,
            failMsg: l10n.pdfExportFailed,
          ),
        ),
        SettingTile(
          icon: Icons.groups,
          title: l10n.exportPeopleTitle,
          subtitle: l10n.exportPeopleDesc,
          onTap: () => _exportPdf(
            context,
            generate: PDFService.generatePeopleTransactionPDF,
            filename: 'person_transactions.pdf',
            successMsg: l10n.peopleExported,
            failMsg: l10n.peopleExportFailed,
          ),
        ),
      ],
    );
  }

  Widget _buildDataManagementSection(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        SettingTile(
          icon: Icons.delete_forever,
          title: l10n.deleteAllDataTitle,
          subtitle: l10n.deleteAllDataWarningSubtitle,
          isDestructive: true,
          onTap: () {
            AppHaptics.lightImpact();
            _confirmDeleteAll(context);
          },
        ),
        SettingTile(
          icon: Icons.refresh,
          title: l10n.resetIntroTitle,
          subtitle: l10n.resetIntroSubtitle,
          onTap: () {
            AppHaptics.lightImpact();
            _confirmResetIntro(context);
          },
        ),
        _tourTile(
          key: _tourReplayKey,
          title: l10n.tourSettingsReplayTitle,
          description: l10n.tourSettingsReplayDesc,
          tile: SettingTile(
            icon: Icons.touch_app_outlined,
            title: l10n.replayTipsTitle,
            subtitle: l10n.replayTipsSubtitle,
            onTap: () async {
              AppHaptics.lightImpact();
              await TourService.resetAll();
              if (!mounted) return;
              _showSnackBar(context, l10n.replayTipsDone);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCustomOptionsSection(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        SettingTile(
          icon: Icons.category_outlined,
          title: l10n.incomeCategories,
          subtitle: l10n.incomeCategoriesDesc,
          onTap: () => _showManageItemsDialog(context, 'Income'),
        ),
        SettingTile(
          icon: Icons.category_outlined,
          title: l10n.expenseCategories,
          subtitle: l10n.expenseCategoriesDesc,
          onTap: () => _showManageItemsDialog(context, 'Expense'),
        ),
        SettingTile(
          icon: Icons.account_balance_outlined,
          title: l10n.accountsTitle,
          subtitle: l10n.accountsDesc,
          onTap: () => _showManageItemsDialog(context, 'Account'),
        ),
      ],
    );
  }

  /// Localized display label for the internal item-type identifier
  /// ('Income' / 'Expense' / 'Account') used across the manage-items dialogs.
  String _typeLabel(AppLocalizations l10n, String type) {
    switch (type) {
      case 'Income':
        return l10n.income;
      case 'Expense':
        return l10n.expense;
      default:
        return l10n.account;
    }
  }

  void _showManageItemsDialog(BuildContext context, String type) {
    final l10n = AppLocalizations.of(context)!;
    final typeLabel = _typeLabel(l10n, type);
    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: StatefulBuilder(
        builder: (context, setStateDialog) {
          final themeViewModel = context.watch<ThemeViewModel>();
          // Categories are listed in tree order: each parent followed by
          // its sub-categories.
          final tree = type == 'Account'
              ? null
              : themeViewModel.treeFor(isIncome: type == 'Income');
          final items = tree?.ordered ?? themeViewModel.accounts;

          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.all(24),
            height: MediaQuery.of(context).size.height * 0.75,
            child: Column(
              children: [
                Text(l10n.manageItemsTitle(typeLabel),
                    style: GoogleFonts.dmSans(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Text(
                            l10n.noItemsFound(typeLabel.toLowerCase()),
                            style: GoogleFonts.dmSans(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final isSub = tree?.isChild(item) ?? false;
                            return ListTile(
                              contentPadding: EdgeInsetsDirectional.only(
                                  start: isSub ? 40 : 16, end: 16),
                              leading: (type == 'Income' || type == 'Expense')
                                  ? Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color:
                                            TransactionUtils.getCategoryColor(
                                                    item)
                                                .withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: SvgPicture.asset(
                                        TransactionUtils.getCategorySvg(item),
                                        colorFilter: ColorFilter.mode(
                                            TransactionUtils.getCategoryColor(
                                                item),
                                            BlendMode.srcIn),
                                        width: 18,
                                        height: 18,
                                      ),
                                    )
                                  : null,
                              title: Text(item, style: GoogleFonts.dmSans()),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined,
                                        size: 20),
                                    onPressed: () => _showEditItemDialog(
                                        context,
                                        item,
                                        type,
                                        (n) => setStateDialog(() {})),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        color: Colors.red, size: 20),
                                    onPressed: () async {
                                      final l10n = AppLocalizations.of(context)!;
                                      final confirmed = await confirmDialog(
                                        context,
                                        title: l10n.deleteItemTitle,
                                        content: l10n.deleteItemInUseDesc,
                                        cancelLabel: l10n.cancel,
                                        confirmLabel: l10n.delete,
                                        destructive: true,
                                      );
                                      if (confirmed) {
                                        themeViewModel.removeItem(item, type);
                                        setStateDialog(() {});
                                      }
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.addItemButton(typeLabel),
                        style: GoogleFonts.dmSans(fontWeight: FontWeight.bold)),
                    onPressed: () => _showEditItemDialog(
                        context, null, type, (n) => setStateDialog(() {})),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showEditItemDialog(
      BuildContext context, String? old, String type, Function(String) onDone) {
    final l10n = AppLocalizations.of(context)!;
    final typeLabel = _typeLabel(l10n, type);
    final controller = TextEditingController(text: old);
    final showIconPicker = type == 'Income' || type == 'Expense';
    String? selectedIconKey =
        old != null ? context.read<ThemeViewModel>().iconKeyFor(old) : null;
    final categoryTree = showIconPicker
        ? context.read<ThemeViewModel>().treeFor(isIncome: type == 'Income')
        : null;
    final parentOptions =
        categoryTree?.eligibleParents(old) ?? const <String>[];
    String? selectedParent = old == null ? null : categoryTree?.parentOf(old);

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: StatefulBuilder(
        // Using the `context` this builder receives (not the outer one
        // captured above) keeps `viewInsets` reactive — it belongs to this
        // sheet's own route, so it rebuilds as the keyboard opens/closes
        // instead of freezing at whatever it was when the sheet was opened.
        builder: (context, setStateDialog) {
          return Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        old == null
                            ? l10n.addItemButton(typeLabel)
                            : l10n.editItemTitle(typeLabel),
                        style: GoogleFonts.dmSans(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 24),
                    TextField(
                      controller: controller,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: l10n.enterNamePlaceholder,
                        labelText: l10n.itemNameLabel(typeLabel),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      textCapitalization: TextCapitalization.words,
                    ),
                    if (showIconPicker && parentOptions.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      DropdownButtonFormField<String?>(
                        initialValue: selectedParent,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.subcategoryOfLabel,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        items: [
                          DropdownMenuItem<String?>(
                              value: null,
                              child: Text(l10n.subcategoryNone)),
                          for (final p in parentOptions)
                            DropdownMenuItem<String?>(
                                value: p, child: Text(p)),
                        ],
                        onChanged: (value) =>
                            setStateDialog(() => selectedParent = value),
                      ),
                    ],
                    if (showIconPicker) ...[
                      const SizedBox(height: 20),
                      Text(l10n.chooseIconLabel,
                          style: GoogleFonts.dmSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: CategoryIconOptions.all.map((option) {
                          final isSelected = option.key == selectedIconKey;
                          return GestureDetector(
                            onTap: () => setStateDialog(
                                () => selectedIconKey = option.key),
                            child: Container(
                              width: 44,
                              height: 44,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: option.color.withValues(
                                    alpha: isSelected ? 0.22 : 0.1),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? option.color
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: SvgPicture.asset(
                                option.asset,
                                colorFilter: ColorFilter.mode(
                                    option.color, BlendMode.srcIn),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(l10n.cancel),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () async {
                              final val = controller.text.trim();
                              if (val.isNotEmpty) {
                                final themeViewModel =
                                    context.read<ThemeViewModel>();
                                final navigator = Navigator.of(context);
                                // Awaited so the hierarchy is saved against
                                // the category's final name.
                                if (old == null) {
                                  await themeViewModel.addItem(val, type,
                                      iconKey: selectedIconKey);
                                } else {
                                  await themeViewModel.updateItem(
                                      old, val, type,
                                      iconKey: selectedIconKey);
                                }
                                if (showIconPicker) {
                                  await themeViewModel.setCategoryParent(
                                      val, selectedParent,
                                      isIncome: type == 'Income');
                                }
                                onDone(val);
                                navigator.pop();
                              }
                            },
                            child: Text(l10n.save),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Detection Keywords — the words/short phrases auto-detection scans
  // bank SMS/notifications for. Every keyword, built-in or your own, is
  // tappable to edit or remove; "+ Add Keyword" adds a new one. Built-in
  // edits/removals are stored as overrides keyed by the original English
  // text so re-editing (or, one day, resetting) the same entry stays
  // addressable; custom entries are addressed by their own text.
  // ---------------------------------------------------------------------

  /// All keywords currently in play, as `{text, isIncome, language,
  /// custom, original}` maps. `custom` is false for the built-in set
  /// (with any stored edit applied, and removed ones dropped entirely)
  /// and true for anything the user added outright. `original` is what
  /// every edit/remove call addresses the entry by.
  List<Map<String, dynamic>> _allDetectionKeywords(SettingsRepository repo) {
    final overrides = repo.getBuiltInKeywordOverrides();
    final result = <Map<String, dynamic>>[];

    void addBuiltIn(String original, bool defaultIsIncome) {
      final o = overrides[original];
      if (o != null && o['removed'] == true) return;
      result.add({
        'text': (o?['text'] as String?) ?? original,
        'isIncome': (o?['isIncome'] as bool?) ?? defaultIsIncome,
        'language': 'en',
        'custom': false,
        'original': original,
      });
    }

    for (final kw in TransactionParser.builtInIncomeKeywords) {
      addBuiltIn(kw, true);
    }
    for (final kw in TransactionParser.builtInExpenseKeywords) {
      addBuiltIn(kw, false);
    }
    for (final kw in repo.getCustomDetectionKeywords()) {
      result.add({...kw, 'custom': true, 'original': kw['text']});
    }
    return result;
  }

  void _showDetectionKeywordsSheet(BuildContext context) {
    final repo = SettingsRepository();

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: StatefulBuilder(
        builder: (context, setStateSheet) {
          final l10n = AppLocalizations.of(context)!;
          final theme = Theme.of(context);
          final currentLang = Localizations.localeOf(context).languageCode;
          final all = _allDetectionKeywords(repo);

          final inYourLanguage = currentLang == 'en'
              ? <Map<String, dynamic>>[]
              : all.where((k) => k['language'] == currentLang).toList();
          final english =
              all.where((k) => k['language'] == 'en').toList();
          final other = all
              .where((k) =>
                  k['language'] != 'en' && k['language'] != currentLang)
              .toList();

          Widget buildGroup(String? label, List<Map<String, dynamic>> group) {
            if (group.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (label != null) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8, top: 4),
                    child: Text(
                      label.toUpperCase(),
                      style: GoogleFonts.dmSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ],
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: group.map((k) {
                    final isIncome = k['isIncome'] == true;
                    final color = isIncome
                        ? AppColors.accentGreen
                        : AppColors.accentRed;
                    return GestureDetector(
                      onTap: () => _showKeywordFormSheet(
                        context,
                        repo: repo,
                        currentLang: currentLang,
                        existing: k,
                        onChanged: () => setStateSheet(() {}),
                      ),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusFull),
                          border: Border.all(
                              color: color.withValues(alpha: 0.25), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              decoration: BoxDecoration(
                                  color: color, shape: BoxShape.circle),
                            ),
                            Text(
                              k['text'] as String,
                              style: GoogleFonts.dmSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
              ],
            );
          }

          return Container(
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.all(24),
            height: MediaQuery.of(context).size.height * 0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: theme.dividerColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(l10n.detectionKeywordsTitle,
                    style: GoogleFonts.dmSans(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(
                  l10n.detectionKeywordsSheetDesc,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    height: 1.4,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const Divider(height: 28),
                Expanded(
                  child: all.isEmpty
                      ? Center(
                          child: Text(l10n.noKeywordsYet,
                              style:
                                  GoogleFonts.dmSans(color: Colors.grey)))
                      : SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildGroup(
                                  l10n.keywordsInYourLanguage, inYourLanguage),
                              buildGroup(
                                  inYourLanguage.isEmpty && other.isEmpty
                                      ? null
                                      : l10n.keywordsEnglishSection,
                                  english),
                              buildGroup(l10n.keywordsOtherSection, other),
                            ],
                          ),
                        ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.addKeywordTitle,
                        style: GoogleFonts.dmSans(fontWeight: FontWeight.bold)),
                    onPressed: () => _showKeywordFormSheet(
                      context,
                      repo: repo,
                      currentLang: currentLang,
                      existing: null,
                      onChanged: () => setStateSheet(() {}),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Add (`existing == null`) and Edit (`existing != null`) share this one
  /// sheet: same fields, same Save; Edit additionally gets a Remove action
  /// that either marks a built-in as removed (it can't be deleted outright
  /// — detection depends on the const list it lives in) or deletes a
  /// custom entry for good.
  void _showKeywordFormSheet(
    BuildContext context, {
    required SettingsRepository repo,
    required String currentLang,
    required Map<String, dynamic>? existing,
    required VoidCallback onChanged,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final isBuiltIn = existing != null && existing['custom'] == false;
    final controller = TextEditingController(text: existing?['text'] as String?);
    bool? isIncome = existing?['isIncome'] as bool?;

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: StatefulBuilder(
        builder: (context, setStateDialog) {
          final theme = Theme.of(context);

          Widget directionButton(bool value, String label, Color color) {
            final selected = isIncome == value;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  AppHaptics.selectionClick();
                  setStateDialog(() => isIncome = value);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: selected ? 0.15 : 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: color.withValues(alpha: selected ? 0.6 : 0.15),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration:
                            BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        label,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.bold,
                          color: selected
                              ? color
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          Future<void> handleSave() async {
            final text = controller.text.trim().toLowerCase();
            AppHaptics.lightImpact();
            if (existing == null) {
              await repo.addCustomDetectionKeyword(text, isIncome!, currentLang);
            } else if (isBuiltIn) {
              await repo.setBuiltInKeywordOverride(
                  existing['original'] as String, text, isIncome!);
            } else {
              await repo.updateCustomDetectionKeyword(
                  existing['original'] as String, text, isIncome!);
            }
            TransactionDetectionService.refreshKeywordConfig();
            onChanged();
            if (context.mounted) Navigator.pop(context);
          }

          Future<void> handleRemove() async {
            AppHaptics.mediumImpact();
            if (isBuiltIn) {
              await repo.removeBuiltInKeyword(existing['original'] as String);
            } else {
              await repo
                  .removeCustomDetectionKeyword(existing!['original'] as String);
            }
            TransactionDetectionService.refreshKeywordConfig();
            onChanged();
            if (context.mounted) Navigator.pop(context);
          }

          return Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom),
            child: Container(
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        existing == null
                            ? l10n.addKeywordTitle
                            : l10n.editKeywordTitle,
                        style: GoogleFonts.dmSans(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        directionButton(
                            true, l10n.income, AppColors.accentGreen),
                        const SizedBox(width: 12),
                        directionButton(
                            false, l10n.expense, AppColors.accentRed),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: controller,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: l10n.keywordHint,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      // Re-evaluates Save's enabled state (it's disabled
                      // while empty) as the user types.
                      onChanged: (_) => setStateDialog(() {}),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: (controller.text.trim().isEmpty ||
                                isIncome == null)
                            ? null
                            : handleSave,
                        child: Text(l10n.save,
                            style:
                                GoogleFonts.dmSans(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    if (existing != null) ...[
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          style: TextButton.styleFrom(
                              foregroundColor: AppColors.accentRed),
                          onPressed: handleRemove,
                          child: Text(l10n.removeKeyword,
                              style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppInfoSection(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        SettingTile(
          icon: Icons.info_outline,
          title: l10n.aboutApp,
          subtitle: l10n.aboutAppSubtitle,
          onTap: () {
            AppHaptics.lightImpact();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutPage()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBudgetSection(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final budget = themeViewModel.monthlyBudget;
    final l10n = AppLocalizations.of(context)!;
    return SettingTile(
      icon: Icons.track_changes,
      title: l10n.monthlyBudget,
      subtitle: budget > 0
          ? l10n.monthlyLimitSubtitle(
              '${themeViewModel.currencySymbol}${budget.toString()}')
          : l10n.setMonthlySpendingLimit,
      onTap: () => showMonthlyBudgetDialog(context),
    );
  }

  Widget _buildGoalsTile(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final count = context.watch<GoalViewModel>().goals.length;
    return SettingTile(
      icon: Icons.flag_rounded,
      title: l10n.goals,
      subtitle: count > 0 ? l10n.goalsCount(count) : l10n.goalsDesc,
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        AppHaptics.lightImpact();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GoalsPage()),
        );
      },
    );
  }

  Widget _buildCategoryBudgetsTile(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final count = context.watch<BudgetViewModel>().budgets.length;
    return SettingTile(
      icon: Icons.donut_large_rounded,
      title: l10n.categoryBudgets,
      subtitle: count > 0
          ? l10n.categoryBudgetsCount(count)
          : l10n.categoryBudgetsDesc,
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        AppHaptics.lightImpact();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BudgetsPage()),
        );
      },
    );
  }

  Widget _buildBalanceCalculationTile(BuildContext context) {
    final viewModel = context.watch<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    return SettingTile(
      icon: Icons.calculate_outlined,
      title: l10n.joinPreviousMonthBalanceTitle,
      subtitle: l10n.joinPreviousMonthBalanceDesc,
      onTap: null,
      trailing: Switch(
        value: viewModel.joinPreviousMonthBalance,
        onChanged: (value) {
          AppHaptics.lightImpact();
          viewModel.setJoinPreviousMonthBalance(value);
        },
      ),
    );
  }

  Future<String?> _showConflictResolutionSheet(
      BuildContext context, AppLocalizations l10n) async {
    final theme = Theme.of(context);

    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.08)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.dividerColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.selectRestoreMode,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeLarge,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.restoreModeDesc,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 24),
            _buildResolutionOption(
              context,
              title: l10n.mergeSkipDuplicates,
              desc: l10n.mergeSkipDesc,
              icon: Icons.merge_type_rounded,
              color: AppAccent.of(context),
              value: 'merge',
            ),
            const SizedBox(height: 16),
            _buildResolutionOption(
              context,
              title: l10n.overwriteConflicts,
              desc: l10n.overwriteConflictsDesc,
              icon: Icons.copy_all_rounded,
              // Amber: this option can replace existing records on conflict,
              // so it keeps the app's one caution color instead of a
              // one-off orange.
              color: Colors.amber.shade700,
              value: 'overwrite',
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildResolutionOption(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required String value,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => Navigator.pop(context, value),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppAccent.of(context).withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.08)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.dmSans(
                      fontWeight: FontWeight.bold,
                      fontSize: AppTypography.fontSizeSmall,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,
            style: TextStyle(color: AppAccent.onAccent(context))),
        backgroundColor: AppAccent.of(context),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _confirmDeleteAll(BuildContext context) {
    final isDark =
        Provider.of<ThemeViewModel>(context, listen: false).isDarkMode;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    BlurUtils.showBlurredDialog(
      context: context,
      child: AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red, size: 24),
            const SizedBox(width: 8),
            Text(
              l10n.confirmDeleteTitle,
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        content: Text(
          l10n.confirmDeleteAllDesc,
          style: GoogleFonts.dmSans(
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              l10n.cancel,
              style: TextStyle(color: AppAccent.of(context)),
            ),
            onPressed: () {
              AppHaptics.lightImpact();
              Navigator.pop(context);
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete),
            label: Text(l10n.deleteAllButton),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              AppHaptics.lightImpact();
              try {
                final box = await Hive.openBox<double>('balanceBox');
                await box.clear();
                if (!context.mounted) return;
                await Provider.of<TransactionViewModel>(context, listen: false)
                    .deleteAllData();
                await Provider.of<PersonViewModel>(context, listen: false)
                    .deleteAllData();
                if (!context.mounted) return;
                await Provider.of<BudgetViewModel>(context, listen: false)
                    .deleteAllData();
                if (!context.mounted) return;
                await Provider.of<GoalViewModel>(context, listen: false)
                    .deleteAllData();
                if (!context.mounted) return;
                await Provider.of<RecurringViewModel>(context, listen: false)
                    .deleteAllData();
                if (!context.mounted) return;
                Navigator.pop(context);
                _showSnackBar(context, l10n.allDataDeleted);
              } catch (e) {
                if (!context.mounted) return;
                Navigator.pop(context);
                _showSnackBar(context, l10n.failedDeleteAllData);
              }
            },
          ),
        ],
      ),
    );
  }

  void _confirmResetIntro(BuildContext context) async {
    final isDark =
        Provider.of<ThemeViewModel>(context, listen: false).isDarkMode;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    BlurUtils.showBlurredDialog(
      context: context,
      child: AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.refresh, color: AppAccent.of(context), size: 24),
            const SizedBox(width: 8),
            Text(
              l10n.resetIntroTitle,
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        content: Text(
          l10n.resetIntroConfirmDesc,
          style: GoogleFonts.dmSans(
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              l10n.cancel,
              style: TextStyle(color: AppAccent.of(context)),
            ),
            onPressed: () {
              AppHaptics.lightImpact();
              Navigator.pop(context);
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: Text(l10n.reset),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppAccent.of(context),
              foregroundColor: AppAccent.onAccent(context),
            ),
            onPressed: () async {
              AppHaptics.lightImpact();
              try {
                final box = await Hive.openBox<double>('balanceBox');
                await box.clear();
                // Reset introCompleted flag in settings box
                final settingsBox = await Hive.openBox('settings');
                await settingsBox.put('introCompleted', false);
                if (!context.mounted) return;
                Navigator.pop(context);
                _showSnackBar(context, l10n.introReset);
              } catch (e) {
                if (!context.mounted) return;
                Navigator.pop(context);
                _showSnackBar(context, l10n.failedResetIntro(e.toString()));
              }
            },
          ),
        ],
      ),
    );
  }
}

extension StringCasingExtension on String {
  String capitalize() => '${this[0].toUpperCase()}${substring(1)}';
}

class _SettingsSectionEntry {
  final String searchText;
  final Widget widget;
  _SettingsSectionEntry(this.searchText, this.widget);
}
