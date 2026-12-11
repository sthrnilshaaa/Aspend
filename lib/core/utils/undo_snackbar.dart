import 'package:flutter/material.dart';

const _kUndoSnackBarDuration = Duration(seconds: 4);

/// Shared "X deleted — Undo" snackbar, replacing any blocking confirm dialog
/// at the delete call site. Shows a small ring next to Undo that counts down
/// to when the snackbar auto-dismisses, so it's not a guess how long you have.
void showUndoSnackBar(
  BuildContext context, {
  required String message,
  required String undoLabel,
  required VoidCallback onUndo,
  Duration duration = _kUndoSnackBarDuration,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      duration: duration,
      behavior: SnackBarBehavior.floating,
      content: Row(
        children: [
          Expanded(child: Text(message)),
          const SizedBox(width: 12),
          _CountdownRing(duration: duration),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              messenger.hideCurrentSnackBar();
              onUndo();
            },
            child: Text(
              undoLabel,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CountdownRing extends StatelessWidget {
  final Duration duration;
  const _CountdownRing({required this.duration});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 16,
      height: 16,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 0.0),
        duration: duration,
        curve: Curves.linear,
        builder: (context, value, child) => CircularProgressIndicator(
          value: value,
          strokeWidth: 2,
          backgroundColor: Colors.white24,
          valueColor: const AlwaysStoppedAnimation(Colors.white),
        ),
      ),
    );
  }
}
