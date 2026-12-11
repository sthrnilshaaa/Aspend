import 'package:flutter/services.dart';

/// Drop-in replacement for [HapticFeedback] that respects the user's
/// "Haptic Feedback" setting (ThemeViewModel.hapticsEnabled). [enabled] is
/// kept in sync by ThemeViewModel whenever that setting loads or changes.
class AppHaptics {
  AppHaptics._();

  static bool enabled = true;

  static void lightImpact() {
    if (enabled) HapticFeedback.lightImpact();
  }

  static void mediumImpact() {
    if (enabled) HapticFeedback.mediumImpact();
  }

  static void heavyImpact() {
    if (enabled) HapticFeedback.heavyImpact();
  }

  static void selectionClick() {
    if (enabled) HapticFeedback.selectionClick();
  }

  static void vibrate() {
    if (enabled) HapticFeedback.vibrate();
  }
}
