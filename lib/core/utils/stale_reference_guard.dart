import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';

/// True when [key] isn't a saved record's key. Hive detaches a HiveObject
/// (nulling its `.key`) the instant a replacement is `put` in its box slot
/// — so a widget holding onto a `Transaction`/`PersonTransaction` reference
/// across an earlier edit (an open sheet, a closure captured before the
/// list refreshed) can end up acting on one whose `.key` is no longer the
/// real key. Acting on it anyway either crashes (`null as int`) or silently
/// no-ops (deleting/updating "key null" hits nothing).
bool isStaleKey(dynamic key) => key is! int;

/// Surfaces a stale-reference abort instead of leaving it silent — the
/// action just doesn't happen otherwise, which reads as the app "freezing".
void warnStaleReference(BuildContext context, String where) {
  debugPrint('[STALE] aborted in $where: reference key was not an int');
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(AppLocalizations.of(context)!.staleTransactionError),
    behavior: SnackBarBehavior.floating,
  ));
}
