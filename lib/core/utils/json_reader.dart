/// Defensive readers for values coming out of a backup file.
///
/// A backup is untrusted input: it may be hand-edited, truncated, produced
/// by a newer app version, or crafted. Every model's `fromJson` goes through
/// these so a bad value becomes a [FormatException] (which aborts and rolls
/// back the restore) instead of a type error deep inside the UI, an
/// unbounded string, or a NaN that poisons every total it is summed into.
class JsonReader {
  JsonReader._();

  /// Longest free-text value accepted from a backup. Far above anything the
  /// app's own forms allow (the longest real value is the raw text of a
  /// detected bank message), low enough to stop a crafted file from loading
  /// megabytes of text into a single tile.
  static const int maxTextLength = 10000;

  /// Largest amount accepted. Keeps sums well inside double precision.
  static const double maxAmount = 1e12;

  static Map<String, dynamic> asMap(Object? value, String what) {
    if (value is Map) {
      return value.map((k, v) => MapEntry(k.toString(), v));
    }
    throw FormatException('$what is not an object');
  }

  static List<dynamic> asList(Object? value, String what) {
    if (value == null) return const [];
    if (value is List) return value;
    throw FormatException('$what is not a list');
  }

  static String string(Map<String, dynamic> json, String key,
      {String? fallback}) {
    final value = json[key];
    if (value is String) return _bounded(value, key);
    if (value == null && fallback != null) return fallback;
    throw FormatException('"$key" is missing or not text');
  }

  static String? optionalString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is String) return _bounded(value, key);
    throw FormatException('"$key" is not text');
  }

  static double amount(Map<String, dynamic> json, String key,
      {double? fallback}) {
    final value = json[key];
    if (value is num) {
      final d = value.toDouble();
      if (d.isFinite && d >= 0 && d <= maxAmount) return d;
      throw FormatException('"$key" is out of range');
    }
    if (value == null && fallback != null) return fallback;
    throw FormatException('"$key" is missing or not a number');
  }

  /// Like [amount] but allows a negative value — older person ledgers
  /// stored "you gave" as a negative number.
  static double signedAmount(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is num) {
      final d = value.toDouble();
      if (d.isFinite && d.abs() <= maxAmount) return d;
      throw FormatException('"$key" is out of range');
    }
    throw FormatException('"$key" is missing or not a number');
  }

  static List<String>? optionalStringList(
      Map<String, dynamic> json, String key,
      {int maxItems = 50}) {
    final value = json[key];
    if (value == null) return null;
    if (value is! List || value.length > maxItems) {
      throw FormatException('"$key" is not a short list');
    }
    return [
      for (final item in value)
        if (item is String)
          _bounded(item, key)
        else
          throw FormatException('"$key" contains a non-text item'),
    ];
  }

  static int? optionalInteger(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is num && value.isFinite) return value.toInt();
    throw FormatException('"$key" is not a number');
  }

  static double? optionalAmount(Map<String, dynamic> json, String key) =>
      json[key] == null ? null : amount(json, key);

  static double? optionalSignedAmount(Map<String, dynamic> json, String key) =>
      json[key] == null ? null : signedAmount(json, key);

  static int integer(Map<String, dynamic> json, String key,
      {required int fallback, int? min, int? max}) {
    final value = json[key];
    if (value == null) return fallback;
    if (value is num && value.isFinite) {
      final i = value.toInt();
      if ((min == null || i >= min) && (max == null || i <= max)) return i;
      throw FormatException('"$key" is out of range');
    }
    throw FormatException('"$key" is not a number');
  }

  static bool boolean(Map<String, dynamic> json, String key,
      {bool fallback = false}) {
    final value = json[key];
    if (value == null) return fallback;
    if (value is bool) return value;
    throw FormatException('"$key" is not true/false');
  }

  static DateTime date(Map<String, dynamic> json, String key) {
    final parsed = optionalDate(json, key);
    if (parsed == null) throw FormatException('"$key" is missing');
    return parsed;
  }

  static DateTime? optionalDate(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is String) {
      final parsed = DateTime.tryParse(value);
      if (parsed != null) return parsed;
    }
    throw FormatException('"$key" is not a date');
  }

  static String _bounded(String value, String key) {
    if (value.length > maxTextLength) {
      throw FormatException('"$key" is too long');
    }
    return value;
  }
}
