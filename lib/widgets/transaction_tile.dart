import 'dart:io';
import 'package:aspends_tracker/core/const/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../core/models/transaction.dart';
import '../core/view_models/transaction_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/utils/transaction_utils.dart';
import 'add_transaction_dialog.dart';
import 'image_preview_widgets.dart';
import '../core/utils/responsive_utils.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_constants.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/blur_utils.dart';
import '../l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/core/utils/app_haptics.dart';
import '../core/utils/undo_snackbar.dart';

class TransactionTile extends StatefulWidget {
  final Transaction transaction;
  final int index;
  final bool isSelectionMode;
  final bool isSelected;
  final VoidCallback? onSelectionToggled;
  final VoidCallback? onLongPress;

  const TransactionTile({
    super.key,
    required this.transaction,
    required this.index,
    this.isSelectionMode = false,
    this.isSelected = false,
    this.onSelectionToggled,
    this.onLongPress,
  });

  @override
  State<TransactionTile> createState() => _TransactionTileState();
}

class _TransactionTileState extends State<TransactionTile> {
  static final _numberFormat = NumberFormat.currency(
    symbol: '',
    decimalDigits: 2,
  );
  static final _timeFormat = DateFormat('hh:mm a');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    // .select isn't safe here — this widget is built by a SliverList.builder
    // itemBuilder, and Provider can't track selector state across recycled
    // Sliver elements (throws "Tried to use context.select inside a
    // SliverList/SliverGridView" instead of just working).
    final themeVm = context.watch<ThemeViewModel>();
    final isDark = themeVm.isDarkMode;
    // The symbol of the wallet the transaction was made in.
    final currencySymbol =
        themeVm.converter.symbolFor(widget.transaction.account);
    final color =
        TransactionUtils.getCategoryColor(widget.transaction.category);
    final iconSvg =
        TransactionUtils.getCategorySvg(widget.transaction.category);
    final formatted = _numberFormat.format(widget.transaction.amount);

    final parts = formatted.split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    return RepaintBoundary(
      child: Container(
        margin:
            const EdgeInsets.symmetric(vertical: AppDimensions.paddingXSmall),
        child: GestureDetector(
          onLongPress: widget.onLongPress,
          child: ZoomTapAnimation(
            onTap: widget.isSelectionMode
                ? widget.onSelectionToggled
                : () => _showDetailsSheet(context, isDark),
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: ResponsiveUtils.getResponsiveEdgeInsets(context,
                    horizontal: AppDimensions.paddingStandard,
                    vertical: AppDimensions.paddingSmall +
                        AppDimensions.paddingXSmall),
                decoration: BoxDecoration(
                  color: widget.isSelected
                      ? theme.colorScheme.primary.withValues(alpha: 0.1)
                      : isDark
                          ? Colors.white.withValues(alpha: 0.02)
                          : Colors.black.withValues(alpha: 0.01),
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                  border: Border.all(
                    color: widget.isSelected
                        ? theme.colorScheme.primary.withValues(alpha: 0.3)
                        : widget.transaction.source != null
                            ? Colors.blue.withValues(alpha: 0.1)
                            : isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.black.withValues(alpha: 0.05),
                    width: widget.transaction.source != null ? 1.2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    if (widget.isSelectionMode) ...[
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: widget.isSelected
                                ? theme.colorScheme.primary
                                : Colors.transparent,
                            border: Border.all(
                              color: widget.isSelected
                                  ? theme.colorScheme.primary
                                  : theme.dividerColor.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: widget.isSelected
                              ? const Icon(Icons.check,
                                  color: Colors.white, size: 16)
                              : null,
                        ),
                      ),
                    ],
                    Container(
                      height: ResponsiveUtils.getResponsiveIconSize(context,
                          mobile: AppDimensions.categoryIconSizeMobile,
                          tablet: AppDimensions.categoryIconSizeTablet,
                          desktop: AppDimensions.categoryIconSizeDesktop),
                      width: ResponsiveUtils.getResponsiveIconSize(context,
                          mobile: AppDimensions.categoryIconSizeMobile,
                          tablet: AppDimensions.categoryIconSizeTablet,
                          desktop: AppDimensions.categoryIconSizeDesktop),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusRegular),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SvgPicture.asset(iconSvg,
                            colorFilter:
                                ColorFilter.mode(color, BlendMode.srcIn),
                            width: ResponsiveUtils.getResponsiveIconSize(
                                context,
                                mobile: AppDimensions.categoryIconInsideMobile,
                                tablet: AppDimensions.categoryIconInsideTablet,
                                desktop:
                                    AppDimensions.categoryIconInsideDesktop)),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingStandard),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.transaction.note.isNotEmpty
                                ? widget.transaction.note
                                : widget.transaction.category,
                            style: GoogleFonts.dmSans(
                              fontSize: AppTypography
                                  .fontSizeMedium, // Stronger title presence
                              fontWeight: AppTypography
                                  .fontWeightBold, // Maximize contrast
                              color: theme.colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          // const SizedBox(height: 2),
                          Row(
                            children: [
                              // Flexible: a long category name is cut
                              // short instead of overflowing the row.
                              Flexible(
                                child: Text(
                                  widget.transaction.category.isNotEmpty
                                      ? widget.transaction.category
                                      : l10n.uncategorized,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.dmSans(
                                    fontSize: AppTypography.fontSizeSmall,
                                    fontWeight: AppTypography.fontWeightMedium,
                                    color: theme.colorScheme.onSurface
                                        .withValues(
                                            alpha:
                                                0.5), // Elegant subtle subtitle
                                  ),
                                ),
                              ),
                              if (widget.transaction.bankName != null &&
                                  widget.transaction.bankName!.isNotEmpty) ...[
                                Text(
                                  ' • ',
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.3),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    widget.transaction.bankName!,
                                    style: GoogleFonts.dmSans(
                                      fontSize: AppTypography.fontSizeXSmall,
                                      fontWeight:
                                          AppTypography.fontWeightMedium,
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.4),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingSmall),
                    // Amount — capped + auto-shrunk so a very long number
                    // scales its font down instead of overflowing the row.
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.34,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  // Integer part (e.g. 55)
                                  TextSpan(
                                    text:
                                        '${widget.transaction.isIncome ? '+' : '-'}$currencySymbol$integerPart',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: AppTypography.fontWeightBlack,
                                      fontSize:
                                          ResponsiveUtils.getResponsiveFontSize(
                                              context,
                                              mobile:
                                                  AppTypography.fontSizeLarge,
                                              tablet:
                                                  AppTypography.fontSizeXLarge,
                                              desktop: AppTypography
                                                  .fontSizeXXLarge),
                                      color: widget.transaction.isIncome
                                          ? AppColors.accentGreen
                                          : AppColors.accentRed,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  // Decimal part (e.g. .00)
                                  TextSpan(
                                    text: '.$decimalPart',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: AppTypography.fontWeightBold,
                                      fontSize:
                                          ResponsiveUtils.getResponsiveFontSize(
                                              context,
                                              mobile:
                                                  AppTypography.fontSizeSmall,
                                              tablet:
                                                  AppTypography.fontSizeMedium,
                                              desktop:
                                                  AppTypography.fontSizeLarge),
                                      color: widget.transaction.isIncome
                                          ? AppColors.accentGreen
                                              .withValues(alpha: 0.8)
                                          : AppColors.accentRed
                                              .withValues(alpha: 0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _timeFormat.format(widget.transaction.date),
                            style: GoogleFonts.dmSans(
                              color: theme.textTheme.bodySmall?.color
                                  ?.withValues(alpha: 0.4),
                              fontSize: ResponsiveUtils.getResponsiveFontSize(
                                  context,
                                  mobile: AppTypography.fontSizeXSmall - 3,
                                  tablet: AppTypography.fontSizeXSmall - 2,
                                  desktop: AppTypography.fontSizeXSmall - 1),
                              fontWeight: AppTypography.fontWeightBold,
                            ),
                          ),
                        ],
                      ),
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

  void _showDetailsSheet(BuildContext context, bool isDark) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final currencySymbol = context
        .read<ThemeViewModel>()
        .converter
        .symbolFor(widget.transaction.account);
    final color =
        TransactionUtils.getCategoryColor(widget.transaction.category);
    final iconSvg =
        TransactionUtils.getCategorySvg(widget.transaction.category);

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, scrollController) => Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppDimensions.borderRadiusLarge)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.spacingMedium),
              Container(
                width: AppDimensions.avatarSizeStandard,
                height: AppDimensions.spacingXSmall,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius:
                      BorderRadius.circular(AppDimensions.spacingTiny),
                ),
              ),
              const SizedBox(height: AppDimensions.paddingLarge),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingStandard),
                  children: [
                    // Handle height correction
                    const SizedBox(height: AppDimensions.paddingStandard),

                    // Header Amount Card (Dark Modern Design)
                    Container(
                      padding: const EdgeInsets.all(AppDimensions
                          .paddingXXLarge), // More spacious padding
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: isDark ? 0.1 : 0.05),
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusLarge + 8),
                        border: Border.all(
                          color: color.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(
                                AppDimensions.paddingStandard),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(iconSvg,
                                colorFilter:
                                    ColorFilter.mode(color, BlendMode.srcIn),
                                width: AppDimensions.iconSizeHuge,
                                height: AppDimensions.iconSizeHuge),
                          ),
                          const Spacer(),
                          // Flexible + FittedBox so a long amount scales
                          // down to fit next to the icon instead of
                          // overflowing this hero row.
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                "${widget.transaction.isIncome ? '+' : '-'}${NumberFormat.currency(symbol: currencySymbol).format(widget.transaction.amount).trim()}",
                                style: GoogleFonts.dmSans(
                                  fontSize: AppTypography
                                      .fontSizeGigantic, // Maximized hero size
                                  fontWeight: AppTypography
                                      .fontWeightBlack, // Max weight for premium feel
                                  color: widget.transaction.isIncome
                                      ? AppColors.accentGreen
                                      : AppColors.accentRed,
                                  letterSpacing:
                                      -1.5, // tighter tracking for huge numbers
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimensions.paddingXLarge),

                    // Transaction Info Grid (2x2)
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoColumn(
                            l10n.account,
                            widget.transaction.account,
                            SvgAppIcons.walletIcon,
                            isDark,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoColumn(
                            l10n.date,
                            DateFormat('dd MMM, yyyy')
                                .format(widget.transaction.date),
                            Icons.calendar_today_outlined,
                            isDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoColumn(
                            l10n.timeLabel,
                            DateFormat('hh:mm a')
                                .format(widget.transaction.date),
                            Icons.access_time_outlined,
                            isDark,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoColumn(
                            l10n.statusColumnLabel,
                            l10n.completedLabel,
                            Icons.check_circle_outline_rounded,
                            isDark,
                            valueColor: AppColors.accentGreen,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppDimensions.paddingStandard),
                    const Divider(
                        height: AppDimensions.paddingXXLarge,
                        color: Colors.transparent),

                    // Notes Section
                    if (widget.transaction.note.isNotEmpty) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(
                                AppDimensions.paddingSmall + 2),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              SvgAppIcons.noteIcon,
                              colorFilter: ColorFilter.mode(
                                  theme.colorScheme.primary, BlendMode.srcIn),
                              width: 20,
                              height: 20,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.paddingStandard),
                          Text(
                            l10n.notes,
                            style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeMedium,
                              fontWeight: AppTypography.fontWeightBold,
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.paddingStandard),
                          Container(
                            height: 60,
                            width: 1,
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                          const SizedBox(width: AppDimensions.paddingStandard),
                          Expanded(
                            child: Text(
                              widget.transaction.note,
                              style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeSmall + 1,
                                color: theme.textTheme.bodyMedium?.color
                                    ?.withValues(alpha: 0.7),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.paddingLarge),
                    ],

                    if (widget.transaction.bankName != null)
                      _buildModernDetailRow(
                          l10n.serviceLabel, widget.transaction.bankName!),

                    if (widget.transaction.reference != null)
                      _buildModernDetailRow(
                          l10n.refIdLabel, widget.transaction.reference!),

                    if (widget.transaction.balanceAfter != null)
                      _buildModernDetailRow(
                        l10n.totalBalance,
                        NumberFormat.currency(symbol: currencySymbol)
                            .format(widget.transaction.balanceAfter),
                      ),

                    if (widget.transaction.source != null)
                      _buildModernDetailRow(l10n.detectedViaLabel,
                          _localizedSource(l10n, widget.transaction.source!),
                          isAuto: true),

                    if (widget.transaction.imagePaths != null &&
                        widget.transaction.imagePaths!.isNotEmpty) ...[
                      const SizedBox(height: AppDimensions.paddingLarge),
                      Text(
                        l10n.attachmentsLabel,
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacingMedium),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: widget.transaction.imagePaths!.length,
                          itemBuilder: (context, index) {
                            final path = widget.transaction.imagePaths![index];
                            return GestureDetector(
                              // Opens the full attachment set, starting on
                              // the tapped photo, so multiple receipts can be
                              // swiped through instead of closing and
                              // reopening each one individually.
                              onTap: () => showDialog(
                                context: context,
                                builder: (context) => FullScreenImageGallery(
                                  imagePaths: widget.transaction.imagePaths!,
                                  initialIndex: index,
                                ),
                              ),
                              child: Hero(
                                tag: path,
                                child: Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  width: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        AppDimensions.borderRadiusMedium),
                                    image: DecorationImage(
                                      image: FileImage(File(path)),
                                      fit: BoxFit.cover,
                                    ),
                                    border: Border.all(
                                      color: theme.dividerColor
                                          .withValues(alpha: 0.1),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],

                    if (widget.transaction.originalText != null) ...[
                      const SizedBox(height: AppDimensions.paddingLarge),
                      Text(
                        l10n.originalLogLabel,
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(
                              AppDimensions.borderRadiusMedium),
                          border: Border.all(
                              color: theme.dividerColor.withValues(alpha: 0.1)),
                        ),
                        child: Text(
                          widget.transaction.originalText!,
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            height: 1.5,
                            color: theme.textTheme.bodyMedium?.color
                                ?.withValues(alpha: 0.7),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: AppDimensions.paddingXLarge),
                  ],
                ),
              ),

              // Bottom Buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Row(
                  children: [
                    Tooltip(
                      message: l10n.delete,
                      child: ZoomTapAnimation(
                        onTap: () {
                          Navigator.pop(context);
                          _deleteWithUndo(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.all(
                                AppDimensions.paddingStandard),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.accentRed.withValues(alpha: 0.1),
                              border: Border.all(
                                color:
                                    AppColors.accentRed.withValues(alpha: 0.2),
                              ),
                            ),
                            child: SvgPicture.asset(
                              SvgAppIcons.deleteIcon,
                              colorFilter: const ColorFilter.mode(
                                  AppColors.accentRed, BlendMode.srcIn),
                            )),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingStandard),
                    Expanded(
                      child: Tooltip(
                        message: l10n.editTransaction,
                        child: ZoomTapAnimation(
                          onTap: () {
                            Navigator.pop(context);
                            BlurUtils.showBlurredBottomSheet(
                              context: context,
                              child: AddTransactionDialog(
                                isIncome: widget.transaction.isIncome,
                                existingTransaction: widget.transaction,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  AppDimensions.borderRadiusFull),
                              border: Border.all(
                                color: theme.colorScheme.primary
                                    .withValues(alpha: 0.5),
                              ),
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  SvgAppIcons.editIcon,
                                  colorFilter: ColorFilter.mode(
                                      theme.colorScheme.primary,
                                      BlendMode.srcIn),
                                  width: 24,
                                  height: 24,
                                ),
                                const SizedBox(
                                    width: AppDimensions.paddingSmall),
                                Text(
                                  l10n.editTransaction,
                                  style: GoogleFonts.dmSans(
                                    fontWeight: AppTypography.fontWeightBold,
                                    color: theme.colorScheme.primary,
                                    fontSize: AppTypography.fontSizeMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, dynamic icon, bool isDark,
      {Color? valueColor}) {
    final theme = Theme.of(context);

    Widget iconWidget;
    if (icon is String) {
      iconWidget = SvgPicture.asset(
        icon,
        colorFilter:
            ColorFilter.mode(theme.colorScheme.primary, BlendMode.srcIn),
        width: 20,
        height: 20,
      );
    } else if (icon is IconData) {
      iconWidget = Icon(icon, color: theme.colorScheme.primary, size: 20);
    } else {
      iconWidget = const SizedBox.shrink();
    }

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingSmall + 2),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: iconWidget,
        ),
        const SizedBox(width: AppDimensions.paddingSmall + 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeXSmall,
                  color: isDark ? Colors.white38 : Colors.black38,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeSmall + 1,
                  fontWeight: AppTypography.fontWeightBold,
                  color: valueColor ?? theme.textTheme.bodyLarge?.color,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Maps the internal `Transaction.source` tag (set in English by
  /// [TransactionDetectionService] / [AddTransactionDialog]) to its
  /// localized display text; falls back to the raw value for anything else.
  String _localizedSource(AppLocalizations l10n, String source) {
    switch (source) {
      case 'Notification':
        return l10n.sourceNotification;
      case 'SMS':
      case AppConstants.smsImportSource:
        return l10n.sourceSms;
      case 'Recheck History':
        return l10n.sourceRecheckHistory;
      case 'Manual Add (History)':
        return l10n.sourceManualAddHistory;
      default:
        return source;
    }
  }

  Widget _buildModernDetailRow(String label, String value,
      {bool isAuto = false}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isAuto) ...[
                  const Icon(Icons.auto_awesome, size: 14, color: Colors.blue),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    value,
                    style: GoogleFonts.dmSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Deletes immediately (no blocking "are you sure?" modal — a mis-tap here
  // used to be an unrecoverable dead end) and offers a few seconds to Undo
  // via the snackbar instead, which restores the exact same transaction.
  void _deleteWithUndo(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.read<TransactionViewModel>();
    final tx = widget.transaction;

    vm.deleteTransaction(tx);
    AppHaptics.mediumImpact();

    showUndoSnackBar(
      context,
      message: l10n.transactionDeleted,
      undoLabel: l10n.undo,
      onUndo: () => vm.restoreTransaction(tx),
    );
  }
}
