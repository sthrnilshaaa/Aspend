import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../const/app_colors.dart';
import '../view_models/theme_view_model.dart';

/// How the app's colours are chosen.
enum AppColorMode {
  /// The app's own look: the built-in green scheme.
  standard,

  /// Colours taken from the system (wallpaper-based on Android 12+).
  system,

  /// A colour the user picked.
  custom,
}

/// The accent used for emphasis outside the Material colour scheme — the
/// tint of settings tiles and section headers.
///
/// With the app's own look this is the app's accent green — the colour the
/// bottom navigation bar gives its selected tab: the bright green on dark
/// backgrounds and a slightly deeper, readable step of it on light ones.
/// Once the user opts into system or custom colours it follows the scheme
/// they chose instead.
class AppAccent {
  AppAccent._();

  /// The app's own accent as a swatch, independent of brightness.
  static const Color standard = AppColors.accentGreen;

  /// The app's own accent for the given brightness.
  static Color standardFor(Brightness brightness) =>
      brightness == Brightness.dark
          ? AppColors.accentGreen
          : AppColors.accentGreenDeep;

  static AppColorMode modeOf(ThemeViewModel settings) {
    if (settings.useAdaptiveColor) return AppColorMode.system;
    if (settings.customSeedColor != null) return AppColorMode.custom;
    return AppColorMode.standard;
  }

  /// Safe to call from build methods and from callbacks alike. It depends
  /// on [Theme], which is rebuilt whenever the colour mode or brightness
  /// changes, so widgets using it still update without listening to the
  /// view model directly (which isn't allowed outside `build`).
  static Color of(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final settings = Provider.of<ThemeViewModel>(context, listen: false);
    if (modeOf(settings) != AppColorMode.standard) return scheme.primary;
    return standardFor(scheme.brightness);
  }

  /// Ink for text and icons drawn on top of a surface filled with [of].
  /// Both steps of the accent green are light enough to take dark ink.
  static Color onAccent(BuildContext context) {
    final settings = Provider.of<ThemeViewModel>(context, listen: false);
    if (modeOf(settings) != AppColorMode.standard) {
      return Theme.of(context).colorScheme.onPrimary;
    }
    return Colors.black;
  }
}
