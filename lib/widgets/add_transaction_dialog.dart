import 'package:aspends_tracker/core/services/attachment_store.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../core/models/transaction.dart';
import '../core/view_models/transaction_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/person_view_model.dart';
import '../core/models/person_transaction.dart';
import '../core/models/person.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/const/app_assets.dart';
import '../core/utils/transaction_utils.dart';
import '../core/utils/stale_reference_guard.dart';
import '../l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';

class AddTransactionDialog extends StatefulWidget {
  final bool isIncome;
  final Transaction? existingTransaction;
  final PersonTransaction? existingPersonTransaction;
  final String? initialNote;
  final double? initialAmount;
  // Pre-selects a category (e.g. from a parsed voice/SMS guess) without
  // forcing the user to accept it — they can still change it before saving.
  final String? initialCategory;
  // Set when opened from a specific person's own page (People tab): the
  // person picker is redundant there (the person is already implied), so
  // the dialog shows a single "also add to main transactions" toggle
  // instead of the full Save-to-Person card, and hides Transfer (meaningless
  // for a person-linked entry).
  final String? lockedPersonName;

  const AddTransactionDialog({
    super.key,
    required this.isIncome,
    this.existingTransaction,
    this.existingPersonTransaction,
    this.initialNote,
    this.initialAmount,
    this.initialCategory,
    this.lockedPersonName,
  });

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _note = TextEditingController();
  late String _category;
  late String _account;
  late DateTime _selectedDate;
  final List<String> _images = [];
  late FocusNode _amountFocusNode;
  bool _saveToPerson = false;
  String? _selectedPersonName;
  // Mutable copy of widget.isIncome — lets the type be corrected in place
  // (e.g. "logged as an expense, meant income") instead of forcing a
  // delete-and-recreate. Defaults to the existing transaction's own type
  // when editing, or the type the caller opened this dialog for otherwise.
  late bool _isIncome;
  // A transfer between two of the user's own accounts: excluded from
  // income/expense totals and doesn't move the overall balance. See
  // Transaction.isTransfer.
  bool _isTransfer = false;
  String? _toAccount;
  // Whether a person-linked transaction also gets a main-ledger twin. Reused
  // for both the locked (person-page) and unlocked (manual picker) flows.
  bool _addToMainLedger = true;
  // Guards against a double-tap firing _submit() twice while the first call
  // is still awaiting: the second call would reuse `old` (the widget's
  // existingTransaction/existingPersonTransaction) after Hive has already
  // detached it from the first write, crashing on `old.key as int` and, if
  // it got past that, creating a duplicate record instead of updating one.
  bool _isSubmitting = false;

  // True whenever this sheet is tied to a specific person — either adding a
  // new transaction from their page (lockedPersonName) or editing one of
  // their existing entries (existingPersonTransaction). Both cases hide the
  // Transfer option, and editing also hides the whole save-to-person section.
  bool get _isPersonContext =>
      widget.lockedPersonName != null || widget.existingPersonTransaction != null;

  @override
  void initState() {
    super.initState();
    _amountFocusNode = FocusNode();
    final tx = widget.existingTransaction;
    final ctx = widget.existingPersonTransaction;
    _isIncome = tx?.isIncome ?? widget.isIncome;
    _category = tx?.category ?? (widget.isIncome ? 'Salary' : 'Food');
    _account = tx?.account ?? 'Cash';
    _isTransfer = tx?.isTransfer ?? false;
    _toAccount = tx?.toAccount;
    _selectedDate = tx?.date ?? ctx?.date ?? DateTime.now();
    if (tx != null) {
      _amount.text = tx.amount.toString();
      _note.text = tx.note;
      _images.addAll(tx.imagePaths ?? []);
      _saveToPerson = false;
    } else if (ctx != null) {
      _amount.text = ctx.amount.toString();
      _note.text = ctx.note;
      _category = ctx.category ?? 'Other';
      _account = ctx.account ?? 'Cash';
      _saveToPerson = true;
      _selectedPersonName = ctx.personName;
      _addToMainLedger = ctx.linkedTransactionKey != null;
    } else {
      _note.text = widget.initialNote ?? '';
      _amount.text = widget.initialAmount?.abs().toStringAsFixed(2) ?? '';
      if (widget.initialCategory != null) {
        _category = widget.initialCategory!;
      }

      if (widget.lockedPersonName != null) {
        // Opened from that person's own page — the person is already
        // implied, no picker needed.
        _saveToPerson = true;
        _selectedPersonName = widget.lockedPersonName;
      } else {
        // Auto-detect if note refers to a person
        final initialNoteStr = widget.initialNote;
        if (initialNoteStr != null && initialNoteStr.isNotEmpty) {
          final pvm = context.read<PersonViewModel>();
          final matchingPerson = pvm.people.firstWhere(
            (p) =>
                p.name.toLowerCase() == initialNoteStr.toLowerCase() ||
                initialNoteStr.toLowerCase().contains(p.name.toLowerCase()),
            orElse: () => Person(name: ''),
          );
          if (matchingPerson.name.isNotEmpty) {
            _saveToPerson = true;
            _selectedPersonName = matchingPerson.name;
          }
        }
      }
    }
  }

  @override
  void dispose() {
    _amountFocusNode.dispose();
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) {
      debugPrint('[TXN] _submit ignored: already submitting');
      return;
    }
    debugPrint('[TXN] _submit start: saveToPerson=$_saveToPerson '
        'existingTransaction=${widget.existingTransaction?.key} '
        'existingPersonTransaction=${widget.existingPersonTransaction?.key} '
        'isTransfer=$_isTransfer addToMainLedger=$_addToMainLedger '
        'amountText="${_amount.text}"');
    if (!_formKey.currentState!.validate()) {
      debugPrint('[TXN] _submit aborted: form validation failed');
      return;
    }
    if (_isTransfer && _toAccount != null && _account == _toAccount) {
      debugPrint('[TXN] _submit aborted: transfer from/to account are the same');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(AppLocalizations.of(context)!.accountsMustDiffer),
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }
    final amount = double.parse(_amount.text);
    final vm = context.read<TransactionViewModel>();
    final pvm = context.read<PersonViewModel>();

    setState(() => _isSubmitting = true);
    try {
      if (_saveToPerson) {
        if (_selectedPersonName == null || _selectedPersonName!.isEmpty) {
          debugPrint('[TXN] _submit aborted: no person selected');
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(AppLocalizations.of(context)!.pleaseSelectPerson),
            behavior: SnackBarBehavior.floating,
          ));
          return;
        }

        if (widget.existingPersonTransaction != null) {
          debugPrint('[TXN] -> _updateExistingPersonTransaction');
          await _updateExistingPersonTransaction(vm, pvm, amount);
        } else {
          debugPrint('[TXN] -> _saveNewPersonTransaction');
          await _saveNewPersonTransaction(vm, pvm, amount);
        }
      } else {
        if (widget.existingTransaction != null) {
          debugPrint('[TXN] -> _updateExistingTransaction');
          await _updateExistingTransaction(vm, pvm, amount);
        } else {
          debugPrint('[TXN] -> _saveNewTransaction');
          await _saveNewTransaction(vm, pvm, amount);
        }
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
    debugPrint('[TXN] _submit done, mounted=$mounted, popping sheet');
    if (mounted) Navigator.pop(context);
  }

  /// See [isStaleKey] — surfaces the same message this sheet's edit paths
  /// need when the record they were opened for turns out to be stale,
  /// instead of crashing with a null cast (which looked like a freeze).
  bool _warnIfStale(dynamic key) {
    if (!isStaleKey(key)) return false;
    if (mounted) warnStaleReference(context, '_submit');
    return true;
  }

  /// Builds the main-ledger Transaction fields shared by add/update, so the
  /// person-linked twin always carries the same category/account/etc.
  Transaction _buildLinkedTransaction({int? linkedPersonKey}) => Transaction(
        amount: double.parse(_amount.text),
        note: _note.text,
        date: _selectedDate,
        isIncome: _isIncome,
        category: _category,
        account: _account,
        imagePaths: _images,
        linkedPersonKey: linkedPersonKey,
      );

  Future<void> _updateExistingPersonTransaction(
      TransactionViewModel vm, PersonViewModel pvm, double amount) async {
    final old = widget.existingPersonTransaction!;
    if (_warnIfStale(old.key)) return;
    // Read once up front: `old` is a HiveObject, and pvm.updatePersonTransaction
    // below puts a replacement in its box slot, which detaches `old` and nulls
    // old.key — reading old.key again after that returns null, not the real key.
    final oldKey = old.key as int;
    int? linkedKey = old.linkedTransactionKey;
    debugPrint('[TXN] _updateExistingPersonTransaction old.key=$oldKey '
        'old.linkedTransactionKey=$linkedKey addToMainLedger=$_addToMainLedger '
        'amount=$amount category=$_category account=$_account');

    if (_addToMainLedger && linkedKey == null) {
      // Wasn't linked to the main ledger before — link it now.
      linkedKey = await vm.addTransaction(
          _buildLinkedTransaction(linkedPersonKey: oldKey));
    } else if (!_addToMainLedger && linkedKey != null) {
      // Was linked — the toggle just turned it off, drop the main-ledger twin.
      final linkedTx = vm.findByKey(linkedKey);
      if (linkedTx != null) await vm.deleteTransaction(linkedTx);
      linkedKey = null;
    } else if (_addToMainLedger && linkedKey != null) {
      // Stays linked — keep the main-ledger twin in sync.
      final linkedTx = vm.findByKey(linkedKey);
      if (linkedTx != null) {
        await vm.updateTransaction(
            linkedTx, _buildLinkedTransaction(linkedPersonKey: oldKey));
      }
    }

    await pvm.updatePersonTransaction(
      old,
      PersonTransaction(
        personName: _selectedPersonName!,
        amount: amount,
        note: _note.text,
        date: _selectedDate,
        isIncome: _isIncome,
        category: _category,
        account: _account,
        linkedTransactionKey: linkedKey,
      ),
    );
    debugPrint('[TXN] _updateExistingPersonTransaction done, new linkedKey=$linkedKey');
  }

  Future<void> _saveNewPersonTransaction(
      TransactionViewModel vm, PersonViewModel pvm, double amount) async {
    debugPrint('[TXN] _saveNewPersonTransaction person=$_selectedPersonName '
        'amount=$amount addToMainLedger=$_addToMainLedger '
        'convertingFromTxKey=${widget.existingTransaction?.key}');
    // Converting an existing normal transaction into a person transaction.
    if (widget.existingTransaction != null) {
      await vm.deleteTransaction(widget.existingTransaction!);
    }

    // The money itself still moved through one of the user's own accounts
    // (they paid for it, or received it) — recorded in the main ledger too
    // when the toggle is on, so "who owes what" tracking in People doesn't
    // silently leave it out of the Home balance and charts.
    int? linkedKey;
    if (_addToMainLedger) {
      linkedKey = await vm.addTransaction(_buildLinkedTransaction());
    }

    final personKey = await pvm.addPersonTransaction(
      PersonTransaction(
        personName: _selectedPersonName!,
        amount: amount,
        note: _note.text,
        date: _selectedDate,
        isIncome: _isIncome,
        category: _category,
        account: _account,
        linkedTransactionKey: linkedKey,
      ),
      _selectedPersonName!,
    );

    if (linkedKey != null) {
      final linkedTx = vm.findByKey(linkedKey);
      if (linkedTx != null) {
        await vm.updateTransaction(
            linkedTx, _buildLinkedTransaction(linkedPersonKey: personKey));
      }
    }
    debugPrint('[TXN] _saveNewPersonTransaction done, personKey=$personKey linkedKey=$linkedKey');
  }

  Future<void> _updateExistingTransaction(
      TransactionViewModel vm, PersonViewModel pvm, double amount) async {
    final old = widget.existingTransaction!;
    if (_warnIfStale(old.key)) return;
    // Captured up front — vm.updateTransaction below detaches `old` (Hive
    // nulls its .key once the replacement is put in its box slot).
    final oldKey = old.key;
    debugPrint('[TXN] _updateExistingTransaction old.key=$oldKey '
        'old.linkedPersonKey=${old.linkedPersonKey} amount=$amount '
        'category=$_category account=$_account isTransfer=$_isTransfer');
    final next = Transaction(
      amount: amount,
      note: _note.text,
      date: _selectedDate,
      isIncome: _isIncome,
      category: _isTransfer ? 'Transfer' : _category,
      account: _account,
      imagePaths: _images,
      isTransfer: _isTransfer,
      toAccount: _isTransfer ? _toAccount : null,
      linkedPersonKey: old.linkedPersonKey,
    );
    await vm.updateTransaction(old, next);
    debugPrint('[TXN] _updateExistingTransaction: vm.updateTransaction done for key=$oldKey');

    // Keep the person-side twin (if any) in sync too — this is what used to
    // silently go stale: editing here never touched the People-tab copy.
    if (old.linkedPersonKey != null) {
      final linkedPersonTx = pvm.findByKey(old.linkedPersonKey);
      if (linkedPersonTx != null) {
        await pvm.updatePersonTransaction(
          linkedPersonTx,
          PersonTransaction(
            personName: linkedPersonTx.personName,
            amount: amount,
            note: _note.text,
            date: _selectedDate,
            isIncome: _isIncome,
            category: _category,
            account: _account,
            linkedTransactionKey: linkedPersonTx.linkedTransactionKey,
          ),
        );
      }
    }
    debugPrint('[TXN] _updateExistingTransaction: linked person tx sync done');
  }

  Future<void> _saveNewTransaction(
      TransactionViewModel vm, PersonViewModel pvm, double amount) async {
    debugPrint('[TXN] _saveNewTransaction amount=$amount isIncome=$_isIncome '
        'category=$_category account=$_account isTransfer=$_isTransfer '
        'convertingFromPersonTxKey=${widget.existingPersonTransaction?.key}');
    // Converting an existing person transaction into a normal one.
    if (widget.existingPersonTransaction != null) {
      await pvm.deleteTransaction(widget.existingPersonTransaction!);
    }

    final tx = Transaction(
      amount: amount,
      note: _note.text,
      date: _selectedDate,
      isIncome: _isIncome,
      category: _isTransfer ? 'Transfer' : _category,
      account: _account,
      imagePaths: _images,
      originalText: widget.initialNote,
      source: widget.initialNote != null
          ? AppLocalizations.of(context)!.sourceManualAddHistory
          : null,
      isTransfer: _isTransfer,
      toAccount: _isTransfer ? _toAccount : null,
    );
    final newKey = await vm.addTransaction(tx);
    debugPrint('[TXN] _saveNewTransaction: vm.addTransaction done, newKey=$newKey');
    if (!_isTransfer) await _syncPerson(tx, newKey, vm, pvm);
  }

  /// Auto-links a normal transaction to a person mentioned by name in its
  /// note — but only when exactly one saved person matches. Linking every
  /// match used to record the transaction's *full* amount as a debt for
  /// each person mentioned (so "Dinner with John and Jane" created two
  /// separate full-amount dues instead of a split); when more than one name
  /// matches there's no way to know how to divide it, so this now leaves it
  /// to the user to add the split manually rather than guess.
  Future<void> _syncPerson(Transaction tx, int txKey, TransactionViewModel vm,
      PersonViewModel pvm) async {
    if (tx.note.isEmpty) return;
    final matches = pvm.people
        .where((p) => tx.note.toLowerCase().contains(p.name.toLowerCase()))
        .toList();
    if (matches.isEmpty) return;

    if (matches.length > 1) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content:
            Text(AppLocalizations.of(context)!.multiplePeopleMentioned),
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }

    final p = matches.first;
    // Carries category/account over and links back to `tx` so a later edit
    // from Home (see _updateExistingTransaction) keeps this copy in sync —
    // previously this created a disconnected, unlabeled duplicate.
    final personKey = await pvm.addPersonTransaction(
        PersonTransaction(
          personName: p.name,
          amount: tx.amount,
          note: tx.note,
          date: tx.date,
          isIncome: tx.isIncome,
          category: tx.category,
          account: tx.account,
          linkedTransactionKey: txKey,
        ),
        p.name);
    await vm.updateTransaction(
        tx, _buildLinkedTransaction(linkedPersonKey: personKey));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(AppLocalizations.of(context)!.linkedToRecord(p.name)),
      behavior: SnackBarBehavior.floating,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final tvm = context.watch<ThemeViewModel>();
    final isDark = tvm.isDarkMode;
    // Tree order keeps each sub-category next to its parent in the picker.
    final categoryTree = tvm.treeFor(isIncome: _isIncome);
    final cats = categoryTree.ordered;
    final accs = tvm.accounts;
    // Transfer gets its own color so it doesn't read as either income or expense.
    final typeColor = _isTransfer
        ? AppColors.accentIndigo
        : (_isIncome ? AppColors.accentGreen : AppColors.accentRed);

    if (!cats.contains(_category)) {
      _category = cats.isNotEmpty ? cats.first : 'Other';
    }
    if (!accs.contains(_account)) {
      _account = accs.isNotEmpty ? accs.first : 'Cash';
    }

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 550),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.borderRadiusLarge)),
            ),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Drag handle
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
                    // Type selector — lets a wrongly-picked Income/Expense be
                    // corrected in place instead of forcing a delete and
                    // recreate, and offers Transfer for moving money between
                    // the user's own accounts (excluded from income/expense
                    // totals; see Transaction.isTransfer).
                    _buildTypeSelector(theme, l10n),
                    const SizedBox(height: 12),
                    // Stylized Amount Header
                    GestureDetector(
                      // tap to enable show input for amount
                      onTap: () {
                        _amountFocusNode.requestFocus();
                        if (_amount.text == '0.00' || _amount.text == '0') {
                          _amount.text = '';
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: AppDimensions.paddingLarge,
                            horizontal: AppDimensions.paddingXLarge),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              typeColor
                                  .withValues(alpha: isDark ? 0.15 : 0.08),
                              typeColor
                                  .withValues(alpha: isDark ? 0.10 : 0.02),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusLarge),
                          border: Border.all(
                            color: typeColor
                                .withValues(alpha: isDark ? 0.2 : 0.1),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.amount,
                              style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeXSmall,
                                fontWeight: FontWeight.bold,
                                color: typeColor
                                    .withValues(alpha: 0.6),
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Auto-shrinks as a matter of course: FittedBox
                            // scales the whole symbol+digits group down to
                            // whatever width the card actually has, instead
                            // of guessing a font size from character count.
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    // The amount is entered in the selected
                                    // wallet's own currency.
                                    tvm.converter.symbolFor(_account),
                                    style: GoogleFonts.dmSans(
                                      fontSize: AppTypography.fontSizeXXLarge,
                                      fontWeight: AppTypography.fontWeightBlack,
                                      color: typeColor,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IntrinsicWidth(
                                    child: TextFormField(
                                      controller: _amount,
                                      focusNode: _amountFocusNode,
                                      keyboardType: TextInputType.number,
                                      onChanged: (val) {
                                        setState(() {});
                                      },
                                      style: GoogleFonts.bayon(
                                        fontSize:
                                            AppTypography.fontSizeGigantic + 10,
                                        color: typeColor,
                                        letterSpacing: 0,
                                        height: 1,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: '0',
                                        hintStyle: GoogleFonts.bayon(
                                          color: typeColor
                                              .withValues(alpha: 0.2),
                                        ),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        filled: false,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                      textAlign: TextAlign.start,
                                      validator: (v) {
                                        if (v == null || v.trim().isEmpty) {
                                          return l10n.requiredField;
                                        }
                                        final n = double.tryParse(v.trim());
                                        if (n == null || n <= 0) {
                                          return l10n.invalidAmount;
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Quick category chips — the fastest way to pick a common
                    // one; the "Category" field below opens the full picker for
                    // everything else, so no separate heading is needed here.
                    // Hidden for a transfer, which has no category — see the
                    // From/To account row below instead.
                    if (!_isTransfer)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: cats.map((cat) {
                          final isSelected = _category == cat;
                          final color = TransactionUtils.getCategoryColor(cat);
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ZoomTapAnimation(
                              onTap: () {
                                AppHaptics.selectionClick();
                                setState(() => _category = cat);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? color.withValues(alpha: 0.15)
                                      : isDark
                                          ? Colors.white.withValues(alpha: 0.05)
                                          : Colors.black
                                              .withValues(alpha: 0.03),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected
                                        ? color.withValues(alpha: 0.4)
                                        : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      TransactionUtils.getCategorySvg(cat),
                                      colorFilter: ColorFilter.mode(
                                          isSelected ? color : Colors.grey,
                                          BlendMode.srcIn),
                                      width: 16,
                                      height: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      categoryTree.displayName(cat),
                                      style: GoogleFonts.dmSans(
                                        fontSize: 13,
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.w500,
                                        color: isSelected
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
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Date & Category Pickers Row — for a transfer this
                    // becomes From/To Account instead (no category applies).
                    Row(
                      children: [
                        Expanded(
                          child: _isTransfer
                              ? _picker(l10n.account, _account, accs,
                                  (v) => setState(() => _account = v), 'Account')
                              : _picker(
                                  l10n.category,
                                  _category,
                                  cats,
                                  (v) => setState(() => _category = v),
                                  _isIncome ? 'Income' : 'Expense'),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _isTransfer
                              ? _picker(
                                  l10n.toAccountLabel,
                                  _toAccount ?? _account,
                                  accs,
                                  (v) => setState(() => _toAccount = v),
                                  'Account')
                              : _picker(l10n.account, _account, accs,
                                  (v) => setState(() => _account = v),
                                  'Account'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Date Picker
                    _picker(
                        l10n.date,
                        DateFormat('dd MMM, yyyy').format(_selectedDate),
                        [],
                        (v) {},
                        'Date'),

                    const SizedBox(height: 16),

                    if (_isTransfer) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.accentIndigo.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusMinLarge),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline,
                                size: 16, color: AppColors.accentIndigo),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                l10n.transferDesc,
                                style: GoogleFonts.dmSans(
                                  fontSize: AppTypography.fontSizeXSmall,
                                  color: AppColors.accentIndigo,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],


                    if (!_isTransfer) _buildSaveToPersonSection(theme, l10n),

                    const SizedBox(height: 16),

                    // Note Input
                    TextFormField(
                      controller: _note,
                      maxLines: 2,
                      style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.w600,
                        fontSize: AppTypography.fontSizeSmall + 1,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.note,
                        labelStyle: GoogleFonts.dmSans(
                          color: theme.textTheme.bodySmall?.color
                              ?.withValues(alpha: 0.5),
                        ),
                        floatingLabelStyle: GoogleFonts.dmSans(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset(
                            SvgAppIcons.noteIcon,
                            colorFilter: ColorFilter.mode(
                                theme.colorScheme.primary
                                    .withValues(alpha: 0.8),
                                BlendMode.srcIn),
                            width: 20,
                            height: 20,
                          ),
                        ),
                        filled: true,
                        fillColor: theme.colorScheme.surface,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusMinLarge),
                          borderSide: BorderSide(
                              color: theme.dividerColor.withValues(alpha: 0.1)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusMinLarge),
                          borderSide: BorderSide(
                              color: theme.colorScheme.primary, width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    if (_images.isNotEmpty) ...[
                      _imageGrid(),
                      const SizedBox(height: 16),
                    ],

                    // Action Buttons
                    Row(
                      children: [
                        ZoomTapAnimation(
                          onTap: () async {
                            final img = await ImagePicker()
                                .pickImage(source: ImageSource.gallery);
                            if (img == null) return;
                            final saved =
                                await AttachmentStore.persist(img.path);
                            if (!mounted) return;
                            setState(() => _images.add(saved));
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: theme.colorScheme.primary
                                    .withValues(alpha: 0.2),
                              ),
                            ),
                            child: Icon(Icons.add_a_photo_rounded,
                                color: theme.colorScheme.primary),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _isSubmitting ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: typeColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.borderRadiusFull),
                              ),
                            ),
                            child: Text(
                              widget.existingTransaction != null
                                  ? l10n.updateTransactionButton
                                  : l10n.saveTransactionButton,
                              style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeMedium,
                                fontWeight: AppTypography.fontWeightBlack,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector(ThemeData theme, AppLocalizations l10n) {
    Widget segment(String label, bool selected, Color color, VoidCallback onTap) {
      return Expanded(
        child: ZoomTapAnimation(
          onTap: () {
            AppHaptics.selectionClick();
            onTap();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected ? color.withValues(alpha: 0.15) : Colors.transparent,
              borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
              border: Border.all(
                color: selected ? color.withValues(alpha: 0.5) : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                fontSize: AppTypography.fontSizeSmall,
                color: selected ? color : theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          segment(l10n.income, !_isTransfer && _isIncome, AppColors.accentGreen,
              () => setState(() {
                    _isIncome = true;
                    _isTransfer = false;
                  })),
          const SizedBox(width: 4),
          segment(l10n.expense, !_isTransfer && !_isIncome, AppColors.accentRed,
              () => setState(() {
                    _isIncome = false;
                    _isTransfer = false;
                  })),
          // Transfer is money moving between the user's own accounts — it
          // doesn't apply to a transaction that's tied to a person, whether
          // adding one (locked) or editing one that already exists.
          if (!_isPersonContext) ...[
            const SizedBox(width: 4),
            segment(l10n.transferLabel, _isTransfer, AppColors.accentIndigo,
                () => setState(() {
                      _isTransfer = true;
                      _toAccount ??= _account;
                    })),
          ],
        ],
      ),
    );
  }

  Widget _buildSaveToPersonSection(ThemeData theme, AppLocalizations l10n) {
    // Editing a transaction that's already tied to a person — the link
    // (and its "also add to main transactions" state) was decided when it
    // was created, so there's nothing left to show here.
    if (widget.existingPersonTransaction != null) return const SizedBox.shrink();

    final locked = widget.lockedPersonName != null;

    // Opened from a specific person's page: the person is already implied,
    // so there's nothing to pick — just the one toggle, no card around it.
    if (locked) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              l10n.alsoAddToMainTransactions,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          ),
          Switch(
            value: _addToMainLedger,
            onChanged: (val) {
              AppHaptics.lightImpact();
              setState(() => _addToMainLedger = val);
            },
          ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.person_outline_rounded,
                        color: theme.colorScheme.primary, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.saveToPerson,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.bold,
                          fontSize: AppTypography.fontSizeSmall + 1,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _saveToPerson,
                onChanged: (val) {
                  AppHaptics.lightImpact();
                  setState(() {
                    _saveToPerson = val;
                    if (val && _selectedPersonName == null) {
                      final pvm = context.read<PersonViewModel>();
                      if (pvm.people.isNotEmpty) {
                        _selectedPersonName = pvm.people.first.name;
                      }
                    }
                  });
                },
              ),
            ],
          ),
          if (_saveToPerson) ...[
            const Divider(height: 16),
            const SizedBox(height: 4),
            Consumer<PersonViewModel>(
              builder: (context, pvm, child) {
                if (pvm.people.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      l10n.noPeopleCreateHint,
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                final peopleNames = pvm.people.map((p) => p.name).toList();
                if (_selectedPersonName == null ||
                    !peopleNames.contains(_selectedPersonName)) {
                  _selectedPersonName = peopleNames.first;
                }

                return _picker(
                  l10n.selectPersonLabel,
                  _selectedPersonName!,
                  peopleNames,
                  (v) => setState(() => _selectedPersonName = v),
                  'Person',
                );
              },
            ),
            // "Also add to main transactions" — replaces the old behavior of
            // always silently double-writing. Off means the transaction
            // lives only in this person's ledger, nothing else.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.alsoAddToMainTransactions,
                    style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeSmall,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    ),
                  ),
                ),
                Switch(
                  value: _addToMainLedger,
                  onChanged: (val) {
                    AppHaptics.lightImpact();
                    setState(() => _addToMainLedger = val);
                  },
                ),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }

  Widget _picker(String label, String val, List<String> items,
      ValueChanged<String> onDone, String type) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeXSmall, color: Colors.grey)),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            if (type == 'Date') {
              final date = await showDatePicker(
                context: context,
                initialDate: _selectedDate,
                firstDate: DateTime(2000),
                // Capped to today — a transaction dated in the future used
                // to be allowed up to a year out with no warning, which
                // silently vanished it from every Day/Week/Month/Year view
                // (all relative to "now") until that date arrived.
                lastDate: DateTime.now(),
              );
              if (date != null) setState(() => _selectedDate = date);
            } else if (type == 'Category' || type == 'Income' || type == 'Expense') {
              // Income/Expense here means "this is the category field, and
              // its icon-picker grid" — not the manage-items list, which is
              // what the (otherwise identical) type tag used to fall through
              // to below.
              _showCategoryGrid(context, items, val, onDone);
            } else {
              _showManageItems(context, type, items, val, onDone);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.withAlpha(100)),
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusSmall),
            ),
            child: Row(
              children: [
                if (type == 'Date') ...[
                  const Icon(Icons.calendar_today,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                ] else if (type == 'Income' || type == 'Expense') ...[
                  SvgPicture.asset(TransactionUtils.getCategorySvg(val),
                      colorFilter: ColorFilter.mode(
                          TransactionUtils.getCategoryColor(val),
                          BlendMode.srcIn),
                      width: 18,
                      height: 18),
                  const SizedBox(width: 8),
                ] else if (type == 'Person') ...[
                  const Icon(Icons.person_outline_rounded,
                      size: 18, color: Colors.grey),
                  const SizedBox(width: 8),
                ],
                Expanded(child: Text(val, style: GoogleFonts.dmSans())),
                if (type != 'Date') const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showCategoryGrid(BuildContext context, List<String> items, String val,
      ValueChanged<String> onDone) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: theme.dividerColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              l10n.selectCategoryTitle,
              style: GoogleFonts.dmSans(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final category = items[index];
                  final isSelected = category == val;
                  final color = TransactionUtils.getCategoryColor(category);
                  final iconSvg = TransactionUtils.getCategorySvg(category);

                  return ZoomTapAnimation(
                    onTap: () {
                      AppHaptics.lightImpact();
                      onDone(category);
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? color.withValues(alpha: 0.1)
                            : isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.black.withValues(alpha: 0.03),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? color.withValues(alpha: 0.5)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              iconSvg,
                              colorFilter:
                                  ColorFilter.mode(color, BlendMode.srcIn),
                              width: 24,
                              height: 24,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category,
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected ? color : null,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Localized "Select {type}" title for the manage-items sheet. [type] is
  /// the internal identifier ('Account' / 'Person') passed by [_picker].
  String _selectItemsTitle(AppLocalizations l10n, String type) {
    return l10n
        .selectItemTitle(type == 'Person' ? l10n.personSingular : l10n.account);
  }

  void _showManageItems(BuildContext context, String type, List<String> items,
      String selected, ValueChanged<String> onDone) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (c) => StatefulBuilder(builder: (c, setStateSheet) {
        final theme = Theme.of(c);
        final isDark = theme.brightness == Brightness.dark;
        final tvm = c.watch<ThemeViewModel>();
        final currentItems = (type == 'Income')
            ? tvm.incomeCategories
            : (type == 'Expense')
                ? tvm.expenseCategories
                : (type == 'Person')
                    ? items
                    : tvm.accounts;

        return Container(
          decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.borderRadiusXLarge))),
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          height: MediaQuery.of(c).size.height * 0.55,
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: theme.dividerColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(_selectItemsTitle(l10n, type),
                  style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeLarge - 2,
                      fontWeight: AppTypography.fontWeightBold)),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: currentItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (c, i) {
                    final item = currentItems[i];
                    final isSelected = item == selected;
                    final categoryColor =
                        (type == 'Income' || type == 'Expense')
                            ? TransactionUtils.getCategoryColor(item)
                            : theme.colorScheme.primary;

                    return ZoomTapAnimation(
                      onTap: () {
                        AppHaptics.selectionClick();
                        onDone(item);
                        Navigator.pop(c);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? categoryColor.withValues(alpha: 0.1)
                              : isDark
                                  ? Colors.white.withValues(alpha: 0.04)
                                  : Colors.black.withValues(alpha: 0.02),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusMinLarge),
                          border: Border.all(
                            color: isSelected
                                ? categoryColor.withValues(alpha: 0.35)
                                : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            if (type == 'Income' || type == 'Expense')
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: categoryColor.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  TransactionUtils.getCategorySvg(item),
                                  colorFilter: ColorFilter.mode(
                                      categoryColor, BlendMode.srcIn),
                                  width: 18,
                                  height: 18,
                                ),
                              )
                            else if (type == 'Person')
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: theme.colorScheme.primary
                                    .withValues(alpha: 0.12),
                                child: Icon(Icons.person_rounded,
                                    size: 18, color: theme.colorScheme.primary),
                              )
                            else
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary
                                      .withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                    Icons.account_balance_wallet_rounded,
                                    size: 18,
                                    color: theme.colorScheme.primary),
                              ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(item,
                                  style: GoogleFonts.dmSans(
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? categoryColor
                                        : theme.colorScheme.onSurface,
                                  )),
                            ),
                            if (isSelected)
                              Icon(Icons.check_circle_rounded,
                                  color: categoryColor, size: 20),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _imageGrid() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _images.length,
        itemBuilder: (c, i) => Stack(children: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 90,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusMedium),
              image: DecorationImage(
                  image: FileImage(File(_images[i])), fit: BoxFit.cover),
            ),
          ),
          Positioned(
              top: 4,
              right: 16,
              child: GestureDetector(
                onTap: () => setState(() => _images.removeAt(i)),
                child: const CircleAvatar(
                    radius: 10,
                    backgroundColor: AppColors.accentRed,
                    child: Icon(Icons.close,
                        size: AppTypography.fontSizeXSmall,
                        color: Colors.white)),
              )),
        ]),
      ),
    );
  }
}
