import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';

/// The rounded surface, drag handle and title shared by the app's form
/// bottom sheets. Pads itself above the keyboard and scrolls when the form
/// is taller than the space left.
class SheetScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SheetScaffold({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      // A Material (not a decorated Container) so list tiles and switches
      // inside the form have a surface to paint their ink on.
      child: Material(
        color: theme.colorScheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppDimensions.borderRadiusXLarge)),
          side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.08)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.dividerColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeLarge,
                    fontWeight: AppTypography.fontWeightExtraBold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 20),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
