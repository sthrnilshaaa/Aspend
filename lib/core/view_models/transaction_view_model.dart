import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:home_widget/home_widget.dart';
import 'dart:async';
import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/models/transaction.dart';
import 'package:aspends_tracker/core/repositories/transaction_repository.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/services/currency_service.dart';
import 'package:aspends_tracker/core/const/app_currencies.dart';
import 'package:aspends_tracker/core/utils/category_tree.dart';
import 'package:aspends_tracker/core/utils/currency_converter.dart';

enum SortOption {
  dateNewest,
  dateOldest,
  amountHighest,
  amountLowest,
  category
}

class TransactionViewModel with ChangeNotifier {
  final TransactionRepository _repository;
  final SettingsRepository _settings;
  List<Transaction> _txs = [];
  double _bal = 0;
  SortOption _sort = SortOption.dateNewest;
  bool _joinPrev = true;
  bool _isSyncing = false;
  String _currencySymbol = AppCurrencies.fallback.symbol;
  CategoryTree _expenseTree = CategoryTree.empty;
  CategoryTree _incomeTree = CategoryTree.empty;

  // Filtering state
  String? _searchQuery;
  String _selectedRange = 'All';
  DateTime? _customRangeStart;
  DateTime? _customRangeEnd;
  String? _filterCategory;
  String? _filterAccount;

  // Memoization
  List<Transaction>? _cachedRangeFilteredTransactions;
  List<Transaction>? _cachedFilteredTransactions;
  Map<DateTime, List<Transaction>>? _cachedGroupedTransactions;

  StreamSubscription? _sub, _balSub, _setSub;

  TransactionViewModel(this._repository, this._settings) {
    _loadSync(); // faster initial load
    _sub = _repository.watchTransactions().listen((e) {
      _load();
      // Imported SMS were already reviewed by the user, so skip the live
      // "Detected ..." toast (it would fire once per imported transaction).
      if (!e.deleted && e.value is Transaction) {
        final source = (e.value as Transaction).source;
        if (source != null && source != AppConstants.smsImportSource) {
          _showToast(e.value as Transaction);
        }
      }
    });
    _balSub = _repository.watchBalance().listen((e) {
      _bal = e.value ?? 0;
      _updateHW();
      notifyListeners();
    });
    _setSub = _settings.watchSettings().listen((_) => _loadSettings());
    _loadSettings();
  }

  void _loadSync() {
    // Before anything is summed: amounts are converted on the way in.
    CurrencyConverter.current = CurrencyConverter.fromSettings(_settings);
    _txs = _repository.getAllTransactions();
    _bal = _repository.getCurrentBalance();
    _markDirty();
    // No notify here as it's during construction
    _updateHW();
  }

  void _load() {
    final txs = _repository.getAllTransactions();
    final bal = _repository.getCurrentBalance();

    _txs = txs;
    _bal = bal;
    _markDirty();
    _updateHW();
    notifyListeners();
  }

  void _loadSettings() {
    _joinPrev = _settings.getJoinPreviousMonthBalance();
    CurrencyConverter.current = CurrencyConverter.fromSettings(_settings);
    _currencySymbol = CurrencyService.resolveCurrency(_settings).symbol;
    _expenseTree = CategoryTree(_settings.getExpenseCategories(),
        _settings.getCategoryParents(isIncome: false));
    _incomeTree = CategoryTree(_settings.getIncomeCategories(),
        _settings.getCategoryParents(isIncome: true));
    // The category filter depends on the hierarchy.
    _markDirty();
    notifyListeners();
    _updateHW();
  }

  String get currencySymbol => _currencySymbol;

  // Filtering Getters & Setters
  String? get searchQuery => _searchQuery;
  String get selectedRange => _selectedRange;
  DateTime? get customRangeStart => _customRangeStart;
  DateTime? get customRangeEnd => _customRangeEnd;
  String? get filterCategory => _filterCategory;
  String? get filterAccount => _filterAccount;
  bool get hasActiveFilters => _filterCategory != null || _filterAccount != null;
  bool get isSyncing => _isSyncing;

  void setSyncing(bool val) {
    if (_isSyncing == val) return;
    _isSyncing = val;
    notifyListeners();
  }

  void setSearchQuery(String? query) {
    final newQuery = query?.toLowerCase().trim();
    if (_searchQuery == newQuery) return;
    _searchQuery = newQuery?.isEmpty == true ? null : newQuery;
    _markDirty();
    notifyListeners();
  }

  /// [start]/[end] are only meaningful (and required) when `range ==
  /// 'Custom'` — an explicit, user-picked date range instead of one of the
  /// fixed Day/Week/Month/Year/All buckets.
  void setSelectedRange(String range, {DateTime? start, DateTime? end}) {
    if (_selectedRange == range &&
        _customRangeStart == start &&
        _customRangeEnd == end) {
      return;
    }
    _selectedRange = range;
    if (range == 'Custom') {
      _customRangeStart = start;
      _customRangeEnd = end;
    } else {
      _customRangeStart = null;
      _customRangeEnd = null;
    }
    _markDirty();
    notifyListeners();
  }

  void setCategoryFilter(String? category) {
    if (_filterCategory == category) return;
    _filterCategory = category;
    _markDirty();
    notifyListeners();
  }

  void setAccountFilter(String? account) {
    if (_filterAccount == account) return;
    _filterAccount = account;
    _markDirty();
    notifyListeners();
  }

  void clearFilters() {
    if (_filterCategory == null && _filterAccount == null) return;
    _filterCategory = null;
    _filterAccount = null;
    _markDirty();
    notifyListeners();
  }

  double get totalBalance {
    if (_joinPrev) return _bal;
    final now = DateTime.now(), start = DateTime(now.year, now.month, 1);
    return _txs
        .where(
            (t) => t.date.isAfter(start.subtract(const Duration(seconds: 1))))
        .fold(0.0, (s, t) => s + t.baseEffect);
  }

  /// A single wallet/account's own running balance: its income minus its
  /// expenses, with a transfer moving the amount out of the From account and
  /// into the To account. All-time, not range-limited — wallet cards show a
  /// running total, not a per-period one.
  ///
  /// The result is in the wallet's own currency. A transfer's amount is in
  /// the sending wallet's currency, so what arrives is converted.
  double balanceForAccount(String account) {
    final converter = CurrencyConverter.current;
    double bal = 0;
    for (final t in _txs) {
      if (t.isTransfer) {
        if (t.account == account) bal -= t.amount;
        if (t.toAccount == account) {
          bal += converter.convert(t.amount, t.account, account);
        }
      } else if (t.account == account) {
        bal += t.isIncome ? t.amount : -t.amount;
      }
    }
    return bal;
  }

  List<Transaction> get transactions => _txs;
  SortOption get currentSortOption => _sort;

  /// Looks up a transaction by its Hive key — used to find/update/delete the
  /// main-ledger twin of a person-linked transaction (Transaction.linkedPersonKey).
  Transaction? findByKey(dynamic key) {
    for (final t in _txs) {
      if (t.key == key) return t;
    }
    return null;
  }

  void setSortOption(SortOption o) {
    if (_sort == o) return;
    _sort = o;
    _markDirty();
    notifyListeners();
  }

  void toggleSortOrder() {
    _sort = (_sort == SortOption.dateNewest)
        ? SortOption.dateOldest
        : SortOption.dateNewest;
    _markDirty();
    notifyListeners();
  }

  // A transfer moves money between two of the user's own accounts (see
  // Transaction.isTransfer): it never changes `totalBalance` — the money
  // never left the user's own pool — and is excluded from income/expense
  // totals below, though it still appears in history for record-keeping.
  /// Returns the Hive key Transaction was saved under — used to link a
  /// person-linked transaction to its main-ledger twin (linkedPersonKey).
  Future<int> addTransaction(Transaction t) async {
    debugPrint('[TXN-VM] addTransaction: amount=${t.amount} isIncome=${t.isIncome} '
        'category=${t.category} account=${t.account} isTransfer=${t.isTransfer}');
    await _repository.addTransaction(t);
    debugPrint('[TXN-VM] addTransaction: repository.add done, key=${t.key}');
    if (!t.isTransfer) await _updateBal(t.baseAmount, t.isIncome);
    _load();
    debugPrint('[TXN-VM] addTransaction: _load done, _txs.length=${_txs.length}, key=${t.key}');
    return t.key as int;
  }

  /// Bulk [addTransaction]: one balance update and one reload for the batch.
  Future<void> addTransactions(List<Transaction> ts) async {
    if (ts.isEmpty) return;
    await _repository.addTransactions(ts);
    final delta = ts.fold(0.0, (sum, t) => sum + t.baseEffect);
    if (delta != 0) await updateBalance(_bal + delta);
    _load();
  }

  Future<void> deleteTransaction(Transaction t) async {
    debugPrint('[TXN-VM] deleteTransaction: key=${t.key} amount=${t.amount}');
    if (!t.isTransfer) await _updateBal(-t.baseAmount, t.isIncome);
    await _repository.deleteTransaction(t.key);
    _load();
    debugPrint('[TXN-VM] deleteTransaction: done, _txs.length=${_txs.length}');
  }

  Future<void> deleteMultipleTransactions(List<Transaction> ts) async {
    if (ts.isEmpty) return;
    double delta = 0;
    for (var t in ts) {
      delta -= t.baseEffect;
      await _repository.deleteTransaction(t.key);
    }
    if (delta != 0) await updateBalance(_bal + delta);
    _load();
  }

  Future<void> updateTransaction(Transaction old, Transaction next) async {
    debugPrint('[TXN-VM] updateTransaction: key=${old.key} '
        'old.amount=${old.amount} next.amount=${next.amount} '
        'old.category=${old.category} next.category=${next.category} '
        'old.account=${old.account} next.account=${next.account}');
    final d = next.baseEffect - old.baseEffect;
    if (d != 0) await updateBalance(_bal + d);
    // Capture the key before the repository write — Hive detaches `old`
    // (nulls its .key) once `next` is put in its place, so reading old.key
    // after the write always returned null and broke this reload check.
    final oldKey = old.key;
    await _repository.updateTransaction(oldKey, next);
    _load();
    final reloaded = findByKey(oldKey);
    debugPrint('[TXN-VM] updateTransaction: done. reloaded.category='
        '${reloaded?.category} reloaded.account=${reloaded?.account} '
        'reloaded.amount=${reloaded?.amount}');
  }

  /// Re-creates a transaction that was just deleted — the Undo action on the
  /// delete snackbar. Deleted HiveObjects can't be re-inserted under their
  /// old key, so this makes a fresh entry with the same fields (including
  /// the original date) rather than reusing [t] itself.
  Future<void> restoreTransaction(Transaction t) async {
    // The person-ledger link is dropped: its partner was removed (or
    // unlinked) by the delete being undone, so the old key is stale.
    await addTransaction(t.copy()..linkedPersonKey = null);
  }

  /// Same as [restoreTransaction] but for a bulk-delete Undo.
  Future<void> restoreTransactions(List<Transaction> ts) async {
    for (final t in ts) {
      await restoreTransaction(t);
    }
  }

  Future<void> updateBalance(double nb) async {
    await _repository.updateBalance(nb);
    _bal = nb;
    _updateHW();
    notifyListeners();
  }

  Future<void> _updateBal(double a, bool inc) async {
    final nb = _bal + (inc ? a : -a);
    await updateBalance(nb);
  }

  Future<void> deleteAllData() async {
    await _repository.clearAllData();
    _txs.clear();
    _bal = 0;
    _markDirty();
    notifyListeners();
    _updateHW();
  }

  // Range-only filter (no search query applied) — this is what the balance
  // card's income/expense stats are built from, so typing in search doesn't
  // change the numbers on a card that isn't showing search results.
  List<Transaction> get _rangeFilteredTransactions {
    if (_cachedRangeFilteredTransactions != null) {
      return _cachedRangeFilteredTransactions!;
    }

    final allSorted = sortedTransactions;
    DateTime? startDate;
    final now = DateTime.now();

    switch (_selectedRange) {
      case 'Day':
        startDate = DateTime(now.year, now.month, now.day);
        break;
      case 'Week':
        startDate = now.subtract(Duration(days: now.weekday - 1));
        startDate = DateTime(startDate.year, startDate.month, startDate.day);
        break;
      case 'Month':
        startDate = DateTime(now.year, now.month, 1);
        break;
      case 'Year':
        startDate = DateTime(now.year, 1, 1);
        break;
      case 'Custom':
        if (_customRangeStart == null || _customRangeEnd == null) {
          startDate = null;
        } else {
          final start = _customRangeStart!;
          final endExclusive =
              DateTime(_customRangeEnd!.year, _customRangeEnd!.month,
                      _customRangeEnd!.day)
                  .add(const Duration(days: 1));
          _cachedRangeFilteredTransactions = allSorted
              .where((t) =>
                  t.date.isAfter(start.subtract(const Duration(seconds: 1))) &&
                  t.date.isBefore(endExclusive))
              .toList();
          return _cachedRangeFilteredTransactions!;
        }
        break;
      case 'All':
      default:
        startDate = null;
    }

    _cachedRangeFilteredTransactions = allSorted
        .where((t) =>
            startDate == null ||
            t.date.isAfter(startDate.subtract(const Duration(seconds: 1))))
        .toList();

    return _cachedRangeFilteredTransactions!;
  }

  /// Matches [t] against the current search text: note, category, account,
  /// or the amount itself (as a whole number or with two decimal places) —
  /// not just note/category, so searching "500" or "cash" actually finds
  /// something.
  bool _matchesSearch(Transaction t) {
    if (_searchQuery == null) return true;
    final q = _searchQuery!;
    return t.note.toLowerCase().contains(q) ||
        t.category.toLowerCase().contains(q) ||
        t.account.toLowerCase().contains(q) ||
        t.amount.toStringAsFixed(0).contains(q) ||
        t.amount.toStringAsFixed(2).contains(q);
  }

  List<Transaction> get filteredTransactions {
    if (_cachedFilteredTransactions != null) {
      return _cachedFilteredTransactions!;
    }

    _cachedFilteredTransactions = _rangeFilteredTransactions.where((t) {
      // Filtering by a parent category includes its sub-categories.
      final matchesCategory = _filterCategory == null ||
          t.category == _filterCategory ||
          _expenseTree.covers(_filterCategory!, t.category) ||
          _incomeTree.covers(_filterCategory!, t.category);
      // A transfer moves money between two accounts — it belongs in both
      // account filters, not just the "from" side (t.account). Only
      // checking t.account was why a Cash→Savings transfer never showed
      // up when Savings was selected.
      final matchesAccount = _filterAccount == null ||
          t.account == _filterAccount ||
          (t.isTransfer && t.toAccount == _filterAccount);
      return _matchesSearch(t) && matchesCategory && matchesAccount;
    }).toList();

    return _cachedFilteredTransactions!;
  }

  /// True when the active search text has no hits in the selected date
  /// range but does match something outside it — lets the UI say "no
  /// results in <range>, try All time" instead of leaving a search that
  /// looks like it found nothing at all.
  bool get searchHasMatchesOutsideRange {
    if (_searchQuery == null || _selectedRange == 'All') return false;
    if (filteredTransactions.isNotEmpty) return false;
    return sortedTransactions.any(_matchesSearch);
  }

  Map<DateTime, List<Transaction>> get groupedFilteredTransactions {
    if (_cachedGroupedTransactions != null) return _cachedGroupedTransactions!;

    final txs = filteredTransactions;
    final grouped = <DateTime, List<Transaction>>{};
    for (var tx in txs) {
      final date = DateTime(tx.date.year, tx.date.month, tx.date.day);
      if (!grouped.containsKey(date)) {
        grouped[date] = [];
      }
      grouped[date]!.add(tx);
    }
    _cachedGroupedTransactions = grouped;
    return _cachedGroupedTransactions!;
  }

  List<dynamic>? _cachedHomeItems;

  List<dynamic> get homeItems {
    if (_cachedHomeItems != null) return _cachedHomeItems!;

    final grouped = groupedFilteredTransactions;
    final items = <dynamic>[];
    for (final entry in grouped.entries) {
      items.add(entry.key); // Date header
      for (int i = 0; i < entry.value.length; i++) {
        items.add({'transaction': entry.value[i], 'index': i});
      }
    }
    _cachedHomeItems = items;
    return items;
  }

  List<Transaction>? _cachedSortedTransactions;

  List<Transaction> get sortedTransactions {
    if (_cachedSortedTransactions != null) return _cachedSortedTransactions!;

    final l = List<Transaction>.from(_txs);
    switch (_sort) {
      case SortOption.dateNewest:
        l.sort((a, b) => b.date.compareTo(a.date));
        break;
      case SortOption.dateOldest:
        l.sort((a, b) => a.date.compareTo(b.date));
        break;
      case SortOption.amountHighest:
        l.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case SortOption.amountLowest:
        l.sort((a, b) => a.amount.compareTo(b.amount));
        break;
      case SortOption.category:
        l.sort((a, b) => a.category.compareTo(b.category));
        break;
    }
    _cachedSortedTransactions = l;
    return _cachedSortedTransactions!;
  }

  List<Transaction> getTransactionsInRange(DateTime start, DateTime end) =>
      sortedTransactions
          .where((t) =>
              t.date.isAfter(start.subtract(const Duration(seconds: 1))) &&
              t.date.isBefore(end.add(const Duration(days: 1))))
          .toList();

  // Not `filteredTransactions`: these feed the balance card's income/expense
  // stats, which should reflect the selected range, not the search box.
  double get totalSpend => _rangeFilteredTransactions
      .where((t) => !t.isIncome && !t.isTransfer)
      .fold(0.0, (s, t) => s + t.baseAmount);
  double get totalIncome => _rangeFilteredTransactions
      .where((t) => t.isIncome && !t.isTransfer)
      .fold(0.0, (s, t) => s + t.baseAmount);

  /// Call right after a wallet's currency or rate changes, passing the
  /// converter that was in force before. The stored total balance was built
  /// up from amounts converted at the old rates; this moves it by exactly
  /// the difference so it matches the ledger under the new ones.
  Future<void> rebaseBalance(CurrencyConverter previous) async {
    final now = CurrencyConverter.current;
    var delta = 0.0;
    for (final t in _txs) {
      if (t.isTransfer) continue;
      final sign = t.isIncome ? 1.0 : -1.0;
      delta += sign *
          (now.toBase(t.amount, t.account) -
              previous.toBase(t.amount, t.account));
    }
    if (delta != 0) await updateBalance(_bal + delta);
    _markDirty();
    notifyListeners();
  }

  void _showToast(Transaction t) => Fluttertoast.showToast(
        msg:
            "Detected ${t.isIncome ? 'Income' : 'Expense'}: $currencySymbol${t.amount}",
        backgroundColor: t.isIncome ? Colors.green : Colors.red,
        textColor: Colors.white,
      );

  void _updateHW() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    
    final monthTxs = _txs.where((t) => t.date.isAfter(startOfMonth.subtract(const Duration(seconds: 1))));
    // Transfers between the user's own accounts are neither.
    final monthIncome = monthTxs
        .where((t) => t.isIncome && !t.isTransfer)
        .fold(0.0, (s, t) => s + t.baseAmount);
    final monthExpense = monthTxs
        .where((t) => !t.isIncome && !t.isTransfer)
        .fold(0.0, (s, t) => s + t.baseAmount);
    
    String lastTxText = '';
    if (_txs.isNotEmpty) {
      final last = sortedTransactions.first;
      lastTxText = "${last.isIncome ? '+' : '-'}${last.amount.toStringAsFixed(0)} ${last.note}";
      if (lastTxText.length > 25) lastTxText = '${lastTxText.substring(0, 22)}...';
    }

    await HomeWidget.saveWidgetData(
        'balance', '$currencySymbol${totalBalance.toStringAsFixed(2)}');
    await HomeWidget.saveWidgetData('total_income', monthIncome.toString());
    await HomeWidget.saveWidgetData('total_expenses', monthExpense.toString());
    await HomeWidget.saveWidgetData('last_transaction', lastTxText);
    await HomeWidget.saveWidgetData('currency_symbol', currencySymbol);
    
    await HomeWidget.updateWidget(
        androidName: 'HomeWidgetProvider',
        iOSName: 'HomeWidget');
  }

  void _markDirty() {
    _cachedSortedTransactions = null;
    _cachedRangeFilteredTransactions = null;
    _cachedFilteredTransactions = null;
    _cachedGroupedTransactions = null;
    _cachedHomeItems = null;
  }

  @override
  void dispose() {
    _sub?.cancel();
    _balSub?.cancel();
    _setSub?.cancel();
    super.dispose();
  }
}
