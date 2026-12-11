import 'package:flutter/material.dart';

/// Colors for per-wallet cards — deliberately excludes red/green, which stay
/// reserved for the total balance card's negative/positive state.
class WalletColors {
  WalletColors._();

  static const List<Color> palette = [
    Color(0xFF6C63FF), // indigo
    Color(0xFFF5A524), // amber
    Color(0xFF00BCD4), // cyan
    Color(0xFF9C27B0), // purple
    Color(0xFFFF4081), // pink
    Color(0xFF8D6E63), // brown
    Color(0xFF3F51B5), // deep blue
    Color(0xFFFF7043), // deep orange
  ];

  static Color forIndex(int i) => palette[i % palette.length];
}
