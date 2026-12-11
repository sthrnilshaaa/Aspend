import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../l10n/generated/app_localizations.dart';
import 'settings_widgets.dart';

/// Which SMS to scan: the whole inbox (`since == null`) or everything from a
/// chosen date up to today.
typedef SmsImportRange = ({DateTime? since});

enum _RangeOption { all, fromDate }

/// Asks the user which messages to scan. Returns null if they back out at
/// any step (sheet dismissed or date picker cancelled).
Future<SmsImportRange?> pickSmsImportRange(BuildContext context) async {
  final option = await BlurUtils.showBlurredBottomSheet<_RangeOption>(
    context: context,
    child: const _RangeSheet(),
  );
  if (option == null || !context.mounted) return null;
  if (option == _RangeOption.all) return (since: null);

  final today = DateTime.now();
  final picked = await showDatePicker(
    context: context,
    initialDate: today.subtract(const Duration(days: 30)),
    firstDate: DateTime(2000),
    lastDate: today,
    helpText: AppLocalizations.of(context)!.importPickDateHelp,
  );
  return picked == null ? null : (since: picked);
}

class _RangeSheet extends StatelessWidget {
  const _RangeSheet();

  void _choose(BuildContext context, _RangeOption option) {
    AppHaptics.lightImpact();
    Navigator.pop(context, option);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppDimensions.borderRadiusLarge)),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, MediaQuery.of(context).padding.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: theme.dividerColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            l10n.importSmsTitle,
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeLarge - 2,
              fontWeight: AppTypography.fontWeightBold,
            ),
          ),
          const SizedBox(height: 16),
          SettingTile(
            icon: Icons.all_inbox_outlined,
            title: l10n.importRangeAllTitle,
            subtitle: l10n.importRangeAllDesc,
            onTap: () => _choose(context, _RangeOption.all),
          ),
          SettingTile(
            icon: Icons.event_outlined,
            title: l10n.importRangeDateTitle,
            subtitle: l10n.importRangeDateDesc,
            onTap: () => _choose(context, _RangeOption.fromDate),
          ),
        ],
      ),
    );
  }
}
