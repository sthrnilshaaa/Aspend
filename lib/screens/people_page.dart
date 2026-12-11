import 'package:aspends_tracker/core/services/attachment_store.dart';
import '../shared/widgets/bottom_inset.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:ui';
import 'dart:io';
import '../core/const/app_assets.dart';
import '../core/models/person.dart';
import '../core/view_models/person_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/services/tour_service.dart';
import '../core/utils/tab_tour_mixin.dart';
import '../person/person_details_page.dart';
import '../core/utils/responsive_utils.dart';
import '../../widgets/header_delegate.dart';
import '../../widgets/modern_card.dart';
import '../../widgets/glass_app_bar.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/empty_state_illustrations.dart';
import '../../widgets/tour_target.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/blur_utils.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';

class PeopleTab extends StatefulWidget {
  const PeopleTab({super.key});

  @override
  State<PeopleTab> createState() => _PeopleTabState();
}

class _PeopleTabState extends State<PeopleTab> with TabTourMixin {
  late ScrollController _scrollController;
  bool _showFab = true;
  String? _searchQuery;
  late TextEditingController _searchController;

  // Pointer-hint tour — see the matching fields/comment in _HomePageState.
  final GlobalKey _tourSearchKey = GlobalKey();
  final GlobalKey _tourAddPersonKey = GlobalKey();
  final GlobalKey _tourFirstCardKey = GlobalKey();

  @override
  Tour get tour => Tour.people;

  @override
  int get tabIndex => 1;

  // The first card only exists once someone has been added; TourService drops
  // a stop whose target isn't built.
  @override
  List<TourStop> buildTourStops() => [
        TourStop(_tourSearchKey),
        TourStop(_tourAddPersonKey),
        TourStop(_tourFirstCardKey),
      ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();

    _scrollController.addListener(() {
      if (!_scrollController.hasClients || !mounted) return;

      final position = _scrollController.position;
      final atTop = position.pixels <= 0;
      final people = context.read<PersonViewModel>().people;
      final isEmpty = people.isEmpty;

      final scrollingUp =
          position.userScrollDirection == ScrollDirection.forward;
      final scrollingDown =
          position.userScrollDirection == ScrollDirection.reverse;

      bool nextShowFab = _showFab;

      if (isEmpty || atTop || scrollingUp) {
        nextShowFab = true;
      } else if (scrollingDown) {
        nextShowFab = false;
      }

      if (nextShowFab != _showFab) {
        setState(() => _showFab = nextShowFab);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showPersonDialog(BuildContext context, {Person? existingPerson}) {
    final controller = TextEditingController(text: existingPerson?.name);
    final upiController = TextEditingController(text: existingPerson?.upiId);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    String? selectedPhotoPath = existingPerson?.photoPath;
    // UPI is India's payment network — the field (and everything else that
    // reads it) only makes sense while the app's own currency is INR.
    final isInrCurrency = context.read<ThemeViewModel>().currencyCode == 'INR';

    BlurUtils.showBlurredDialog(
      context: context,
      child: StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusMinLarge)),
          title: Text(
            existingPerson == null ? l10n.addNewPerson : l10n.editPerson,
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeLarge,
              fontWeight: AppTypography.fontWeightBold,
              color: theme.colorScheme.primary,
            ),
          ),
          // Scrollable: without this, the keyboard shrinking the available
          // height overflowed the Column instead of scrolling past it.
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
                      final saved = await AttachmentStore.persist(image.path);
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
                      borderRadius: BorderRadius.circular(
                          AppDimensions.borderRadiusMinLarge),
                      border: Border.all(
                        color: selectedPhotoPath != null
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: selectedPhotoPath != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(
                                  AppDimensions.borderRadiusFull),
                              child: selectedPhotoPath!.startsWith('assets/')
                                  ? Image.asset(selectedPhotoPath!,
                                      width: 96, height: 96, fit: BoxFit.cover)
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
                                  size: AppDimensions.iconSizeXLarge + 2,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.addPhoto,
                                  style: GoogleFonts.dmSans(
                                    fontSize: AppTypography.fontSizeXSmall,
                                    color: theme.colorScheme.primary,
                                    fontWeight:
                                        AppTypography.fontWeightSemiBold,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  existingPerson == null
                      ? l10n.enterNameHint
                      : l10n.updateDetailsHint,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeSmall,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: l10n.personName,
                    labelStyle: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeSmall),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                          AppDimensions.borderRadiusSmall),
                    ),
                    filled: true,
                    fillColor: theme.colorScheme.surface,
                    prefixIcon: Icon(Icons.person_outline,
                        color: theme.colorScheme.primary),
                  ),
                  style: GoogleFonts.dmSans(fontSize: 16),
                  autofocus: true,
                ),
                if (isInrCurrency) ...[
                  const SizedBox(height: 16),
                  TextField(
                    controller: upiController,
                    decoration: InputDecoration(
                      labelText: l10n.upiId,
                      labelStyle: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusSmall),
                      ),
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                      prefixIcon: Icon(Icons.payment_rounded,
                          color: theme.colorScheme.primary),
                      hintText: 'user@upi',
                      hintStyle: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeSmall,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.3),
                      ),
                    ),
                    style: GoogleFonts.dmSans(fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.personUpiIdHelp,
                    style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeXSmall,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      height: 1.35,
                    ),
                  ),
                ],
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
                    p.key != existingPerson?.key);
                if (duplicate) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(l10n.personNameExists),
                    behavior: SnackBarBehavior.floating,
                  ));
                  return;
                }
                AppHaptics.lightImpact();
                if (existingPerson == null) {
                  final person = Person(
                    name: name,
                    photoPath: selectedPhotoPath,
                    upiId: upiController.text.trim(),
                  );
                  pvm.addPerson(person);
                } else {
                  final updatedPerson = Person(
                    name: name,
                    photoPath: selectedPhotoPath,
                    upiId: upiController.text.trim(),
                  );
                  pvm.updatePerson(existingPerson, updatedPerson);
                }
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppDimensions.borderRadiusSmall)),
              ),
              child: Text(
                existingPerson == null ? l10n.add : l10n.update,
                style: GoogleFonts.dmSans(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // NEW: Helper widget for the summary info at the top
  Widget _buildSummaryInfo(BuildContext context,
      {required String label,
      required double amount,
      required Color color,
      required dynamic icon}) {
    final theme = Theme.of(context);
    final currencySymbol =
        context.select<ThemeViewModel, String>((vm) => vm.currencySymbol);
    final formatted = NumberFormat.currency(
      symbol: '',
      decimalDigits: 2,
    ).format(amount);

    final parts = formatted.split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.paddingXSmall,
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: color.withValues(alpha: 0.1),
                width: 1.4,
                style: BorderStyle.solid,
              ),
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusLarge),
              color: color.withValues(alpha: 0.1),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXLarge,
                vertical: AppDimensions.paddingSmall,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: icon is String
                            ? SvgPicture.asset(
                                icon,
                                colorFilter:
                                    ColorFilter.mode(color, BlendMode.srcIn),
                                width: AppDimensions.iconSizeXSmall,
                                height: AppDimensions.iconSizeXSmall,
                              )
                            : Icon(icon,
                                color: color,
                                size: AppDimensions.iconSizeSmall),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        label,
                        style: GoogleFonts.dmSans(
                          fontSize: ResponsiveUtils.getResponsiveFontSize(
                              context,
                              mobile: 12,
                              tablet: 14,
                              desktop: 16),
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: currencySymbol,
                        style: GoogleFonts.dmSans(
                          fontSize: ResponsiveUtils.getResponsiveFontSize(
                              context,
                              mobile: 20,
                              tablet: 24,
                              desktop: 28),
                          fontWeight: FontWeight.w800,
                          color: color,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const TextSpan(text: '  '),
                      TextSpan(
                        children: [
                          // Integer part (55)
                          TextSpan(
                            text: integerPart,
                            style: GoogleFonts.dmSans(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(
                                  context,
                                  mobile: 20,
                                  tablet: 24,
                                  desktop: 28),
                              fontWeight: FontWeight.w800,
                              color: color,
                              letterSpacing: -0.5,
                            ),
                          ),

                          // Decimal point + decimals (35)
                          TextSpan(
                            text: '.$decimalPart',
                            style: GoogleFonts.dmSans(
                              fontSize: ResponsiveUtils.getResponsiveFontSize(
                                  context,
                                  mobile: 16,
                                  tablet: 20,
                                  desktop: 24),
                              fontWeight: FontWeight.w800,
                              color: color,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 35,
          right: 35,
          child: Container(
            height: 3,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.3),
              // rounded corners only on the top
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(AppDimensions.borderRadiusFull),
                bottomRight: Radius.circular(AppDimensions.borderRadiusFull),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final personViewModel = context.watch<PersonViewModel>();
    final allSortedPeople = personViewModel.sortedPeople;
    final people = allSortedPeople
        .where((p) =>
            _searchQuery == null ||
            p.name.toLowerCase().contains(_searchQuery!.toLowerCase()))
        .toList();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    maybeStartTour();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      // See the matching flag + comment on HomePage's Scaffold: keeps this
      // FAB from floating above the keyboard and keeps its resize behavior
      // consistent with RootNavigation's own (also-false) Scaffold, which is
      // what was leaving the list unable to scroll once the keyboard closed.
      resizeToAvoidBottomInset: false,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              GlassAppBar(
                title: l10n.people,
                centerTitle: true,
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: HomeHeaderDelegate(
                  // minHeight: 150,
                  // maxHeight: 150,
                  height: 180,
                  child: _buildPinnedHeader(context, personViewModel),
                ),
              ),
              if (people.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: allSortedPeople.isEmpty
                      ? EmptyStateView(
                          // No action button here on purpose — the
                          // "Add Person" FAB is already on screen, so a
                          // second add-person CTA would just duplicate it.
                          illustration: const PeopleEmptyIllustration(
                            color: AppColors.accentIndigo,
                            backColor: AppColors.accentIndigoDeep,
                          ),
                          title: l10n.noPeopleYet,
                          description: l10n.addPeopleEmptyDesc,
                          accentColor: AppColors.accentIndigo,
                        )
                      : EmptyStateView(
                          icon: Icons.search_off_rounded,
                          title: l10n.noPeopleMatchSearch,
                          accentColor: AppColors.accentIndigo,
                        ),
                )
              else
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  sliver: SliverList.builder(
                    itemCount: people.length,
                    itemBuilder: (context, index) {
                      final person = people[index];
                      final total =
                          personViewModel.getTotalForPerson(person.name);
                      final isPositive = total >= 0;
                      final personAvatarSize =
                          ResponsiveUtils.getResponsiveIconSize(context,
                              mobile: AppDimensions.categoryIconSizeMobile,
                              tablet: AppDimensions.categoryIconSizeTablet,
                              desktop: AppDimensions.categoryIconSizeDesktop);

                      final card = RepaintBoundary(
                        child: ZoomTapAnimation(
                          onTap: () {
                            AppHaptics.selectionClick();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PersonDetailPage(person: person),
                              ),
                            );
                          },
                          child: ModernCard(
                            // Same padding/radius as the home and
                            // person-details transaction tiles.
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            borderRadius: AppDimensions.borderRadiusMinLarge,
                            color: theme.colorScheme.surface,
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        // One size for both dimensions —
                                        // computed once so the avatar can
                                        // never drift off-square.
                                        width: personAvatarSize,
                                        height: personAvatarSize,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              AppDimensions.borderRadiusMedium),
                                          color: theme.colorScheme.primary
                                              .withValues(alpha: 0.1),
                                          border: Border.all(
                                            color: theme.colorScheme.primary
                                                .withValues(alpha: 0.1),
                                            width: 1,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(2.0),
                                          child: person.photoPath != null
                                              ? ClipRRect(
                                                  borderRadius: BorderRadius
                                                      .circular(AppDimensions
                                                          .borderRadiusMedium),
                                                  child: person.photoPath!
                                                          .startsWith('assets/')
                                                      ? Image.asset(
                                                          person.photoPath!,
                                                          fit: BoxFit.cover)
                                                      : Image.file(
                                                          File(person
                                                              .photoPath!),
                                                          fit: BoxFit.cover,
                                                        ),
                                                )
                                              : Icon(Icons.person_rounded,
                                                  color:
                                                      theme.colorScheme.primary,
                                                  size: 24),
                                        ),
                                      ),
                                      Positioned(
                                        right: 0,
                                        bottom: 0,
                                        child: Container(
                                          width: 14,
                                          height: 14,
                                          decoration: BoxDecoration(
                                            color: isPositive
                                                ? AppColors.accentGreen
                                                : AppColors.accentRed,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color:
                                                    theme.colorScheme.surface,
                                                width: 2),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          person.name,
                                          style: GoogleFonts.dmSans(
                                            fontWeight: FontWeight.w700,
                                            fontSize: ResponsiveUtils
                                                .getResponsiveFontSize(context,
                                                    mobile: AppTypography
                                                        .fontSizeMedium,
                                                    tablet: 17,
                                                    desktop: 19),
                                            color: theme.colorScheme.onSurface,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          isPositive
                                              ? l10n.youGet
                                              : l10n.youGive,
                                          style: GoogleFonts.dmSans(
                                            fontSize: 11,
                                            color: theme.colorScheme.onSurface
                                                .withValues(alpha: 0.7),
                                            fontWeight:
                                                AppTypography.fontWeightMedium,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // ConstrainedBox+FittedBox (not Flexible)
                                  // — Flexible let the name column's
                                  // Expanded claim half the flex space
                                  // whether the amount needed it or not,
                                  // leaving a gap between the amount and
                                  // the card's true right edge. Capping the
                                  // width and scaling down within it (same
                                  // pattern as the transaction tiles) keeps
                                  // the amount flush to the end instead.
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.sizeOf(context).width *
                                              0.3,
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        NumberFormat.currency(
                                          symbol:
                                              '${context.watch<ThemeViewModel>().currencySymbol} ',
                                          decimalDigits: 0,
                                        ).format(total.abs()),
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w900,
                                          fontSize: ResponsiveUtils
                                              .getResponsiveFontSize(context,
                                                  mobile: 16,
                                                  tablet: 18,
                                                  desktop: 20),
                                          color: isPositive
                                              ? AppColors.accentGreen
                                              : AppColors.accentRed,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                      final cardWithTour = index == 0
                          ? TourTarget(
                              stopKey: _tourFirstCardKey,
                              title: l10n.tourPersonCardTitle,
                              description: l10n.tourPersonCardDesc,
                              radius: BorderRadius.circular(
                                  AppDimensions.borderRadiusLarge),
                              child: card,
                            )
                          : card;
                      // Matches the ~8px gap used between cards on the
                      // home transaction list and the person transaction
                      // list — SliverList has no built-in item spacing.
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: cardWithTour,
                      );
                    },
                  ),
                ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: BottomInset.of(context) + 16,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: people.isEmpty
          ? _buildAddPersonFab(context, l10n)
          : AnimatedSlide(
              offset: _showFab ? Offset.zero : const Offset(0, 2),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: AnimatedOpacity(
                opacity: _showFab ? 1.0 : 0.5,
                duration: const Duration(milliseconds: 300),
                child: _buildAddPersonFab(context, l10n),
              ),
            ),
    );
  }

  Widget _buildPinnedHeader(
      BuildContext context, PersonViewModel personViewModel) {
    final double totalYouGet = personViewModel.overallTotalRent;
    final double totalYouGive = personViewModel.overallTotalGiven;

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return ClipRRect(
      child: ConditionalBackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withValues(alpha: 0.15),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSummaryInfo(
                      context,
                      label: l10n.youGet,
                      amount: totalYouGet,
                      color: AppColors.accentGreen,
                      icon: SvgAppIcons.incomeIcon,
                    ),
                    Container(
                      height: 48,
                      width: 1.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            theme.dividerColor.withValues(alpha: 0.0),
                            theme.dividerColor.withValues(alpha: 0.1),
                            theme.dividerColor.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    _buildSummaryInfo(
                      context,
                      label: l10n.youGive,
                      amount: totalYouGive,
                      color: AppColors.accentRed,
                      icon: SvgAppIcons.expenseIcon,
                    ),
                  ],
                ),
                //sizebox
                const SizedBox(
                  height: 12,
                ),
                TourTarget(
                  stopKey: _tourSearchKey,
                  title: l10n.tourPeopleSearchTitle,
                  description: l10n.tourPeopleSearchDesc,
                  radius:
                      BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                  child: _buildSearchSection(context, l10n),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final themeViewModel = context.watch<ThemeViewModel>();
    final isDark = themeViewModel.isDarkMode;

    return Padding(
      padding: const EdgeInsets.symmetric(
          // horizontal: AppDimensions.paddingStandard,
          vertical: AppDimensions.paddingSmall),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: isDark
                    ? theme.primaryColor.withValues(alpha: 0.05)
                    // : Colors.black.withValues(alpha: 0.05),
                    : Colors.white.withValues(alpha: 0.2),
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                border: Border.all(
                  color: theme.dividerColor.withValues(alpha: 0.2),
                  width: 1.4,
                ),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.balanceCardDarkModePositive
                            : AppColors.balanceCardLightModePositive,
                        // color: theme.colorScheme.primary.withValues(alpha: 0.05),
                        border: Border.all(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.15),
                            width: 1.4),
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusRegular),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                AppDimensions.borderRadiusMedium),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              SvgAppIcons.searchIcon,
                              colorFilter: const ColorFilter.mode(
                                  // theme.colorScheme.primary,
                                  AppColors.accentGreen,
                                  BlendMode.srcIn),
                              width: 16,
                              height: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  Container(
                    width: 1,
                    height: 24,
                    color: theme.dividerColor.withValues(alpha: 0.2),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val.trim().isEmpty ? null : val.trim();
                        });
                      },
                      decoration: InputDecoration(
                        hintText: l10n.searchPeople,
                        hintStyle: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeSmall,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.4),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                        suffixIcon: _searchQuery != null
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  setState(() {
                                    _searchQuery = null;
                                    _searchController.clear();
                                  });
                                },
                              )
                            : null,
                      ),
                      style: GoogleFonts.dmSans(
                          fontSize: AppTypography.fontSizeRegular,
                          color: theme.colorScheme.onSurface,
                          letterSpacing: -0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          ZoomTapAnimation(
            onTap: () {
              AppHaptics.mediumImpact();
              _showSortDialog(context, l10n);
            },
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                border: Border.all(
                  color: theme.dividerColor.withValues(alpha: 0.2),
                  width: 1.4,
                ),
              ),
              child: Center(
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.balanceCardDarkModePositive
                        : AppColors.balanceCardLightModePositive,
                    // color: theme.colorScheme.primary.withValues(alpha: 0.05),
                    border: Border.all(
                        color:
                            theme.colorScheme.primary.withValues(alpha: 0.15),
                        width: 1.4),
                    borderRadius: BorderRadius.circular(
                        AppDimensions.borderRadiusRegular),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusMedium),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          SvgAppIcons.filterIcon,
                          colorFilter: const ColorFilter.mode(
                              AppColors.accentGreen, BlendMode.srcIn),
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSortDialog(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final vm = context.read<PersonViewModel>();

    BlurUtils.showBlurredBottomSheet(
      context: context,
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
              l10n.sortBy,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeLarge,
                fontWeight: AppTypography.fontWeightBold,
              ),
            ),
            const SizedBox(height: 16),
            _buildSortOption(
                context, l10n.sortByNameAZ, PersonSortOption.nameAZ, vm),
            _buildSortOption(
                context, l10n.sortByNameZA, PersonSortOption.nameZA, vm),
            _buildSortOption(context, l10n.sortByBalanceHighest,
                PersonSortOption.balanceHighest, vm),
            _buildSortOption(context, l10n.sortByBalanceLowest,
                PersonSortOption.balanceLowest, vm),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(BuildContext context, String title,
      PersonSortOption option, PersonViewModel vm) {
    final theme = Theme.of(context);
    final isSelected = vm.currentSortOption == option;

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
        vm.setSortOption(option);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildAddPersonFab(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    // The 80px lift over the nav bar sits outside both the tour target and the
    // tap area, so neither the highlight nor a stray tap reaches into the gap.
    return Padding(
      padding: const EdgeInsets.only(bottom: 80),
      child: TourTarget(
        stopKey: _tourAddPersonKey,
        title: l10n.tourAddPersonTitle,
        description: l10n.tourAddPersonDesc,
        radius: BorderRadius.circular(28),
        child: ZoomTapAnimation(
          onTap: () {
            _showPersonDialog(context);
            AppHaptics.lightImpact();
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: ConditionalBackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: theme.colorScheme.outline.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: FloatingActionButton.extended(
                  onPressed: null,
                  // Tap is handled by ZoomTapAnimation
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  icon: const Icon(Icons.person_add_alt, size: 24),
                  label: Text(
                    l10n.addPerson,
                    style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeMedium,
                        fontWeight: AppTypography.fontWeightSemiBold,
                        color: theme.colorScheme.onSurface),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
