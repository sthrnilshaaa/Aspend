import 'wallet_currency_sheet.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/const/wallet_colors.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/utils/confirm_dialog.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'balance_card.dart';

const double _kCardHeight = 220;

/// Swipeable carousel: the total balance card (page 0, unchanged red/green
/// look) followed by one card per wallet/account, ending with an "add
/// wallet" card. Swiping to a wallet filters the transaction list below to
/// just that account; swiping back to Total clears the filter.
class WalletCarousel extends StatefulWidget {
  final Widget totalCard;

  /// Owned by the caller (which disposes it) so it can drive the carousel.
  final PageController controller;

  const WalletCarousel(
      {super.key, required this.totalCard, required this.controller});

  @override
  State<WalletCarousel> createState() => _WalletCarouselState();
}

class _WalletCarouselState extends State<WalletCarousel> {
  void _onPageChanged(int index, List<String> accounts) {
    final vm = context.read<TransactionViewModel>();
    if (index == 0) {
      vm.setAccountFilter(null);
    } else if (index - 1 < accounts.length) {
      vm.setAccountFilter(accounts[index - 1]);
    }
  }

  void _backToTotal() {
    context.read<TransactionViewModel>().setAccountFilter(null);
    widget.controller.jumpToPage(0);
  }

  @override
  Widget build(BuildContext context) {
    final accounts = context.watch<ThemeViewModel>().accounts;

    return SizedBox(
      height: _kCardHeight,
      child: PageView(
        controller: widget.controller,
        onPageChanged: (i) => _onPageChanged(i, accounts),
        children: [
          widget.totalCard,
          for (int i = 0; i < accounts.length; i++)
            WalletHeroCard(
              account: accounts[i],
              color: WalletColors.forIndex(i),
              onDeleted: _backToTotal,
            ),
          const AddWalletCard(),
        ],
      ),
    );
  }
}

class WalletHeroCard extends StatelessWidget {
  final String account;
  final Color color;
  final VoidCallback onDeleted;

  const WalletHeroCard({
    super.key,
    required this.account,
    required this.color,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final balance =
        context.watch<TransactionViewModel>().balanceForAccount(account);
    // Watched so the card follows a change of this wallet's currency.
    final walletSymbol =
        context.watch<ThemeViewModel>().converter.symbolFor(account);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingSmall),
      child: GestureDetector(
        onLongPress: () {
          AppHaptics.lightImpact();
          _showWalletActions(context);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
          child: ConditionalBackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusLarge),
                color: color.withValues(alpha: isDark ? 0.08 : 0.12),
               //border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withValues(alpha: isDark ? 0.2 : 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: -50,
                    top: -50,
                    child: _glowCircle(color),
                  ),
                  Positioned(
                    right: -50,
                    bottom: -50,
                    child: _glowCircle(color),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingLarge,
                      vertical: AppDimensions.paddingStandard,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.account_balance_wallet_rounded,
                                color: color, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              account,
                              style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeMedium,
                                fontWeight: AppTypography.fontWeightBold,
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.9)
                                    : Colors.black.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppDimensions.paddingStandard),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: CurrencyText(
                            amount: balance,
                            isNegative: balance < 0,
                            isDark: isDark,
                            integerSize: 36,
                            symbolSize: 36,
                            symbolColor: color,
                            symbol: walletSymbol,
                            fontName: GoogleFonts.bayon(),
                            extraColor: isDark ? Colors.white : Colors.black,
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
    );
  }

  Widget _glowCircle(Color color) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 60, spreadRadius: 15),
        ],
      ),
    );
  }

  void _showWalletActions(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Container(
        decoration: BoxDecoration(
          color: Theme.of(sheetContext).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(l10n.editItemTitle(l10n.account)),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _rename(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.currency_exchange_rounded),
                title: Text(l10n.currency),
                onTap: () {
                  Navigator.pop(sheetContext);
                  showWalletCurrencySheet(context, account);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _delete(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _rename(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final tvm = context.read<ThemeViewModel>();
    final controller = TextEditingController(text: account);
    final newName = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l10n.editItemTitle(l10n.account)),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: Text(l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.pop(c, controller.text.trim()),
              child: Text(l10n.save)),
        ],
      ),
    );
    if (newName != null && newName.isNotEmpty && newName != account) {
      tvm.updateItem(account, newName, 'Account');
    }
  }

  Future<void> _delete(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteItemTitle,
      content: l10n.deleteItemInUseDesc,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    context.read<ThemeViewModel>().removeItem(account, 'Account');
    onDeleted();
  }
}

class AddWalletCard extends StatelessWidget {
  const AddWalletCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingSmall),
      child: GestureDetector(
        onTap: () => _addWallet(context),
        child: DottedBorderBox(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle_outline_rounded,
                  size: 36, color: theme.colorScheme.primary.withValues(alpha: 0.7)),
              const SizedBox(height: 8),
              Text(
                l10n.addItemButton(l10n.account),
                style: GoogleFonts.dmSans(
                  fontWeight: AppTypography.fontWeightSemiBold,
                  color: theme.colorScheme.primary.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _addWallet(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final tvm = context.read<ThemeViewModel>();
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l10n.addItemButton(l10n.account)),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: Text(l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.pop(c, controller.text.trim()),
              child: Text(l10n.save)),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      tvm.addItem(name, 'Account');
    }
  }
}

/// Plain dashed-look card matching [WalletHeroCard]'s rounded footprint, for
/// the trailing "add a wallet" slot.
class DottedBorderBox extends StatelessWidget {
  final Widget child;
  const DottedBorderBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Center(child: child),
      ),
    );
  }
}
