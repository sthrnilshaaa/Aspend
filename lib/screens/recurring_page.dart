import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/recurring_rule.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/error_handler.dart';
import '../core/utils/money_format.dart';
import '../core/view_models/recurring_view_model.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/category_avatar.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/modern_card.dart';
import '../widgets/recurring_form_sheet.dart';

/// Recurring transactions: what is waiting to be recorded, and every rule
/// with when it next falls due.
class RecurringPage extends StatelessWidget {
  const RecurringPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final symbol = context.watch<ThemeViewModel>().currencySymbol;
    final recurring = context.watch<RecurringViewModel>();
    final rules = recurring.rules;
    final due = recurring.pendingDue(DateTime.now());
    // One row per rule: the oldest waiting occurrence, with a count of how
    // many are waiting behind it.
    final dueByRule = <String, List<DueOccurrence>>{};
    for (final occurrence in due) {
      dueByRule.putIfAbsent(occurrence.rule.id, () => []).add(occurrence);
    }

    Widget header(String text) => Padding(
          padding: const EdgeInsets.fromLTRB(
              AppDimensions.paddingXSmall,
              AppDimensions.paddingStandard,
              AppDimensions.paddingXSmall,
              AppDimensions.paddingSmall),
          child: Text(
            text,
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeMedium,
              fontWeight: AppTypography.fontWeightExtraBold,
              color: theme.colorScheme.onSurface,
            ),
          ),
        );

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          AppHaptics.mediumImpact();
          showRecurringFormSheet(context);
        },
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addRecurring),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.recurringTitle,
            centerTitle: true,
            leading: const GlassBackButton(),
          ),
          if (rules.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                icon: Icons.event_repeat_rounded,
                title: l10n.recurringEmptyTitle,
                description: l10n.recurringEmptyDesc,
                accentColor: AppColors.accentAmber,
              ),
            )
          else
            SliverPadding(
              // Bottom space keeps the last card clear of the FAB.
              padding: const EdgeInsets.fromLTRB(AppDimensions.paddingStandard,
                  0, AppDimensions.paddingStandard, 96),
              sliver: SliverList.list(
                children: [
                  if (dueByRule.isNotEmpty) ...[
                    header(l10n.recurringDueNow),
                    for (final waiting in dueByRule.values)
                      _DueCard(
                        occurrence: waiting.first,
                        waitingCount: waiting.length,
                        symbol: symbol,
                      ),
                  ],
                  header(l10n.recurringAllRules),
                  for (final rule in rules)
                    _RuleCard(rule: rule, symbol: symbol),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DueCard extends StatelessWidget {
  final DueOccurrence occurrence;
  final int waitingCount;
  final String symbol;

  const _DueCard({
    required this.occurrence,
    required this.waitingCount,
    required this.symbol,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rule = occurrence.rule;
    final muted =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final date =
        DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
            .format(occurrence.date);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      child: ModernCard(
        border: Border.all(color: AppColors.accentAmber.withValues(alpha: 0.4)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RuleSummary(rule: rule, symbol: symbol, subtitle: date),
            if (waitingCount > 1)
              Padding(
                padding:
                    const EdgeInsets.only(top: AppDimensions.spacingSmall),
                child: Text(
                  l10n.recurringWaitingCount(waitingCount),
                  style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeXSmall, color: muted),
                ),
              ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      AppHaptics.lightImpact();
                      context.read<RecurringViewModel>().skipNext(rule);
                    },
                    child: Text(l10n.skip),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMedium),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      AppHaptics.mediumImpact();
                      final recurring = context.read<RecurringViewModel>();
                      final ledger = context.read<TransactionViewModel>();
                      await recurring.recordNext(rule, ledger);
                      if (context.mounted) {
                        ErrorHandler.showSuccessSnackBar(
                            context, l10n.recurringRecorded);
                      }
                    },
                    child: Text(l10n.recurringRecordNow),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RuleCard extends StatelessWidget {
  final RecurringRule rule;
  final String symbol;

  const _RuleCard({required this.rule, required this.symbol});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final date =
        DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
            .format(rule.nextDue);
    final subtitle = [
      recurrenceLabel(l10n, rule.frequency),
      rule.active ? l10n.recurringNextOn(date) : l10n.recurringPaused,
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
        onTap: () {
          AppHaptics.lightImpact();
          showRecurringFormSheet(context, existing: rule);
        },
        child: ModernCard(
          child: Opacity(
            opacity: rule.active ? 1 : 0.55,
            child: _RuleSummary(
              rule: rule,
              symbol: symbol,
              subtitle: subtitle,
              trailing: Switch(
                value: rule.active,
                onChanged: (value) {
                  AppHaptics.lightImpact();
                  context.read<RecurringViewModel>().setActive(rule, value);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RuleSummary extends StatelessWidget {
  final RecurringRule rule;
  final String symbol;
  final String subtitle;
  final Widget? trailing;

  const _RuleSummary({
    required this.rule,
    required this.symbol,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final color = rule.isIncome ? AppColors.accentGreen : AppColors.accentRed;
    final title = rule.note.trim().isEmpty ? rule.category : rule.note;

    return Row(
      children: [
        CategoryAvatar(category: rule.category),
        const SizedBox(width: AppDimensions.spacingMedium),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(
                  fontWeight: AppTypography.fontWeightBold,
                  fontSize: AppTypography.fontSizeMedium,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeXSmall, color: muted),
              ),
              Text(
                '${rule.isIncome ? '+' : '-'}'
                '${MoneyFormat.compact(rule.amount, symbol)} · ${rule.account}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(
                  fontSize: AppTypography.fontSizeSmall,
                  fontWeight: AppTypography.fontWeightSemiBold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
