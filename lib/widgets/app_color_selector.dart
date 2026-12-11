import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../core/const/app_colors.dart';
import '../core/theme/app_accent.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/blur_utils.dart';
import '../core/view_models/theme_view_model.dart';
import '../l10n/generated/app_localizations.dart';

/// Lets the user choose where the app's colours come from: the app's own
/// look, the system's colours, or a colour of their own.
///
/// Shown as a single row naming the current choice; tapping it opens the
/// three options underneath.
class AppColorSelector extends StatefulWidget {
  const AppColorSelector({super.key});

  @override
  State<AppColorSelector> createState() => _AppColorSelectorState();
}

class _AppColorSelectorState extends State<AppColorSelector> {
  bool _expanded = false;

  Future<void> _pickCustom() async {
    final settings = context.read<ThemeViewModel>();
    final l10n = AppLocalizations.of(context)!;
    var picked = settings.customSeedColor ?? AppColors.primaryGreen;

    final chosen = await BlurUtils.showBlurredDialog<Color>(
      context: context,
      child: AlertDialog(
        title: Text(l10n.pickAppColor),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: picked,
            onColorChanged: (color) => picked = color,
            enableAlpha: false,
            labelTypes: const [],
            pickerAreaHeightPercent: 0.7,
          ),
        ),
        actions: [
          Builder(
            builder: (dialogContext) => TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
          ),
          Builder(
            builder: (dialogContext) => ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, picked),
              child: Text(l10n.selectAction),
            ),
          ),
        ],
      ),
    );
    if (chosen == null) return;
    // A picked colour always has full opacity; the scheme is built from it.
    settings
      ..setUseAdaptiveColor(false)
      ..setCustomSeedColor(chosen.withValues(alpha: 1));
  }

  void _select(AppColorMode mode) {
    final settings = context.read<ThemeViewModel>();
    AppHaptics.selectionClick();
    switch (mode) {
      case AppColorMode.standard:
        settings
          ..setUseAdaptiveColor(false)
          ..setCustomSeedColor(null);
      case AppColorMode.system:
        settings.setUseAdaptiveColor(true);
      case AppColorMode.custom:
        _pickCustom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final settings = context.watch<ThemeViewModel>();
    final mode = AppAccent.modeOf(settings);
    final custom = settings.customSeedColor;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    final currentLabel = switch (mode) {
      AppColorMode.standard => l10n.appColorDefault,
      AppColorMode.system => l10n.systemDefault,
      AppColorMode.custom => l10n.customColor,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            AppHaptics.lightImpact();
            setState(() => _expanded = !_expanded);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppAccent.of(context),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.appColor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    currentLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.dmSans(fontSize: 12, color: muted),
                  ),
                ),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 180),
                  child: Icon(Icons.expand_more_rounded, size: 20, color: muted),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: !_expanded
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _ColorOption(
                            label: l10n.appColorDefault,
                            swatch: AppAccent.standard,
                            selected: mode == AppColorMode.standard,
                            onTap: () => _select(AppColorMode.standard),
                          ),
                          const SizedBox(width: 8),
                          _ColorOption(
                            label: l10n.systemDefault,
                            icon: Icons.wallpaper_rounded,
                            selected: mode == AppColorMode.system,
                            onTap: () => _select(AppColorMode.system),
                          ),
                          const SizedBox(width: 8),
                          _ColorOption(
                            label: l10n.customColor,
                            // The saved colour, or a neutral dot until one
                            // has been picked.
                            swatch: custom,
                            icon: custom == null
                                ? Icons.colorize_rounded
                                : null,
                            selected: mode == AppColorMode.custom,
                            onTap: () => _select(AppColorMode.custom),
                          ),
                        ],
                      ),
                      if (mode == AppColorMode.system) ...[
                        const SizedBox(height: 6),
                        Text(
                          l10n.adaptiveColorDesc,
                          style: GoogleFonts.dmSans(fontSize: 11, color: muted),
                        ),
                      ],
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _ColorOption extends StatelessWidget {
  final String label;
  final Color? swatch;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  const _ColorOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.swatch,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = AppAccent.of(context);
    final onSurface = theme.colorScheme.onSurface;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? accent.withValues(alpha: 0.12)
                : theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: swatch ?? onSurface.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: icon == null
                    ? null
                    : Icon(icon,
                        size: 11,
                        color: swatch == null ? onSurface : Colors.white),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                    color: onSurface.withValues(alpha: selected ? 1 : 0.7),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
