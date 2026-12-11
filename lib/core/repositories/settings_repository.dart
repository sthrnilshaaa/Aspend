import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SettingsRepository {
  static const String _settingsBoxName = AppConstants.settingsBox;
  static const String _themeKey = AppConstants.themeKey;
  static const String _adaptiveColorKey = AppConstants.adaptiveColorKey;
  static const String _customColorKey = AppConstants.customColorKey;
  static const String _introCompletedKey = AppConstants.introCompletedKey;
  static const String _monthlyBudgetKey = AppConstants.monthlyBudgetKey;
  static const String _joinPreviousMonthBalanceKey =
      AppConstants.joinPreviousMonthBalanceKey;
  static const String _autoDeleteUndetectedKey =
      AppConstants.autoDeleteUndetectedKey;
  static const String _customCategoriesKey = 'customCategories'; // Legacy
  static const String _customAccountsKey = 'customAccounts'; // Legacy
  static const String _incomeCategoriesKey = AppConstants.incomeCategoriesKey;
  static const String _expenseCategoriesKey = AppConstants.expenseCategoriesKey;
  static const String _accountsKey = AppConstants.accountsKey;
  static const String _ignoredPatternsKey = AppConstants.ignoredPatternsKey;
  static const String _autoDetectionKey = 'autoDetectionEnabled';
  static const String _autoSelectionFirstTimeKey = 'isFirstTimeAutoSelection';

  Box get _settingsBox => Hive.box(_settingsBoxName);

  ThemeMode getThemeMode() {
    final index =
        _settingsBox.get(_themeKey, defaultValue: ThemeMode.system.index);
    return ThemeMode.values[index];
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _settingsBox.put(_themeKey, mode.index);
  }

  bool getUseAdaptiveColor() {
    return _settingsBox.get(_adaptiveColorKey, defaultValue: false);
  }

  Future<void> setUseAdaptiveColor(bool value) async {
    await _settingsBox.put(_adaptiveColorKey, value);
  }

  Color? getCustomSeedColor() {
    final colorValue = _settingsBox.get(_customColorKey);
    return colorValue != null ? Color(colorValue) : null;
  }

  Future<void> setCustomSeedColor(Color? color) async {
    if (color != null) {
      await _settingsBox.put(_customColorKey, color.toARGB32());
    } else {
      await _settingsBox.delete(_customColorKey);
    }
  }

  bool isIntroCompleted() {
    return _settingsBox.get(_introCompletedKey, defaultValue: false);
  }

  Future<void> setIntroCompleted(bool completed) async {
    await _settingsBox.put(_introCompletedKey, completed);
  }

  double getMonthlyBudget() {
    return _settingsBox.get(_monthlyBudgetKey, defaultValue: 0.0);
  }

  Future<void> setMonthlyBudget(double amount) async {
    await _settingsBox.put(_monthlyBudgetKey, amount);
  }

  bool getJoinPreviousMonthBalance() {
    return _settingsBox.get(_joinPreviousMonthBalanceKey, defaultValue: true);
  }

  Future<void> setJoinPreviousMonthBalance(bool value) async {
    await _settingsBox.put(_joinPreviousMonthBalanceKey, value);
  }

  /// Whether stale (skipped/failed) detection-history entries older than
  /// 12h are auto-purged. Defaults to true — an ever-growing log of dead
  /// entries nobody acts on isn't useful to keep around by default.
  bool getAutoDeleteUndetected() {
    return _settingsBox.get(_autoDeleteUndetectedKey, defaultValue: false);
  }

  Future<void> setAutoDeleteUndetected(bool value) async {
    await _settingsBox.put(_autoDeleteUndetectedKey, value);
  }

  bool getHapticsEnabled() => _settingsBox.get('hapticsEnabled', defaultValue: true);
  Future<void> setHapticsEnabled(bool value) => _settingsBox.put('hapticsEnabled', value);

  /// Child → parent links for expense ([isIncome] false) or income
  /// categories. See `CategoryTree`.
  Map<String, String> getCategoryParents({required bool isIncome}) {
    final raw = _settingsBox.get(_categoryParentsKey(isIncome));
    if (raw is! Map) return {};
    return {
      for (final e in raw.entries)
        if (e.key is String && e.value is String)
          e.key as String: e.value as String,
    };
  }

  Future<void> setCategoryParents(Map<String, String> parents,
          {required bool isIncome}) =>
      _settingsBox.put(_categoryParentsKey(isIncome), parents);

  static String _categoryParentsKey(bool isIncome) =>
      isIncome ? 'incomeCategoryParents' : 'expenseCategoryParents';

  /// Wallets that hold a currency other than the base one: account name →
  /// ISO code. See `CurrencyConverter`.
  Map<String, String> getAccountCurrencies() {
    final raw = _settingsBox.get('accountCurrencies');
    if (raw is! Map) return {};
    return {
      for (final e in raw.entries)
        if (e.key is String && e.value is String)
          e.key as String: e.value as String,
    };
  }

  Future<void> setAccountCurrencies(Map<String, String> value) =>
      _settingsBox.put('accountCurrencies', value);

  /// User-entered exchange rates: ISO code → base-currency units per unit.
  /// Anything that isn't a positive, finite number is discarded on read.
  Map<String, double> getExchangeRates() {
    final raw = _settingsBox.get('exchangeRates');
    if (raw is! Map) return {};
    final rates = <String, double>{};
    for (final e in raw.entries) {
      final value = e.value;
      if (e.key is String && value is num && value.isFinite && value > 0) {
        rates[e.key as String] = value.toDouble();
      }
    }
    return rates;
  }

  Future<void> setExchangeRates(Map<String, double> value) =>
      _settingsBox.put('exchangeRates', value);

  bool getDailyReminderEnabled() =>
      _settingsBox.get('dailyReminderEnabled', defaultValue: false);
  Future<void> setDailyReminderEnabled(bool value) =>
      _settingsBox.put('dailyReminderEnabled', value);

  /// Minutes after midnight, local time. Defaults to 21:00.
  int getDailyReminderMinutes() {
    final value =
        _settingsBox.get('dailyReminderMinutes', defaultValue: 21 * 60);
    return value is int && value >= 0 && value < 24 * 60 ? value : 21 * 60;
  }

  Future<void> setDailyReminderMinutes(int minutes) =>
      _settingsBox.put('dailyReminderMinutes', minutes);

  bool getHideBalance() => _settingsBox.get('hideBalance', defaultValue: false);
  Future<void> setHideBalance(bool value) => _settingsBox.put('hideBalance', value);

  List<String> getIncomeCategories() {
    final def = [
      'Salary',
      'Freelance',
      'Bonus',
      'Investment',
      'Interest',
      'Rent Received',
      'Gift',
      'Cashback',
      'Business',
      'Refund',
      'Other'
    ];
    return List<String>.from(
        _settingsBox.get(_incomeCategoriesKey, defaultValue: def));
  }

  Future<void> setIncomeCategories(List<String> list) async =>
      await _settingsBox.put(_incomeCategoriesKey, list);

  List<String> getExpenseCategories() {
    final def = [
      'Food',
      'Groceries',
      'Transport',
      'Fuel',
      'Shopping',
      'Bills',
      'Rent',
      'Entertainment',
      'Health',
      'Education',
      'Travel',
      'Maintenance',
      'Insurance',
      'Subscription',
      'Personal Care',
      'Tax',
      'Gifts',
      'Charity',
      'Loan Repayment',
      'Other'
    ];
    return List<String>.from(
        _settingsBox.get(_expenseCategoriesKey, defaultValue: def));
  }

  Future<void> setExpenseCategories(List<String> list) async =>
      await _settingsBox.put(_expenseCategoriesKey, list);

  List<String> getAccounts() {
    final def = [
      'Cash',
      'Bank',
      'Savings',
      'Wallet',
      'UPI',
      'Credit Card',
      'Debit Card',
      'Online'
    ];
    return List<String>.from(_settingsBox.get(_accountsKey, defaultValue: def));
  }

  Future<void> setAccounts(List<String> list) async =>
      await _settingsBox.put(_accountsKey, list);

  List<String> getCustomCategories() => List<String>.from(
      _settingsBox.get(_customCategoriesKey, defaultValue: <String>[]));
  Future<void> setCustomCategories(List<String> categories) async =>
      await _settingsBox.put(_customCategoriesKey, categories);
  List<String> getCustomAccounts() => List<String>.from(
      _settingsBox.get(_customAccountsKey, defaultValue: <String>[]));
  Future<void> setCustomAccounts(List<String> accounts) async =>
      await _settingsBox.put(_customAccountsKey, accounts);

  List<String> getIgnoredPatterns() {
    return List<String>.from(
        _settingsBox.get(_ignoredPatternsKey, defaultValue: <String>[]));
  }

  Future<void> setIgnoredPatterns(List<String> list) async =>
      await _settingsBox.put(_ignoredPatternsKey, list);

  Future<void> addIgnoredPattern(String pattern) async {
    final list = getIgnoredPatterns();
    if (!list.contains(pattern)) {
      list.add(pattern);
      await setIgnoredPatterns(list);
    }
  }

  Stream<BoxEvent> watchSettings() {
    return _settingsBox.watch();
  }

  bool getUseAutoDetection() {
    return _settingsBox.get(_autoDetectionKey, defaultValue: false);
  }

  Future<void> setUseAutoDetection(bool value) async {
    await _settingsBox.put(_autoDetectionKey, value);
  }

  bool isFirstTimeAutoSelection() {
    return _settingsBox.get(_autoSelectionFirstTimeKey, defaultValue: true);
  }

  Future<void> setFirstTimeAutoSelection(bool value) async {
    await _settingsBox.put(_autoSelectionFirstTimeKey, value);
  }
  
  String? getUpiId() {
    return _settingsBox.get(AppConstants.upiIdKey);
  }

  Future<void> setUpiId(String? upiId) async {
    if (upiId == null || upiId.isEmpty) {
      await _settingsBox.delete(AppConstants.upiIdKey);
    } else {
      await _settingsBox.put(AppConstants.upiIdKey, upiId);
    }
  }

  String? getUpiName() {
    return _settingsBox.get(AppConstants.upiNameKey);
  }

  Future<void> setUpiName(String? upiName) async {
    if (upiName == null || upiName.isEmpty) {
      await _settingsBox.delete(AppConstants.upiNameKey);
    } else {
      await _settingsBox.put(AppConstants.upiNameKey, upiName);
    }
  }

  String? getLocale() {
    return _settingsBox.get(AppConstants.localeKey);
  }

  Future<void> setLocale(String? localeCode) async {
    if (localeCode == null) {
      await _settingsBox.delete(AppConstants.localeKey);
    } else {
      await _settingsBox.put(AppConstants.localeKey, localeCode);
    }
  }

  int? getLastActiveTime() {
    return _settingsBox.get('lastActiveTime');
  }

  Future<void> setLastActiveTime(int timestamp) async {
    await _settingsBox.put('lastActiveTime', timestamp);
  }

  /// Stored ISO 4217 currency code (e.g. 'INR', 'USD'). Null means no
  /// explicit choice has been made/persisted yet.
  String? getCurrencyCode() {
    return _settingsBox.get(AppConstants.currencyCodeKey);
  }

  Future<void> setCurrencyCode(String? code) async {
    if (code == null) {
      await _settingsBox.delete(AppConstants.currencyCodeKey);
    } else {
      await _settingsBox.put(AppConstants.currencyCodeKey, code);
    }
  }

  /// Whether the currency should follow the device's region automatically.
  /// Defaults to true so fresh installs pick a sensible currency on their own.
  bool getCurrencyAutoDetect() {
    return _settingsBox.get(AppConstants.currencyAutoDetectKey,
        defaultValue: true);
  }

  Future<void> setCurrencyAutoDetect(bool value) async {
    await _settingsBox.put(AppConstants.currencyAutoDetectKey, value);
  }

  /// Whether glass/blur (BackdropFilter) effects are applied across the app.
  /// Defaults to false on a fresh install — blur is the more expensive
  /// option, so people opt into it from Settings rather than opt out.
  bool getEnableBlurEffects() {
    return _settingsBox.get(AppConstants.enableBlurEffectsKey,
        defaultValue: false);
  }

  Future<void> setEnableBlurEffects(bool value) async {
    await _settingsBox.put(AppConstants.enableBlurEffectsKey, value);
  }

  /// User-chosen icon for a category, keyed by the category name in
  /// lowercase so a rename (which keeps the same map entry) doesn't lose it.
  /// Values are [CategoryIconOption.key]s. Categories without an entry fall
  /// back to [TransactionUtils]'s keyword-based icon guess.
  Map<String, String> getCategoryIcons() {
    final raw = _settingsBox.get(AppConstants.categoryIconsKey,
        defaultValue: const <String, String>{});
    return Map<String, String>.from(raw as Map);
  }

  Future<void> setCategoryIcons(Map<String, String> icons) async =>
      await _settingsBox.put(AppConstants.categoryIconsKey, icons);

  /// User-added words/phrases that extend the built-in income/expense
  /// keyword lists auto-detection scans bank SMS/notifications for. Each
  /// entry is `{text, isIncome, language}` — `language` is the app-locale
  /// code active when it was added (purely for grouping them in the
  /// management UI; matching itself is language-agnostic).
  List<Map<String, dynamic>> getCustomDetectionKeywords() {
    final raw = _settingsBox.get(AppConstants.customDetectionKeywordsKey,
        defaultValue: const <Map<String, dynamic>>[]);
    return List<Map<String, dynamic>>.from(
        (raw as List).map((e) => Map<String, dynamic>.from(e as Map)));
  }

  Future<void> setCustomDetectionKeywords(
          List<Map<String, dynamic>> keywords) async =>
      await _settingsBox.put(AppConstants.customDetectionKeywordsKey, keywords);

  Future<void> addCustomDetectionKeyword(
      String text, bool isIncome, String language) async {
    final list = getCustomDetectionKeywords();
    final exists =
        list.any((k) => (k['text'] as String).toLowerCase() == text.toLowerCase());
    if (exists) return;
    list.add({'text': text, 'isIncome': isIncome, 'language': language});
    await setCustomDetectionKeywords(list);
  }

  Future<void> removeCustomDetectionKeyword(String text) async {
    final list = getCustomDetectionKeywords()
      ..removeWhere((k) => k['text'] == text);
    await setCustomDetectionKeywords(list);
  }

  /// Renames/redirects an existing custom keyword in place (preserving its
  /// `language` tag) rather than a remove-then-add, so its position and
  /// provenance survive the edit. No-ops if [newText] would collide with a
  /// different existing keyword.
  Future<void> updateCustomDetectionKeyword(
      String originalText, String newText, bool newIsIncome) async {
    final list = getCustomDetectionKeywords();
    final index = list.indexWhere((k) => k['text'] == originalText);
    if (index == -1) return;
    final collides = list.any((k) =>
        k['text'] != originalText &&
        (k['text'] as String).toLowerCase() == newText.toLowerCase());
    if (collides) return;
    list[index] = {
      'text': newText,
      'isIncome': newIsIncome,
      'language': list[index]['language'],
    };
    await setCustomDetectionKeywords(list);
  }

  /// Edits/removals applied to the *built-in* detection keywords (Settings
  /// > Detection Keywords), keyed by the keyword's original English text
  /// so an edit and a later removal both address the same entry. Each
  /// value is `{text, isIncome, removed}`; `removed: true` excludes that
  /// built-in from detection entirely.
  Map<String, Map<String, dynamic>> getBuiltInKeywordOverrides() {
    final raw = _settingsBox.get(AppConstants.builtInKeywordOverridesKey,
        defaultValue: const <String, dynamic>{});
    final map = Map<String, dynamic>.from(raw as Map);
    return map.map(
        (k, v) => MapEntry(k, Map<String, dynamic>.from(v as Map)));
  }

  Future<void> setBuiltInKeywordOverrides(
          Map<String, Map<String, dynamic>> overrides) async =>
      await _settingsBox.put(
          AppConstants.builtInKeywordOverridesKey, overrides);

  Future<void> setBuiltInKeywordOverride(
      String original, String text, bool isIncome) async {
    final map = getBuiltInKeywordOverrides();
    map[original] = {'text': text, 'isIncome': isIncome, 'removed': false};
    await setBuiltInKeywordOverrides(map);
  }

  Future<void> removeBuiltInKeyword(String original) async {
    final map = getBuiltInKeywordOverrides();
    map[original] = {'removed': true};
    await setBuiltInKeywordOverrides(map);
  }
}
