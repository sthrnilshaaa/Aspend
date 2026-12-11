import 'package:flutter/material.dart';

import '../core/utils/blur_utils.dart';
import '../l10n/generated/app_localizations.dart';

/// Shortest password accepted for a protected backup.
const int _minPasswordLength = 8;

/// Asks whether to protect a new backup with a password.
///
/// Returns null if the user cancelled, an empty string to back up without
/// a password, or the chosen password.
Future<String?> showCreateBackupPasswordDialog(BuildContext context) {
  return BlurUtils.showBlurredDialog<String>(
    context: context,
    child: const _PasswordDialog(creating: true),
  );
}

/// Asks for the password of a protected backup being restored. Returns
/// null if the user cancelled. [wasWrong] shows that the last try failed.
Future<String?> showRestoreBackupPasswordDialog(BuildContext context,
    {required bool wasWrong}) {
  return BlurUtils.showBlurredDialog<String>(
    context: context,
    barrierDismissible: false,
    child: _PasswordDialog(creating: false, wasWrong: wasWrong),
  );
}

class _PasswordDialog extends StatefulWidget {
  final bool creating;
  final bool wasWrong;

  const _PasswordDialog({required this.creating, this.wasWrong = false});

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _password = TextEditingController();
  final _repeat = TextEditingController();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    // Don't leave the typed password sitting in a live controller.
    _password.clear();
    _repeat.clear();
    _password.dispose();
    _repeat.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context)!;
    final value = _password.text;

    if (!widget.creating) {
      if (value.isEmpty) return;
      Navigator.pop(context, value);
      return;
    }
    if (value.isNotEmpty) {
      if (value.length < _minPasswordLength) {
        setState(() => _error = l10n.backupPasswordTooShort);
        return;
      }
      if (value != _repeat.text) {
        setState(() => _error = l10n.backupPasswordMismatch);
        return;
      }
    }
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final creating = widget.creating;

    InputDecoration decoration(String label, {String? error}) =>
        InputDecoration(
          labelText: label,
          errorText: error,
          suffixIcon: IconButton(
            icon: Icon(_obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined),
            onPressed: () => setState(() => _obscure = !_obscure),
          ),
        );

    return AlertDialog(
      title: Text(creating
          ? l10n.backupProtectTitle
          : l10n.backupPasswordNeededTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(creating
                ? l10n.backupProtectDesc
                : l10n.backupPasswordNeededDesc),
            const SizedBox(height: 16),
            TextField(
              controller: _password,
              autofocus: !creating,
              obscureText: _obscure,
              enableSuggestions: false,
              autocorrect: false,
              keyboardType: TextInputType.visiblePassword,
              decoration: decoration(
                creating
                    ? l10n.backupPasswordOptionalLabel
                    : l10n.passwordLabel,
                error: creating
                    ? null
                    : (widget.wasWrong && _error == null
                        ? l10n.backupPasswordWrong
                        : null),
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
              onSubmitted: creating ? null : (_) => _submit(),
            ),
            if (creating) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _repeat,
                obscureText: _obscure,
                enableSuggestions: false,
                autocorrect: false,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  labelText: l10n.backupPasswordRepeatLabel,
                  errorText: _error,
                ),
                onChanged: (_) {
                  if (_error != null) setState(() => _error = null);
                },
                onSubmitted: (_) => _submit(),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(creating ? l10n.backupCreateAction : l10n.restoreAction),
        ),
      ],
    );
  }
}
