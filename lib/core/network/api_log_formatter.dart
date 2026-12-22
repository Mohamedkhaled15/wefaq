import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

abstract final class ApiLogFormatter {
  static const int _maxLogCharacters = 6000;
  static const int _maxCollectionItems = 40;
  static const int _maxDepth = 6;

  static String uri(Uri uri) {
    final query = <String, dynamic>{};
    uri.queryParametersAll.forEach((key, values) {
      query[key] = _isSensitiveKey(key) ? ['***'] : values;
    });

    return uri
        .replace(queryParameters: query.isEmpty ? null : query)
        .toString();
  }

  static Map<String, dynamic> headers(Map<String, dynamic> values) {
    return {
      for (final entry in values.entries)
        entry.key:
            _isSensitiveHeader(entry.key)
                ? '***'
                : _sanitize(entry.value, key: entry.key),
    };
  }

  static String value(Object? value) {
    final sanitized = _sanitize(value);
    final rendered = sanitized is String ? sanitized : jsonEncode(sanitized);
    if (rendered.length <= _maxLogCharacters) return rendered;
    return '${rendered.substring(0, _maxLogCharacters)}… <truncated>';
  }

  static Object? _sanitize(Object? value, {String? key, int depth = 0}) {
    if (key != null && _isSensitiveKey(key)) return '***';
    if (value == null || value is num || value is bool) return value;
    if (depth >= _maxDepth) return '<max depth>';
    if (value is Uint8List) return '<binary ${value.length} bytes>';

    if (value is FormData) {
      final fields = <String, Object?>{};
      for (final field in value.fields.take(_maxCollectionItems)) {
        fields[field.key] = _sanitize(
          field.value,
          key: field.key,
          depth: depth + 1,
        );
      }
      return {
        'fields': fields,
        'files': [
          for (final file in value.files.take(_maxCollectionItems))
            {'field': file.key, 'content': '<file ${file.value.length} bytes>'},
        ],
      };
    }

    if (value is Map) {
      final entries = value.entries.take(_maxCollectionItems);
      return {
        for (final entry in entries)
          entry.key.toString(): _sanitize(
            entry.value,
            key: entry.key.toString(),
            depth: depth + 1,
          ),
        if (value.length > _maxCollectionItems)
          '<truncated>': '${value.length - _maxCollectionItems} more fields',
      };
    }

    if (value is Iterable) {
      final items = value.take(_maxCollectionItems).toList();
      return [
        for (final item in items) _sanitize(item, depth: depth + 1),
        if (value.length > _maxCollectionItems)
          '<truncated: ${value.length - _maxCollectionItems} more items>',
      ];
    }

    if (value is String) {
      final decoded = _decodeJson(value);
      if (decoded is Map || decoded is List) {
        return _sanitize(decoded, depth: depth + 1);
      }
      if (value.contains('=')) {
        try {
          return _sanitize(Uri.splitQueryString(value), depth: depth + 1);
        } on FormatException {
          // Treat malformed query-like strings as plain text.
        }
      }
      return _sanitizeInlineText(value);
    }

    return '<${value.runtimeType}>';
  }

  static Object? _decodeJson(String value) {
    try {
      return jsonDecode(value);
    } on FormatException {
      return null;
    }
  }

  static String _sanitizeInlineText(String value) {
    return value
        .replaceAll(
          RegExp(r'\bBearer\s+\S+', caseSensitive: false),
          'Bearer ***',
        )
        .replaceAll(
          RegExp(
            r'\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b',
            caseSensitive: false,
          ),
          '***@***',
        )
        .replaceAll(
          RegExp(r'\b[A-Z0-9_-]{10,}\.[A-Z0-9_-]{10,}\.[A-Z0-9_-]{10,}\b'),
          '***',
        )
        .replaceAll(RegExp(r'\+?\d[\d\s().-]{6,}\d'), '***');
  }

  static bool _isSensitiveHeader(String key) {
    final normalized = _normalizeKey(key);
    return normalized.contains('authorization') ||
        normalized.contains('cookie') ||
        normalized.contains('apikey') ||
        normalized.contains('accesstoken') ||
        normalized.contains('refreshtoken') ||
        normalized.contains('xauthtoken') ||
        normalized.contains('csrftoken');
  }

  static bool _isSensitiveKey(String key) {
    final normalized = _normalizeKey(key);
    return normalized.contains('password') ||
        normalized.contains('secret') ||
        normalized.contains('authorization') ||
        normalized.contains('cookie') ||
        normalized.contains('token') && !normalized.endsWith('tokentype') ||
        normalized.contains('apikey') ||
        normalized.contains('email') ||
        normalized.contains('phone') ||
        normalized.contains('mobile') ||
        normalized == 'code' ||
        normalized.endsWith('otpcode') ||
        normalized.contains('verificationcode') ||
        normalized.contains('confirmationcode') ||
        normalized.contains('smscode') ||
        normalized.contains('otp') ||
        normalized.contains('name') ||
        normalized.contains('birth') ||
        normalized == 'dob' ||
        normalized.contains('identity') ||
        normalized.contains('nationalid') ||
        normalized.contains('passport') ||
        normalized.contains('address') ||
        normalized.contains('verifiedcontact');
  }

  static String _normalizeKey(String key) =>
      key.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
}
