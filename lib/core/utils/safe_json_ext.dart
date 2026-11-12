/// Safe multi-key JSON parser.
///
/// Every model in the app reads raw maps through these extensions so a renamed,
/// missing or mistyped backend field can never crash the UI.
extension SafeJsonExtension on Map<String, dynamic> {
  /// Reads the first non-null value among [keys] as a trimmed [String].
  String getString(List<String> keys, {String defaultValue = ''}) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is String && value.trim().isEmpty) continue;
        return value.toString().trim();
      }
    }
    return defaultValue;
  }

  /// Reads the first non-empty value among [keys] as a nullable [String].
  String? getNullableString(List<String> keys) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key].toString().trim();
        if (value.isNotEmpty) return value;
      }
    }
    return null;
  }

  /// Reads the first value among [keys] as a [double], accepting num or String.
  double getDouble(List<String> keys, {double defaultValue = 0.0}) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is num) return value.toDouble();
        if (value is String) return double.tryParse(value) ?? defaultValue;
      }
    }
    return defaultValue;
  }

  /// Reads the first value among [keys] as an [int], accepting num or String.
  int getInt(List<String> keys, {int defaultValue = 0}) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is num) return value.toInt();
        if (value is String) return int.tryParse(value) ?? defaultValue;
      }
    }
    return defaultValue;
  }

  /// Reads the first value among [keys] as a [bool] (bool, 1/0 or "true").
  bool getBool(List<String> keys, {bool defaultValue = false}) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is bool) return value;
        if (value is num) return value == 1;
        if (value is String) {
          final normalized = value.toLowerCase().trim();
          return normalized == 'true' || normalized == '1';
        }
      }
    }
    return defaultValue;
  }

  /// Reads the first nested object among [keys].
  Map<String, dynamic>? getMap(List<String> keys) {
    for (final key in keys) {
      if (containsKey(key) && this[key] is Map) {
        return Map<String, dynamic>.from(this[key] as Map);
      }
    }
    return null;
  }

  /// Reads the first list among [keys] as an untyped list.
  List<dynamic> getList(List<String> keys) {
    for (final key in keys) {
      if (containsKey(key) && this[key] is List) {
        return this[key] as List<dynamic>;
      }
    }
    return const <dynamic>[];
  }

  /// Reads the first list among [keys] and maps every element through [mapper].
  List<T> getListAs<T>(
    List<String> keys,
    T Function(Map<String, dynamic> json) mapper,
  ) {
    return getList(keys)
        .whereType<Map>()
        .map((item) => mapper(Map<String, dynamic>.from(item)))
        .toList();
  }

  /// Reads the first date among [keys], supporting ISO strings and timestamps.
  DateTime getDateTime(List<String> keys, {DateTime? defaultDate}) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is String) {
          final parsed = DateTime.tryParse(value);
          if (parsed != null) return parsed;
        } else if (value is num) {
          final millis = value.toInt();
          return DateTime.fromMillisecondsSinceEpoch(
            millis > 10000000000 ? millis : millis * 1000,
          );
        }
      }
    }
    return defaultDate ?? DateTime.now();
  }

  /// Reads an optional date (null when absent or unparsable).
  DateTime? getNullableDateTime(List<String> keys) {
    for (final key in keys) {
      if (containsKey(key) && this[key] != null) {
        final value = this[key];
        if (value is String) return DateTime.tryParse(value);
        if (value is num) {
          final millis = value.toInt();
          return DateTime.fromMillisecondsSinceEpoch(
            millis > 10000000000 ? millis : millis * 1000,
          );
        }
      }
    }
    return null;
  }
}
