import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/const/app_currencies.dart';
import 'package:aspends_tracker/core/services/currency_service.dart';
import 'package:aspends_tracker/core/utils/transaction_utils.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';
import 'package:aspends_tracker/core/utils/category_tree.dart';
import 'package:aspends_tracker/core/utils/currency_converter.dart';
import 'package:aspends_tracker/core/services/ledger_references.dart';

class ThemeViewModel with ChangeNotifier, WidgetsBindingObserver {
  final SettingsRepository _repository;
  ThemeMode _themeMode = ThemeMode.system;
  bool _useAdaptiveColor = true;
  Color? _customSeedColor;
  double _monthlyBudget = 0;
  bool _joinPreviousMonthBalance = true;
  bool _autoDeleteUndetected = false;
  List<String> _incomeCategories = [];
  List<String> _expenseCategories = [];
  List<String> _accounts = [];
  // Same map instance as `TransactionUtils.categoryIconOverrides` (assigned
  // once in `_loadSettings`) — mutated in place so every read site there
  // stays in sync without needing to be reassigned on every change.
  Map<String, String> _categoryIcons = {};
  String? _upiId;
  String? _upiName;
  Locale? _locale;
  AppCurrency _currency = AppCurrencies.fallback;
  bool _currencyAutoDetect = true;
  bool _enableBlurEffects = false;
  bool _hapticsEnabled = true;
  bool _hideBalance = false;
  bool _dailyReminderEnabled = false;
  Map<String, String> _expenseParents = {};
  Map<String, String> _incomeParents = {};
  CategoryTree _expenseTree = CategoryTree.empty;
  CategoryTree _incomeTree = CategoryTree.empty;
  int _dailyReminderMinutes = 21 * 60;

  ThemeViewModel(this._repository) {
    _loadSettings();
    // `isDarkMode` (and every hardcoded isDark-branch color derived from
    // it across the app) re-reads platformBrightness on each call, but
    // nothing re-evaluates it until this notifier fires — so when the
    // system theme flips while the app is already open, those colors sat
    // frozen at whatever brightness was current at the last notification
    // (typically app launch) until something else happened to rebuild the
    // tree. Watching platform brightness ourselves and notifying on change
    // is what makes ThemeMode.system actually track the OS live.
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    if (_themeMode == ThemeMode.system) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  ThemeMode get themeMode => _themeMode;
  bool get useAdaptiveColor => _useAdaptiveColor;
  Color? get customSeedColor => _customSeedColor;
  double get monthlyBudget => _monthlyBudget;
  bool get joinPreviousMonthBalance => _joinPreviousMonthBalance;
  bool get autoDeleteUndetected => _autoDeleteUndetected;
  List<String> get incomeCategories => _incomeCategories;
  List<String> get expenseCategories => _expenseCategories;
  List<String> get accounts => _accounts;
  Map<String, String> get categoryIcons => _categoryIcons;

  /// The custom icon key the user picked for [category], if any.
  String? iconKeyFor(String category) => _categoryIcons[category.toLowerCase()];
  String? get upiId => _upiId;
  String? get upiName => _upiName;
  Locale? get locale => _locale;
  AppCurrency get currency => _currency;
  String get currencySymbol => _currency.symbol;
  String get currencyCode => _currency.code;
  bool get currencyAutoDetect => _currencyAutoDetect;
  bool get enableBlurEffects => _enableBlurEffects;
  bool get hapticsEnabled => _hapticsEnabled;
  bool get hideBalance => _hideBalance;
  bool get dailyReminderEnabled => _dailyReminderEnabled;

  /// The parent/sub-category arrangement of the expense categories.
  CategoryTree get expenseTree => _expenseTree;

  /// The parent/sub-category arrangement of the income categories.
  CategoryTree get incomeTree => _incomeTree;

  CategoryTree treeFor({required bool isIncome}) =>
      isIncome ? _incomeTree : _expenseTree;

  /// Minutes after midnight, local time.
  int get dailyReminderMinutes => _dailyReminderMinutes;

  bool get isDarkMode {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    return _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system && brightness == Brightness.dark);
  }

  void _loadSettings() {
    _themeMode = _repository.getThemeMode();
    _useAdaptiveColor = _repository.getUseAdaptiveColor();
    _customSeedColor = _repository.getCustomSeedColor();
    _monthlyBudget = _repository.getMonthlyBudget();
    _joinPreviousMonthBalance = _repository.getJoinPreviousMonthBalance();
    _autoDeleteUndetected = _repository.getAutoDeleteUndetected();
    _incomeCategories = _repository.getIncomeCategories();
    _expenseCategories = _repository.getExpenseCategories();
    _accounts = _repository.getAccounts();
    _categoryIcons = _repository.getCategoryIcons();
    TransactionUtils.categoryIconOverrides = _categoryIcons;
    _upiId = _repository.getUpiId();
    _upiName = _repository.getUpiName();
    final localeCode = _repository.getLocale();
    if (localeCode != null) {
      _locale = Locale(localeCode);
    }

    _currencyAutoDetect = _repository.getCurrencyAutoDetect();
    _enableBlurEffects = _repository.getEnableBlurEffects();
    _hapticsEnabled = _repository.getHapticsEnabled();
    AppHaptics.enabled = _hapticsEnabled;
    _hideBalance = _repository.getHideBalance();
    _dailyReminderEnabled = _repository.getDailyReminderEnabled();
    _expenseParents = _repository.getCategoryParents(isIncome: false);
    _incomeParents = _repository.getCategoryParents(isIncome: true);
    _dailyReminderMinutes = _repository.getDailyReminderMinutes();
    _currency = CurrencyService.resolveCurrency(_repository);
    if (_repository.getCurrencyCode() == null) {
      // First run (or upgrade from a version without currency support):
      // persist the resolved currency so it stays stable across restarts
      // and other readers of SettingsRepository see the same value.
      _repository.setCurrencyCode(_currency.code);
    }

    // Migration logic
    final legacyCats = _repository.getCustomCategories();
    final legacyAccs = _repository.getCustomAccounts();
    if (legacyCats.isNotEmpty) {
      for (var c in legacyCats) {
        if (!_expenseCategories.contains(c)) {
          _expenseCategories.add(c);
        }
      }
      _repository.setExpenseCategories(_expenseCategories);
      _repository.setCustomCategories([]);
    }
    if (legacyAccs.isNotEmpty) {
      for (var a in legacyAccs) {
        if (!_accounts.contains(a)) {
          _accounts.add(a);
        }
      }
      _repository.setAccounts(_accounts);
      _repository.setCustomAccounts([]);
    }
    _rebuildTrees();
    _refreshConverter();
    applySystemUI();
    notifyListeners();
  }

  void applySystemUI() {
    final brightness = isDarkMode ? Brightness.light : Brightness.dark;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness,
        statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: isDarkMode ? const Color(0xFF0D0D0D) : const Color(0xFFFDFFFD),
        systemNavigationBarIconBrightness: brightness,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );
  }

  void setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _repository.setThemeMode(mode);
    applySystemUI();
    notifyListeners();
  }

  void setUseAdaptiveColor(bool use) async {
    _useAdaptiveColor = use;
    await _repository.setUseAdaptiveColor(use);
    notifyListeners();
  }

  void setCustomSeedColor(Color? color) async {
    _customSeedColor = color;
    await _repository.setCustomSeedColor(color);
    notifyListeners();
  }

  /// Which currency each wallet holds and how it converts to the base.
  CurrencyConverter get converter => CurrencyConverter.current;

  void _refreshConverter() {
    CurrencyConverter.current = CurrencyConverter.fromSettings(_repository);
  }

  /// Sets the currency [account] holds. Passing the base currency (or
  /// null) clears the override. [rate] — base units per one unit — is
  /// stored for the currency when given.
  Future<void> setAccountCurrency(String account, AppCurrency? currency,
      {double? rate}) async {
    final currencies = _repository.getAccountCurrencies()
      ..removeWhere((name, _) => name.toLowerCase() == account.toLowerCase());
    if (currency != null && currency.code != _currency.code) {
      currencies[account] = currency.code;
      if (rate != null && rate.isFinite && rate > 0) {
        final rates = _repository.getExchangeRates()..[currency.code] = rate;
        await _repository.setExchangeRates(rates);
      }
    }
    await _repository.setAccountCurrencies(currencies);
    _refreshConverter();
    notifyListeners();
  }

  Future<void> _renameAccountCurrency(String old, String next) async {
    final currencies = _repository.getAccountCurrencies();
    final key = currencies.keys
        .where((name) => name.toLowerCase() == old.toLowerCase())
        .firstOrNull;
    if (key == null) return;
    currencies[next] = currencies.remove(key)!;
    await _repository.setAccountCurrencies(currencies);
  }

  Future<void> _removeAccountCurrency(String account) async {
    final currencies = _repository.getAccountCurrencies();
    final before = currencies.length;
    currencies
        .removeWhere((name, _) => name.toLowerCase() == account.toLowerCase());
    if (currencies.length != before) {
      await _repository.setAccountCurrencies(currencies);
    }
  }

  void _rebuildTrees() {
    _expenseTree = CategoryTree(_expenseCategories, _expenseParents);
    _incomeTree = CategoryTree(_incomeCategories, _incomeParents);
  }

  /// Makes [category] a sub-category of [parent], or a top-level category
  /// again when [parent] is null. Ignored when it would break the one-level
  /// rule (see [CategoryTree.eligibleParents]).
  Future<void> setCategoryParent(String category, String? parent,
      {required bool isIncome}) async {
    final tree = treeFor(isIncome: isIncome);
    final parents = isIncome ? _incomeParents : _expenseParents;
    parents.removeWhere(
        (child, _) => child.toLowerCase() == category.toLowerCase());
    if (parent != null) {
      if (!tree.eligibleParents(category).contains(parent)) return;
      parents[category] = parent;
    }
    await _repository.setCategoryParents(parents, isIncome: isIncome);
    _rebuildTrees();
    notifyListeners();
  }

  /// Moves hierarchy links from [old] to [next] after a rename.
  Future<void> _renameInParents(String old, String next,
      {required bool isIncome}) async {
    final parents = isIncome ? _incomeParents : _expenseParents;
    final o = old.toLowerCase();
    final updated = <String, String>{
      for (final e in parents.entries)
        (e.key.toLowerCase() == o ? next : e.key):
            (e.value.toLowerCase() == o ? next : e.value),
    };
    parents
      ..clear()
      ..addAll(updated);
    await _repository.setCategoryParents(parents, isIncome: isIncome);
  }

  /// Drops [item] from the hierarchy. Its sub-categories, if any, become
  /// top-level rather than being deleted with it.
  Future<void> _removeFromParents(String item,
      {required bool isIncome}) async {
    final parents = isIncome ? _incomeParents : _expenseParents;
    final i = item.toLowerCase();
    final before = parents.length;
    parents.removeWhere((child, parent) =>
        child.toLowerCase() == i || parent.toLowerCase() == i);
    if (parents.length != before) {
      await _repository.setCategoryParents(parents, isIncome: isIncome);
    }
  }

  Future<void> setDailyReminder(
      {required bool enabled, required int minutes}) async {
    _dailyReminderEnabled = enabled;
    _dailyReminderMinutes = minutes;
    await _repository.setDailyReminderEnabled(enabled);
    await _repository.setDailyReminderMinutes(minutes);
    notifyListeners();
  }

  void setMonthlyBudget(double budget) async {
    _monthlyBudget = budget;
    await _repository.setMonthlyBudget(budget);
    notifyListeners();
  }

  void setJoinPreviousMonthBalance(bool value) async {
    _joinPreviousMonthBalance = value;
    await _repository.setJoinPreviousMonthBalance(value);
    notifyListeners();
  }

  void setAutoDeleteUndetected(bool value) async {
    _autoDeleteUndetected = value;
    await _repository.setAutoDeleteUndetected(value);
    notifyListeners();
  }

  /// Adds a new Income/Expense category or Account. [iconKey] (a
  /// [CategoryIconOption.key]) is only meaningful for categories and, when
  /// given, is persisted as that category's custom icon.
  Future<void> addItem(String item, String type, {String? iconKey}) async {
    if (type == 'Income') {
      if (!_incomeCategories.contains(item)) {
        _incomeCategories.add(item);
        await _repository.setIncomeCategories(_incomeCategories);
      }
    } else if (type == 'Expense') {
      if (!_expenseCategories.contains(item)) {
        _expenseCategories.add(item);
        await _repository.setExpenseCategories(_expenseCategories);
      }
    } else {
      if (!_accounts.contains(item)) {
        _accounts.add(item);
        await _repository.setAccounts(_accounts);
      }
    }
    if (iconKey != null && (type == 'Income' || type == 'Expense')) {
      await _setCategoryIcon(item, iconKey);
    }
    _rebuildTrees();
    notifyListeners();
  }

  Future<void> updateItem(String old, String next, String type,
      {String? iconKey}) async {
    if (type == 'Income') {
      final i = _incomeCategories.indexOf(old);
      if (i != -1) {
        _incomeCategories[i] = next;
        await _repository.setIncomeCategories(_incomeCategories);
      }
    } else if (type == 'Expense') {
      final i = _expenseCategories.indexOf(old);
      if (i != -1) {
        _expenseCategories[i] = next;
        await _repository.setExpenseCategories(_expenseCategories);
      }
    } else {
      final i = _accounts.indexOf(old);
      if (i != -1) {
        _accounts[i] = next;
        await _repository.setAccounts(_accounts);
      }
    }
    if (type == 'Income' || type == 'Expense') {
      // The icon map is keyed by name, so a rename needs its entry moved to
      // the new name — combined with a fresh pick from the icon dialog, if
      // there was one.
      final existingKey = _categoryIcons.remove(old.toLowerCase());
      final resolvedKey = iconKey ?? existingKey;
      if (resolvedKey != null) {
        _categoryIcons[next.toLowerCase()] = resolvedKey;
      }
      await _repository.setCategoryIcons(_categoryIcons);
    }
    if (old != next) {
      // Records refer to categories and accounts by name, so a rename has
      // to reach them too — otherwise everything saved under the old name
      // drops out of that wallet's balance, its budgets and its filters.
      if (type == 'Income' || type == 'Expense') {
        final isIncome = type == 'Income';
        await _renameInParents(old, next, isIncome: isIncome);
        await LedgerReferences.renameCategory(old, next, isIncome: isIncome);
      } else {
        await _renameAccountCurrency(old, next);
        await LedgerReferences.renameAccount(old, next);
        _refreshConverter();
      }
    }
    _rebuildTrees();
    notifyListeners();
  }

  Future<void> removeItem(String item, String type) async {
    if (type == 'Income') {
      if (_incomeCategories.remove(item)) {
        await _repository.setIncomeCategories(_incomeCategories);
      }
    } else if (type == 'Expense') {
      if (_expenseCategories.remove(item)) {
        await _repository.setExpenseCategories(_expenseCategories);
      }
    } else {
      if (_accounts.remove(item)) {
        await _repository.setAccounts(_accounts);
      }
    }
    if (_categoryIcons.remove(item.toLowerCase()) != null) {
      await _repository.setCategoryIcons(_categoryIcons);
    }
    if (type == 'Income' || type == 'Expense') {
      await _removeFromParents(item, isIncome: type == 'Income');
    } else {
      await _removeAccountCurrency(item);
      _refreshConverter();
    }
    _rebuildTrees();
    notifyListeners();
  }

  /// Persists [iconKey] as the chosen icon for [category].
  Future<void> _setCategoryIcon(String category, String iconKey) async {
    _categoryIcons[category.toLowerCase()] = iconKey;
    await _repository.setCategoryIcons(_categoryIcons);
  }

  void setUpiId(String? id) async {
    _upiId = id;
    await _repository.setUpiId(id);
    notifyListeners();
  }

  void setUpiName(String? name) async {
    _upiName = name;
    await _repository.setUpiName(name);
    notifyListeners();
  }

  void setLocale(Locale? locale) async {
    _locale = locale;
    await _repository.setLocale(locale?.languageCode);
    notifyListeners();
  }

  /// User explicitly picks a currency; this turns auto-detect off so their
  /// choice sticks even if they later travel or change their device region.
  void setCurrency(AppCurrency currency) async {
    _currency = currency;
    _currencyAutoDetect = false;
    await _repository.setCurrencyCode(currency.code);
    await _repository.setCurrencyAutoDetect(false);
    _refreshConverter();
    notifyListeners();
  }

  /// Toggles following the device region automatically. Turning it back on
  /// immediately re-detects and applies the current region's currency.
  void setCurrencyAutoDetect(bool value) async {
    _currencyAutoDetect = value;
    await _repository.setCurrencyAutoDetect(value);
    if (value) {
      _currency = CurrencyService.detectFromDevice();
      await _repository.setCurrencyCode(_currency.code);
    }
    _refreshConverter();
    notifyListeners();
  }

  /// Toggles glass/blur (BackdropFilter) effects app-wide. When disabled,
  /// every blurred surface bypasses its BackdropFilter and simply renders
  /// its content without the blur, leaving layout and behaviour unchanged.
  void setEnableBlurEffects(bool value) async {
    _enableBlurEffects = value;
    await _repository.setEnableBlurEffects(value);
    notifyListeners();
  }

  void setHapticsEnabled(bool value) async {
    _hapticsEnabled = value;
    AppHaptics.enabled = value;
    await _repository.setHapticsEnabled(value);
    notifyListeners();
  }

  void setHideBalance(bool value) async {
    _hideBalance = value;
    await _repository.setHideBalance(value);
    notifyListeners();
  }
}
