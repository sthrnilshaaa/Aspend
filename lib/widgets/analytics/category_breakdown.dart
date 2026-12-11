import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/const/app_dimensions.dart';
import '../../core/const/app_typography.dart';
import '../../core/utils/analytics_calculator.dart';
import '../../core/utils/money_format.dart';
import '../../l10n/generated/app_localizations.dart';
import '../category_avatar.dart';
import 'analytics_style.dart';

/// Where the money went: one row per category, largest first, each with
/// its share as a bar. Tapping a row filters the history below to it.
///
/// A ranked list is used instead of a pie because shares are compared by
/// length, which stays readable with many categories and close values.
/// Every bar is the same colour — the icon and name identify the category,
/// and the bar only has to show how much.
class CategoryBreakdown extends StatefulWidget {
  final List<CategoryShare> categories;
  final String currencySymbol;
  final String? selected;
  final ValueChanged<String?> onSelected;

  const CategoryBreakdown({
    super.key,
    required this.categories,
    required this.currencySymbol,
    required this.selected,
    required this.onSelected,
  });

  /// Rows shown before "Show all".
  static const int collapsedCount = 5;

  @override
  State<CategoryBreakdown> createState() => _CategoryBreakdownState();
}

class _CategoryBreakdownState extends State<CategoryBreakdown> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final all = widget.categories;
    if (all.isEmpty) {
      return Padding(
        padding:
            const EdgeInsets.symmetric(vertical: AppDimensions.paddingLarge),
        child: Center(
          child: Text(l10n.noSpending,
              style: GoogleFonts.dmSans(
                  color: AnalyticsStyle.mutedText(context))),
        ),
      );
    }

    final canCollapse = all.length > CategoryBreakdown.collapsedCount;
    var shown = _expanded || !canCollapse
        ? all
        : all.take(CategoryBreakdown.collapsedCount).toList();
    // A selected category is never hidden behind "Show all".
    final selected = widget.selected;
    if (selected != null && !shown.any((c) => c.name == selected)) {
      shown = all;
    }
    // Bars are scaled to the largest category so small ones stay visible.
    final largest = all.first.amount;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final category in shown)
          _CategoryRow(
            category: category,
            fraction: largest <= 0 ? 0 : category.amount / largest,
            currencySymbol: widget.currencySymbol,
            selected: category.name == selected,
            dimmed: selected != null && category.name != selected,
            onTap: () => widget.onSelected(
                category.name == selected ? null : category.name),
          ),
        if (canCollapse && (_expanded || shown.length != all.length))
          TextButton(
            onPressed: () => setState(() => _expanded = !_expanded),
            child: Text(_expanded ? l10n.showLess : l10n.showAll(all.length)),
          ),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final CategoryShare category;
  final double fraction;
  final String currencySymbol;
  final bool selected;
  final bool dimmed;
  final VoidCallback onTap;

  const _CategoryRow({
    required this.category,
    required this.fraction,
    required this.currencySymbol,
    required this.selected,
    required this.dimmed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final muted = AnalyticsStyle.mutedText(context);

    return Opacity(
      opacity: dimmed ? 0.45 : 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? accent.withValues(alpha: 0.08) : null,
            borderRadius:
                BorderRadius.circular(AppDimensions.borderRadiusSmall),
          ),
          child: Row(
            children: [
              CategoryAvatar(category: category.name, size: 38),
              const SizedBox(width: AppDimensions.spacingMedium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            category.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.dmSans(
                              fontWeight: AppTypography.fontWeightBold,
                              fontSize: AppTypography.fontSizeSmall,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          MoneyFormat.compact(category.amount, currencySymbol),
                          style: GoogleFonts.dmSans(
                            fontWeight: AppTypography.fontWeightBold,
                            fontSize: AppTypography.fontSizeSmall,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 36,
                          child: Text(
                            '${(category.share * 100).round()}%',
                            textAlign: TextAlign.end,
                            style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeXSmall,
                                color: muted),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // The track is a lighter step of the bar's own hue.
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: fraction.clamp(0.0, 1.0),
                        minHeight: 6,
                        backgroundColor: accent.withValues(alpha: 0.12),
                        valueColor: AlwaysStoppedAnimation(accent),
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
}
