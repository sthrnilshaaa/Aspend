import 'package:flutter/foundation.dart';

/// The selected root tab. Any screen can switch tabs with
/// `context.read<LiquidNavbarViewModel>().value = i`.
class LiquidNavbarViewModel extends ValueNotifier<int> {
  LiquidNavbarViewModel() : super(0);

  int get currentIndex => value;
}
