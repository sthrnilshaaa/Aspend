import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import '../core/const/app_assets.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/person_transaction.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/transaction_utils.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../../widgets/add_transaction_dialog.dart';

class PersonTransactionItem extends StatelessWidget {
  final PersonTransaction tx;
  final Animation<double> animation;
  final VoidCallback onLongPress;

  const PersonTransactionItem({
    super.key,
    required this.tx,
    required this.animation,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final currencySymbol =
        context.select<ThemeViewModel, String>((vm) => vm.currencySymbol);
    final isPositiveTx = tx.isIncome;
    // Same category-based icon/color as the home screen's TransactionTile,
    // instead of a generic income/expense glyph, so a person's ledger reads
    // consistently with the main transaction list.
    final category = tx.category ?? 'Other';
    final categoryColor = TransactionUtils.getCategoryColor(category);
    final categorySvg = TransactionUtils.getCategorySvg(category);

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: animation.drive(Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOut))),
        child: Container(
          // Matches the ~8px gap used between cards on the home transaction
          // list and the People tab's person cards.
          margin: const EdgeInsets.only(bottom: 8),
          child: GestureDetector(
            onLongPress: onLongPress,
            child: ZoomTapAnimation(
              // A tap opens a read-only details sheet first (matching the
              // Home tab's transaction tile) — its own Edit button is what
              // opens AddTransactionDialog, not the tap itself.
              onTap: () => _showDetailsSheet(context),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  // Same radius as the home and people-tab cards.
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                  border: Border.all(
                    color: theme.dividerColor.withValues(alpha: 0.05),
                    width: 1.4,
                  ),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.black.withValues(alpha: 0.03),
                  //     blurRadius: 10,
                  //     offset: const Offset(0, 4),
                  //   ),
                  // ],
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      // Padding(
                      //   padding: const EdgeInsets.only(left: 1),
                      //   child: Container(
                      //     width: 4,
                      //     height: 43,
                      //     decoration: BoxDecoration(
                      //       color: (isPositiveTx
                      //               ? AppColors.accentGreen
                      //               : AppColors.accentRed)
                      //           .withValues(alpha: 0.2),
                      //       borderRadius: const BorderRadius.horizontal(
                      //         left: Radius.circular(
                      //             AppDimensions.borderRadiusXLarge),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      Expanded(
                        child: Padding(
                          // Same padding as the home and people-tab cards.
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: categoryColor.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(
                                      AppDimensions.borderRadiusMedium),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: SvgPicture.asset(
                                    categorySvg,
                                    colorFilter: ColorFilter.mode(
                                        categoryColor, BlendMode.srcIn),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      tx.note.isEmpty
                                          ? l10n.noNoteProvided
                                          : tx.note,
                                      style: GoogleFonts.dmSans(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      DateFormat('MMM d, yyyy • hh:mm a')
                                          .format(tx.date),
                                      style: GoogleFonts.dmSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.4),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Capped + auto-shrunk so a very long amount
                              // scales its font down instead of overflowing
                              // the row or squeezing the note column to zero.
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.sizeOf(context).width * 0.3,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    NumberFormat.currency(
                                      symbol: currencySymbol,
                                      decimalDigits: 0,
                                    ).format(tx.amount.abs()),
                                    maxLines: 1,
                                    style: GoogleFonts.dmSans(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: isPositiveTx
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Read-only preview of one person transaction, opened by tapping the row.
  // Mirrors TransactionTile's _showDetailsSheet on the Home tab, trimmed to
  // the fields PersonTransaction actually has (no images/bank/reference).
  void _showDetailsSheet(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;
    final currencySymbol = context.read<ThemeViewModel>().currencySymbol;
    final category = tx.category ?? 'Other';
    final account = tx.account ?? 'Cash';
    final color = TransactionUtils.getCategoryColor(category);
    final iconSvg = TransactionUtils.getCategorySvg(category);

    BlurUtils.showBlurredBottomSheet(
      context: context,
      child: DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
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
                    const SizedBox(height: AppDimensions.paddingStandard),
                    Container(
                      padding:
                          const EdgeInsets.all(AppDimensions.paddingXXLarge),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: isDark ? 0.1 : 0.05),
                        borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusLarge + 8),
                        border: Border.all(color: color.withValues(alpha: 0.1)),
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
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                "${tx.isIncome ? '+' : '-'}${NumberFormat.currency(symbol: currencySymbol).format(tx.amount.abs()).trim()}",
                                style: GoogleFonts.dmSans(
                                  fontSize: AppTypography.fontSizeGigantic,
                                  fontWeight: AppTypography.fontWeightBlack,
                                  color: tx.isIncome
                                      ? AppColors.accentGreen
                                      : AppColors.accentRed,
                                  letterSpacing: -1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimensions.paddingXLarge),
                    Row(
                      children: [
                        Expanded(
                          child: _infoColumn(context, l10n.category, category,
                              iconSvg, isDark),
                        ),
                        Expanded(
                          child: _infoColumn(context, l10n.account, account,
                              SvgAppIcons.walletIcon, isDark),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    Row(
                      children: [
                        Expanded(
                          child: _infoColumn(
                              context,
                              l10n.date,
                              DateFormat('dd MMM, yyyy').format(tx.date),
                              Icons.calendar_today_outlined,
                              isDark),
                        ),
                        Expanded(
                          child: _infoColumn(
                              context,
                              l10n.timeLabel,
                              DateFormat('hh:mm a').format(tx.date),
                              Icons.access_time_outlined,
                              isDark),
                        ),
                      ],
                    ),
                    if (tx.note.isNotEmpty) ...[
                      const SizedBox(height: AppDimensions.paddingStandard),
                      const Divider(
                          height: AppDimensions.paddingXXLarge,
                          color: Colors.transparent),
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
                          Expanded(
                            child: Text(
                              tx.note,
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
                    ],
                    const SizedBox(height: AppDimensions.paddingXLarge),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Row(
                  children: [
                    Tooltip(
                      message: l10n.delete,
                      child: ZoomTapAnimation(
                        onTap: () {
                          Navigator.pop(context);
                          onLongPress();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(
                              AppDimensions.paddingStandard),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.accentRed.withValues(alpha: 0.1),
                            border: Border.all(
                              color: AppColors.accentRed.withValues(alpha: 0.2),
                            ),
                          ),
                          child: SvgPicture.asset(
                            SvgAppIcons.deleteIcon,
                            colorFilter: const ColorFilter.mode(
                                AppColors.accentRed, BlendMode.srcIn),
                          ),
                        ),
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
                                isIncome: tx.isIncome,
                                existingPersonTransaction: tx,
                                lockedPersonName: tx.personName,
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

  Widget _infoColumn(BuildContext context, String label, String value,
      dynamic icon, bool isDark) {
    final theme = Theme.of(context);
    final iconWidget = icon is String
        ? SvgPicture.asset(icon,
            colorFilter:
                ColorFilter.mode(theme.colorScheme.primary, BlendMode.srcIn),
            width: 20,
            height: 20)
        : Icon(icon as IconData, color: theme.colorScheme.primary, size: 20);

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
                  color: theme.textTheme.bodyLarge?.color,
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
}
