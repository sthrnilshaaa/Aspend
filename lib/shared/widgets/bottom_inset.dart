import 'package:flutter/widgets.dart';

/// Space the floating glass nav bar covers at the bottom of each tab.
/// Tabs add it to their scroll view's bottom padding; 0 when there is no bar.
class BottomInset extends InheritedWidget {
  const BottomInset({super.key, required this.bottom, required super.child});

  final double bottom;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BottomInset>()?.bottom ?? 0;

  @override
  bool updateShouldNotify(BottomInset oldWidget) => bottom != oldWidget.bottom;
}
