import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../l10n/generated/app_localizations.dart';
import '../utils/money_format.dart';
import '../view_models/recurring_view_model.dart';
import '../view_models/theme_view_model.dart';
import '../view_models/transaction_view_model.dart';
import 'reminder_service.dart';

/// Ties recurring rules, the ledger and the notification scheduler
/// together. Called when the app starts, when it returns to the foreground
/// and whenever rules or reminder settings change.
class PlanningCoordinator {
  PlanningCoordinator._();

  /// Records auto-post occurrences that have come due. Returns how many
  /// transactions were added.
  static Future<int> postDueRecurring(BuildContext context) {
    final recurring = context.read<RecurringViewModel>();
    final ledger = context.read<TransactionViewModel>();
    return recurring.processDue(ledger);
  }

  /// Re-creates every scheduled notification from the current rules and
  /// settings, in the app's current language.
  static Future<void> syncReminders(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return;
    final settings = context.read<ThemeViewModel>();
    final rules = context.read<RecurringViewModel>().rules;
    final symbol = settings.currencySymbol;
    final service = ReminderService.instance;

    await service.init(channelName: l10n.remindersChannelName);
    await service.syncDailyReminder(
      enabled: settings.dailyReminderEnabled,
      minutesAfterMidnight: settings.dailyReminderMinutes,
      title: l10n.dailyReminderTitle,
      body: l10n.dailyReminderBody,
    );
    await service.syncBillReminders([
      for (final rule in rules)
        if (rule.active)
          BillReminder(
            dueDate: rule.nextDue,
            title: l10n.recurringDueTitle(
                rule.note.trim().isEmpty ? rule.category : rule.note),
            body: MoneyFormat.full(rule.amount, symbol),
          ),
    ]);
  }
}
