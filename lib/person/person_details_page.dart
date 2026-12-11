import 'package:aspends_tracker/core/services/attachment_store.dart';
import 'dart:ui';
import 'package:aspends_tracker/core/utils/blur_utils.dart';
import 'package:aspends_tracker/core/const/app_colors.dart';
import 'package:aspends_tracker/core/const/app_dimensions.dart';
import 'package:aspends_tracker/widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../core/const/app_assets.dart';
import '../core/models/person.dart';
import '../core/models/person_transaction.dart';
import '../core/view_models/person_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../../widgets/header_delegate.dart';
import '../../widgets/add_transaction_dialog.dart';
import '../../widgets/glass_app_bar.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/empty_state_illustrations.dart';
import '../../widgets/person_transaction_item.dart';
import '../../widgets/person_detail_header.dart';
import '../../widgets/tour_target.dart';
import '../core/const/app_typography.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import '../core/services/tour_service.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';
import '../core/utils/stale_reference_guard.dart';
import '../core/utils/undo_snackbar.dart';

class PersonDetailPage extends StatefulWidget {
  final Person person;

  const PersonDetailPage({super.key, required this.person});

  @override
  State<PersonDetailPage> createState() => _PersonDetailPageState();
}

class _PersonDetailPageState extends State<PersonDetailPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late ScrollController _scrollController;
  bool _showFab = true;
  PersonTransactionSortOption _sortOption =
      PersonTransactionSortOption.dateNewest;

  // Pointer-hint tour — see the matching fields/comment in _HomePageState.
  // This page is pushed fresh via Navigator each time (no shared PageView
  // to worry about), so it can simply start once from initState.
  // One key per stop; the order they play in is _tourStops below.
  final GlobalKey _tourHeaderKey = GlobalKey();
  final GlobalKey _tourEditKey = GlobalKey();
  final GlobalKey _tourPayNowKey = GlobalKey();
  final GlobalKey _tourSummaryKey = GlobalKey();
  final GlobalKey _tourRequestKey = GlobalKey();
  final GlobalKey _tourSortKey = GlobalKey();
  final GlobalKey _tourFirstTxKey = GlobalKey();
  final GlobalKey _tourActionsKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    // The header fades and slides in; the tour must wait for it to land or
    // it measures the header mid-slide.
    // (orCancel + a swallowed cancel: resolves either way, even if the page
    // is disposed mid-animation.)
    final entrance = Future.wait([
      _fadeController.forward().orCancel.then((_) {}, onError: (Object _) {}),
      _slideController.forward().orCancel.then((_) {}, onError: (Object _) {}),
    ]);
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _maybeStartTour(entrance));
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (!_scrollController.hasClients || !mounted) return;
      final atTop = _scrollController.position.pixels <= 0;
      final txs =
          context.read<PersonViewModel>().transactionsFor(widget.person.name);
      final isEmpty = txs.isEmpty;
      final shouldShowFab = atTop || isEmpty;

      // Only update state if there's an actual change
      if (shouldShowFab != _showFab) {
        setState(() => _showFab = shouldShowFab);
      }
    });
  }

  /// Plays the Person Details tour once, the first time any person's page is
  /// opened (not once per person), after the page transition and the header's
  /// entrance animation have finished.
  void _maybeStartTour(Future<void> entrance) {
    TourService.play(
      Tour.personDetails,
      context: context,
      isActive: () => mounted,
      alsoWaitFor: entrance,
      stops: _tourStops,
    );
  }

  /// Top to bottom, the destructive long-press warning last. Stops whose
  /// target isn't on screen (Pay Now when nothing's owed, Request Money when
  /// nothing's owed to you, the first row of an empty history) are dropped.
  List<TourStop> _tourStops() => [
        TourStop(_tourPayNowKey),
        TourStop(_tourEditKey),
        TourStop(_tourSummaryKey),
        TourStop(_tourRequestKey),
        TourStop(_tourSortKey),
        TourStop(_tourFirstTxKey),
        TourStop(_tourActionsKey),
        TourStop(_tourHeaderKey),
      ];

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _payNow(double total, Person person) async {
    final l10n = AppLocalizations.of(context)!;
    if (person.upiId == null || person.upiId!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.upiIdNotSet),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final amount = total.abs();
    final uri = Uri.parse(
        'upi://pay?pa=${person.upiId}&pn=${Uri.encodeComponent(person.name)}&am=${amount.toStringAsFixed(2)}&cu=INR');

    if (await canLaunchUrl(uri)) {
      AppHaptics.mediumImpact();
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.couldNotFindUpiApp),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // watch, not read: the transaction list below is built from
    // getGroupedTransactionsFor, which isn't covered by the selects further
    // down (those only cover the person's identity and running total) — an
    // edit that doesn't change the total (e.g. just category/account)
    // notified this ViewModel but never triggered a rebuild, so the list
    // stayed stale until the page was popped and reopened.
    final viewModel = context.watch<PersonViewModel>();
    final person =
        context.select<PersonViewModel, Person>((vm) => vm.people.firstWhere(
              (p) => p.key == widget.person.key,
              orElse: () => widget.person,
            ));
    final groupedTxs = viewModel.getGroupedTransactionsFor(
        person.name, _sortOption,
        todayLabel: l10n.todayLabel, yesterdayLabel: l10n.yesterdayLabel);
    final total = context.select<PersonViewModel, double>(
        (vm) => vm.getTotalForPerson(person.name));
    final txsCount =
        groupedTxs.values.fold(0, (prev, element) => prev + element.length);

    final isPositive = total >= 0;
    final theme = Theme.of(context);
    // UPI (Pay Now / Request Money QR) is India-only — the deep link this
    // page builds is hardcoded to INR, so hide both actions for any other
    // app currency instead of surfacing a button that can't actually work.
    final isInrCurrency =
        context.select<ThemeViewModel, String>((vm) => vm.currencyCode) ==
            'INR';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: AnimatedSlide(
        offset: _showFab ? Offset.zero : const Offset(0, 2),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: _showFab ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: FloatingActionBar(
            tourKey: _tourActionsKey,
            onSettle: () {
              _settleBalance(context, total, person);
            },
            onMinus: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                barrierColor: Colors.black.withValues(alpha: 0.3),
                builder: (context) => ConditionalBackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  isRouteBarrier: true,
                  child: AddTransactionDialog(
                    isIncome: false,
                    lockedPersonName: widget.person.name,
                  ),
                ),
              );
            },
            onPlus: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                barrierColor: Colors.black.withValues(alpha: 0.3),
                builder: (context) => ConditionalBackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  isRouteBarrier: true,
                  child: AddTransactionDialog(
                    isIncome: true,
                    lockedPersonName: widget.person.name,
                  ),
                ),
              );
            },
          ),
        ),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: person.name,
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                AppHaptics.lightImpact();
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.only(
                    left: AppDimensions.paddingSmall +
                        AppDimensions.paddingSmall),
                child: Center(
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.dividerColor.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: SvgPicture.asset(
                        SvgAppIcons.backButtonIcon,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              if (!isPositive && isInrCurrency)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: TourTarget(
                    stopKey: _tourPayNowKey,
                    title: l10n.tourPayNowTitle,
                    description: l10n.tourPayNowDesc,
                    circle: true,
                    child: GestureDetector(
                      onTap: () => _payNow(total, person),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.accentRed.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.accentRed.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.payment_rounded,
                            color: AppColors.accentRed,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: TourTarget(
                  stopKey: _tourEditKey,
                  title: l10n.tourEditPersonTitle,
                  description: l10n.tourEditPersonDesc,
                  circle: true,
                  child: GestureDetector(
                    onTap: () {
                      AppHaptics.lightImpact();
                      _showEditPersonDialog(context, person);
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.dividerColor.withValues(alpha: 0.1),
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: SvgPicture.asset(
                          SvgAppIcons.editIcon,
                          colorFilter: ColorFilter.mode(
                              isPositive
                                  ? AppColors.accentGreen
                                  : AppColors.accentRed,
                              BlendMode.srcIn),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: HomeHeaderDelegate(
              height: 210,
              child: RepaintBoundary(
                child: TourTarget(
                  stopKey: _tourHeaderKey,
                  title: l10n.tourDeletePersonTitle,
                  description: l10n.tourDeletePersonDesc,
                  // The one destructive, easy-to-trigger-by-accident gesture
                  // in the whole tour, so its tooltip reads as "careful"
                  // (red) instead of blending in with the rest.
                  warning: true,
                  child: GestureDetector(
                    onLongPress: () {
                      AppHaptics.lightImpact();
                      _showDeleteConfirmation(context, person);
                    },
                    child: PersonDetailHeader(
                      summaryKey: _tourSummaryKey,
                      requestKey: _tourRequestKey,
                      sortKey: _tourSortKey,
                      person: person,
                      total: total,
                      txsCount: txsCount,
                      fadeAnimation: _fadeAnimation,
                      slideAnimation: _slideAnimation,
                      currentSortOption: _sortOption,
                      onShowSortOptions: () {
                        AppHaptics.selectionClick();
                        _showSortOptions(context);
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (groupedTxs.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                illustration:
                    ReceiptEmptyIllustration(color: theme.colorScheme.primary),
                title: l10n.noTransactionsYet,
                description: l10n.addFirstTransaction,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: _buildGroupedTransactionList(groupedTxs, theme),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildGroupedTransactionList(
      Map<String, List<PersonTransaction>> groupedTxs, ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    final flatList = [];
    groupedTxs.forEach((date, items) {
      flatList.add(date);
      flatList.addAll(items);
    });

    // Only the very first transaction row gets the tour's pointer hint —
    // tracked here rather than by list index since flatList interleaves
    // date-header strings with the actual PersonTransaction rows.
    var firstTxShowcased = false;

    return SliverToBoxAdapter(
      child: RepaintBoundary(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: flatList.map((item) {
            if (item is String) {
              return Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                child: Text(
                  item,
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              );
            }

            final tx = item as PersonTransaction;
            final tile = PersonTransactionItem(
              tx: tx,
              animation: _fadeAnimation,
              onLongPress: () {
                AppHaptics.lightImpact();
                _confirmDeleteTransaction(context, tx);
              },
            );

            if (firstTxShowcased) return tile;
            firstTxShowcased = true;
            return TourTarget(
              stopKey: _tourFirstTxKey,
              title: l10n.tourDeleteTxTitle,
              description: l10n.tourDeleteTxDesc,
              radius: BorderRadius.circular(AppDimensions.borderRadiusXLarge),
              child: tile,
            );
          }).toList(),
        ),
      ),
    );
  }

  void _settleBalance(
      BuildContext context, double currentTotal, Person currentPerson) {
    if (currentTotal == 0) return;
    final l10n = AppLocalizations.of(context)!;
    final currencySymbol = context.read<ThemeViewModel>().currencySymbol;

    showDialog(
      context: context,
      builder: (ctx) => ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        isRouteBarrier: true,
        child: AlertDialog(
          title: Text(l10n.settleBalance,
              style: GoogleFonts.dmSans(fontWeight: FontWeight.bold)),
          content: Text(
            l10n.settleBalanceDesc(
                '$currencySymbol${currentTotal.abs().toStringAsFixed(2)}'),
            style: GoogleFonts.dmSans(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel, style: GoogleFonts.dmSans()),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  barrierColor: Colors.black.withValues(alpha: 0.3),
                  builder: (context) => ConditionalBackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    isRouteBarrier: true,
                    child: AddTransactionDialog(
                      isIncome: currentTotal < 0,
                      initialAmount: currentTotal.abs(),
                      initialNote: '${currentPerson.name} - Settled balance',
                      lockedPersonName: currentPerson.name,
                    ),
                  ),
                );
                AppHaptics.mediumImpact();
              },
              child: Text(l10n.settle, style: GoogleFonts.dmSans()),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Person currentPerson) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (_) => ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        isRouteBarrier: true,
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            l10n.deletePerson,
            style: GoogleFonts.dmSans(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          content: Text(
            l10n.deletePersonDesc(currentPerson.name),
            style: GoogleFonts.dmSans(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.cancel,
                style: GoogleFonts.dmSans(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final pvm = context.read<PersonViewModel>();
                final vm = context.read<TransactionViewModel>();
                final orphaned = await pvm.deletePerson(currentPerson);
                // Also drop any main-ledger twins those transactions had —
                // otherwise they'd survive as entries with no way back to
                // the person they belonged to.
                for (final tx in orphaned) {
                  if (tx.linkedTransactionKey == null) continue;
                  final linked = vm.findByKey(tx.linkedTransactionKey);
                  if (linked != null) await vm.deleteTransaction(linked);
                }
                AppHaptics.lightImpact();
                if (!context.mounted) return;
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                l10n.delete,
                style: GoogleFonts.dmSans(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A long-press is easy to trigger by accident, so it still confirms
  /// before deleting — Undo alone (see _deleteTransactionWithUndo) wasn't
  /// enough of a guard for a gesture with no visual feedback beforehand.
  void _confirmDeleteTransaction(BuildContext context, PersonTransaction tx) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) => ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        isRouteBarrier: true,
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            l10n.deleteTransaction,
            style: GoogleFonts.dmSans(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          content: Text(
            l10n.deleteTransactionDesc,
            style: GoogleFonts.dmSans(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                l10n.cancel,
                style: GoogleFonts.dmSans(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _deleteTransactionWithUndo(context, tx);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                l10n.delete,
                style: GoogleFonts.dmSans(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Instant delete + undo snackbar, matching the Home tab's transaction
  /// tile — Undo is the escape hatch for this one; the confirm step lives
  /// in _confirmDeleteTransaction, the long-press entry point above it.
  void _deleteTransactionWithUndo(BuildContext context, PersonTransaction tx) {
    // `tx` may be stale if the row hasn't refreshed since an earlier edit —
    // see isStaleKey. Deleting with a null key would otherwise silently do
    // nothing.
    if (isStaleKey(tx.key)) {
      warnStaleReference(context, '_deleteTransactionWithUndo');
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final pvm = context.read<PersonViewModel>();
    final vm = context.read<TransactionViewModel>();

    if (tx.linkedTransactionKey != null) {
      final linked = vm.findByKey(tx.linkedTransactionKey);
      if (linked != null) vm.deleteTransaction(linked);
    }
    pvm.deleteTransaction(tx);
    AppHaptics.mediumImpact();

    showUndoSnackBar(
      context,
      message: l10n.transactionDeleted,
      undoLabel: l10n.undo,
      onUndo: () => pvm.restorePersonTransaction(tx),
    );
  }

  void _showEditPersonDialog(BuildContext context, Person person) {
    final controller = TextEditingController(text: person.name);
    final upiController = TextEditingController(text: person.upiId);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    String? selectedPhotoPath = person.photoPath;

    showDialog(
      context: context,
      builder: (_) => ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        isRouteBarrier: true,
        child: StatefulBuilder(
          builder: (context, setStateDialog) => AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(
              l10n.editPerson,
              style: GoogleFonts.dmSans(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            // Scrollable: without this, the keyboard shrinking the
            // available height overflowed the Column instead of scrolling.
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Photo Selection
                  GestureDetector(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      final XFile? image = await picker.pickImage(
                        source: ImageSource.gallery,
                      );

                      if (image != null) {
                        final saved =
                            await AttachmentStore.persist(image.path);
                        setStateDialog(() {
                          selectedPhotoPath = saved;
                        });
                      }
                    },
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: selectedPhotoPath != null
                            ? theme.colorScheme.primary.withValues(alpha: 0.1)
                            : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: selectedPhotoPath != null
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outline
                                  .withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: selectedPhotoPath != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(48),
                              child:
                                  (selectedPhotoPath!.startsWith('assets/') ||
                                          selectedPhotoPath!.startsWith('http'))
                                      ? Image.asset(selectedPhotoPath!,
                                          width: 96,
                                          height: 96,
                                          fit: BoxFit.cover)
                                      : Image.file(
                                          File(selectedPhotoPath!),
                                          width: 96,
                                          height: 96,
                                          fit: BoxFit.cover,
                                        ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_a_photo,
                                  size: 30,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.addPhoto,
                                  style: GoogleFonts.dmSans(
                                    fontSize: 12,
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.updateDetailsHint,
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      labelText: l10n.personName,
                      labelStyle: GoogleFonts.dmSans(fontSize: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                      prefixIcon: Icon(Icons.person_outline,
                          color: theme.colorScheme.primary),
                    ),
                    style: GoogleFonts.dmSans(fontSize: 16),
                    autofocus: true,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: upiController,
                    decoration: InputDecoration(
                      labelText: l10n.upiId,
                      labelStyle: GoogleFonts.dmSans(fontSize: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                      prefixIcon: Icon(Icons.payment_rounded,
                          color: theme.colorScheme.primary),
                      hintText: 'user@upi',
                      hintStyle: GoogleFonts.dmSans(
                        fontSize: 14,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.3),
                      ),
                    ),
                    style: GoogleFonts.dmSans(fontSize: 16),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.cancel,
                  style: GoogleFonts.dmSans(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  final name = controller.text.trim();
                  if (name.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(l10n.emptyNameError),
                      behavior: SnackBarBehavior.floating,
                    ));
                    return;
                  }
                  final pvm = context.read<PersonViewModel>();
                  final duplicate = pvm.people.any((p) =>
                      p.name.toLowerCase() == name.toLowerCase() &&
                      p.key != person.key);
                  if (duplicate) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(l10n.personNameExists),
                      behavior: SnackBarBehavior.floating,
                    ));
                    return;
                  }
                  AppHaptics.lightImpact();
                  final updatedPerson = Person(
                    name: name,
                    photoPath: selectedPhotoPath,
                    upiId: upiController.text.trim(),
                  );
                  pvm.updatePerson(person, updatedPerson);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  l10n.update,
                  style: GoogleFonts.dmSans(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSortOptions(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.3),
      builder: (context) => ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        isRouteBarrier: true,
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppDimensions.borderRadiusLarge)),
          ),
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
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
                l10n.sortTransactionsBy,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeLarge,
                  fontWeight: AppTypography.fontWeightBold,
                ),
              ),
              const SizedBox(height: 16),
              _buildSortOption(context, l10n.sortByDateRecent,
                  PersonTransactionSortOption.dateNewest),
              _buildSortOption(context, l10n.sortByDateOldest,
                  PersonTransactionSortOption.dateOldest),
              _buildSortOption(context, l10n.sortByAmountHighest,
                  PersonTransactionSortOption.amountHighest),
              _buildSortOption(context, l10n.sortByAmountLowest,
                  PersonTransactionSortOption.amountLowest),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSortOption(
      BuildContext context, String title, PersonTransactionSortOption option) {
    final theme = Theme.of(context);
    final isSelected = _sortOption == option;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: GoogleFonts.dmSans(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary)
          : null,
      onTap: () {
        setState(() {
          _sortOption = option;
        });
        Navigator.pop(context);
      },
    );
  }
}
