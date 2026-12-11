import 'package:intl/intl.dart';

/// One place for turning an amount into display text, so every screen
/// groups digits and places the symbol the same way.
class MoneyFormat {
  MoneyFormat._();

  /// Whole-unit amount, e.g. `₹12,500`. Used on cards and progress rows
  /// where the fraction is noise.
  static String compact(double amount, String symbol) =>
      NumberFormat.currency(symbol: symbol, decimalDigits: 0)
          .format(amount)
          .trim();

  /// Full amount with two decimals, e.g. `₹12,500.50`.
  static String full(double amount, String symbol) =>
      NumberFormat.currency(symbol: symbol, decimalDigits: 2)
          .format(amount)
          .trim();

  /// Parses user-typed text into a positive, finite amount, or null when it
  /// isn't one. Accepts a comma as the decimal separator and ignores
  /// grouping spaces, since number keyboards differ by locale.
  static double? parse(String input, {double max = 1e12}) {
    var text = input.trim().replaceAll(' ', '');
    if (text.isEmpty) return null;
    if (text.contains(',') && !text.contains('.')) {
      text = text.replaceAll(',', '.');
    } else {
      text = text.replaceAll(',', '');
    }
    final value = double.tryParse(text);
    if (value == null || !value.isFinite || value <= 0 || value > max) {
      return null;
    }
    return value;
  }
}
