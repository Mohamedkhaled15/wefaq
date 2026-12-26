import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Normalizes every API payload into a stable, readable, secret-free string
/// for the debug console.
///
/// Everything here is pure and synchronous, so the logger stays thin and the
/// output can be unit-tested without touching Dio.
abstract final class ApiLogFormatter {
  /// Written in place of any secret value.
  static const String mask = '***';

  /// Longest body (in characters) printed before it is cut.
  static const int defaultMaxLength = 6000;

  static const JsonEncoder _encoder = JsonEncoder.withIndent('  ');

  /// Keys whose values are masked in every body, header and query string.
  ///
  /// Matching is exact and case-insensitive so harmless fields such as
  /// `country_code` or `membership_code` stay visible.
  static const Set<String> sensitiveKeys = {
    'authorization',
    'cookie',
    'set-cookie',
    'password',
    'password_confirmation',
    'old_password',
    'new_password',
    'current_password',
    'access_token',
    'refresh_token',
    'id_token',
    'token',
    'verification_token',
    'verification_code',
    'fcm_token',
    'device_token',
    'g-recaptcha-response',
    'secret',
    'api_key',
    'client_secret',
  };

  /// Extra secrets that only exist in outgoing requests: a response may
  /// legitimately contain a useful `code` field while debugging.
  static const Set<String> requestOnlyKeys = {'code', 'otp', 'otp_code'};

  /// Document/ID numbers keep their last four digits: useful, not exposed.
  static const Set<String> partialKeys = {'identity_number'};

  // ---------------------------------------------------------------------------
  // Sanitization
  // ---------------------------------------------------------------------------

  /// Recursively replaces sensitive values with [mask].
  ///
  /// Pass [request] when normalizing an outgoing body so OTP codes are masked
  /// too. Never throws: exotic values are returned as-is.
  static dynamic sanitize(dynamic value, {bool request = false}) {
    final keys =
        request ? {...sensitiveKeys, ...requestOnlyKeys} : sensitiveKeys;
    return _sanitize(value, keys);
  }

  static dynamic _sanitize(dynamic value, Set<String> sensitive) {
    if (value is Map) {
      final result = <String, dynamic>{};
      value.forEach((key, raw) {
        final name = key.toString();
        final lower = name.toLowerCase();
        if (sensitive.contains(lower)) {
          result[name] = _maskValue(lower, raw);
        } else if (partialKeys.contains(lower)) {
          result[name] = _partialValue(raw);
        } else {
          result[name] = _sanitize(raw, sensitive);
        }
      });
      return result;
    }
    if (value is TypedData) return '<${value.lengthInBytes} bytes>';
    if (value is Iterable) {
      return value.map((item) => _sanitize(item, sensitive)).toList();
    }
    return value;
  }

  /// Keeps the `Bearer` scheme so the log still shows that auth was sent.
  static String _maskValue(String key, dynamic raw) {
    if (key == 'authorization' &&
        raw is String &&
        raw.toLowerCase().startsWith('bearer ')) {
      return 'Bearer $mask';
    }
    return mask;
  }

  static String _partialValue(dynamic raw) {
    final text = raw?.toString() ?? '';
    if (text.length <= 4) return mask;
    return '$mask${text.substring(text.length - 4)}';
  }

  // ---------------------------------------------------------------------------
  // Requests
  // ---------------------------------------------------------------------------

  /// Sorted `Key: value` header lines with credentials masked.
  static String normalizeHeaders(Map<String, dynamic> headers) {
    final lines =
        headers.entries.where((entry) => entry.value != null).map((entry) {
            final lower = entry.key.toLowerCase();
            final value =
                sensitiveKeys.contains(lower)
                    ? _maskValue(lower, entry.value)
                    : entry.value.toString();
            return '${entry.key}: $value';
          }).toList()
          ..sort();
    return lines.join('\n');
  }

  /// Full URI with sensitive query values masked (e.g. `?token=***`).
  static String normalizeUri(Uri uri) {
    if (uri.queryParameters.isEmpty) return uri.toString();

    final parts = <String>[];
    uri.queryParametersAll.forEach((key, values) {
      final visible =
          sensitiveKeys.contains(key.toLowerCase())
              ? values.map((_) => mask)
              : values;
      for (final value in visible) {
        parts.add('$key=$value');
      }
    });

    final base = Uri(
      scheme: uri.scheme,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
    );
    return '$base?${parts.join('&')}';
  }

  // ---------------------------------------------------------------------------
  // Bodies
  // ---------------------------------------------------------------------------

  /// Turns any request or response payload into readable text.
  ///
  /// - `Map`/`List` and JSON strings are pretty-printed, then sanitized.
  /// - [FormData] is summarized (fields + file names and sizes).
  /// - Binary bodies become `<N bytes>` instead of a byte dump.
  /// - HTML error pages (Laravel debug pages) are collapsed to plain text.
  /// - Everything is truncated to [maxLength].
  static String normalizeBody(
    dynamic body, {
    int maxLength = defaultMaxLength,
    bool request = false,
  }) {
    if (body == null) return '<empty>';
    if (body is FormData) return summarizeFormData(body, maxLength: maxLength);
    if (body is ResponseBody) {
      return '<stream ${body.contentLength} bytes>';
    }
    if (body is TypedData) return '<${body.lengthInBytes} bytes>';
    if (body is Stream) return '<stream>';
    if (body is Map || body is List) {
      return truncate(_pretty(sanitize(body, request: request)), maxLength);
    }
    if (body is String) {
      final text = body.trim();
      if (text.isEmpty) return '<empty>';
      if (text.startsWith('{') || text.startsWith('[')) {
        try {
          final decoded = jsonDecode(text);
          return truncate(
            _pretty(sanitize(decoded, request: request)),
            maxLength,
          );
        } on FormatException {
          // Not JSON after all: fall through to the plain-text path.
        }
      }
      if (_looksLikeHtml(text)) return truncate(htmlToText(text), maxLength);
      return truncate(text, maxLength);
    }
    return truncate(body.toString(), maxLength);
  }

  /// Summarizes multipart bodies without reading or logging their bytes.
  ///
  /// The `data` field is JSON-encoded by our data sources, so it is decoded
  /// and prettified here instead of being printed as one long string.
  static String summarizeFormData(
    FormData formData, {
    int maxLength = defaultMaxLength,
  }) {
    final lines = <String>[];

    for (final field in formData.fields) {
      final key = field.key;
      final lower = key.toLowerCase();
      final value =
          key == 'data'
              ? normalizeBody(field.value, maxLength: maxLength, request: true)
              : sensitiveKeys.contains(lower) || requestOnlyKeys.contains(lower)
              ? mask
              : field.value;
      lines.add('$key: $value');
    }

    if (formData.files.isNotEmpty) {
      final files = formData.files
          .map(
            (entry) =>
                '${entry.key} → ${entry.value.filename ?? 'file'} '
                '(${formatBytes(entry.value.length)})',
          )
          .join(', ');
      lines.add('files: $files');
    }

    if (lines.isEmpty) return '<empty>';
    return truncate(lines.join('\n'), maxLength);
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Cuts [text] to [maxLength] characters and states what was removed.
  static String truncate(String text, int maxLength) {
    if (maxLength <= 0 || text.length <= maxLength) return text;
    final removed = text.length - maxLength;
    return '${text.substring(0, maxLength)}\n… ($removed more chars)';
  }

  /// Human-readable size used by the multipart summary.
  static String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Standard HTTP reason phrase for the usual statuses.
  static String statusLabel(int? status) {
    return switch (status) {
      200 => 'OK',
      201 => 'Created',
      202 => 'Accepted',
      204 => 'No Content',
      301 => 'Moved Permanently',
      302 => 'Found',
      304 => 'Not Modified',
      400 => 'Bad Request',
      401 => 'Unauthorized',
      403 => 'Forbidden',
      404 => 'Not Found',
      405 => 'Method Not Allowed',
      409 => 'Conflict',
      413 => 'Payload Too Large',
      422 => 'Unprocessable Entity',
      429 => 'Too Many Requests',
      500 => 'Internal Server Error',
      502 => 'Bad Gateway',
      503 => 'Service Unavailable',
      504 => 'Gateway Timeout',
      _ => '',
    };
  }

  /// Collapses an HTML page into readable lines: scripts, styles, comments and
  /// markup are removed, then whitespace is normalized.
  ///
  /// This is what makes a Laravel `500` debug page readable in the console.
  static String htmlToText(String html) {
    var text = html;
    text = text.replaceAll(
      RegExp(r'<script[\s\S]*?</script>', caseSensitive: false),
      ' ',
    );
    text = text.replaceAll(
      RegExp(r'<style[\s\S]*?</style>', caseSensitive: false),
      ' ',
    );
    text = text.replaceAll(RegExp(r'<!--[\s\S]*?-->'), ' ');
    text = text.replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n');
    text = text.replaceAll(
      RegExp(r'</(p|div|li|tr|h[1-6])>', caseSensitive: false),
      '\n',
    );
    text = text.replaceAll(RegExp(r'<[^>]+>'), ' ');
    text = text
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>');
    text = text.replaceAll(RegExp(r'[ \t]+'), ' ');
    text = text.replaceAll(RegExp(r'\n\s*\n+'), '\n');

    // Drop the leading/trailing spaces each removed tag leaves behind.
    final lines = text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty);
    return lines.join('\n');
  }

  static bool _looksLikeHtml(String text) {
    final lower = text.toLowerCase();
    return lower.startsWith('<!doctype') ||
        lower.startsWith('<html') ||
        lower.startsWith('<?xml');
  }

  static String _pretty(Object? value) {
    try {
      return _encoder.convert(value);
    } catch (_) {
      return value.toString();
    }
  }
}
