import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Single access point for the authentication tokens.
///
/// Tokens live in secure storage; the legacy `SharedPreferences` keys are kept
/// in sync while older modules are still being migrated.
class TokenStorage {
  TokenStorage({FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static const String _accessTokenKey = 'access_token';
  static const String _legacyAccessTokenKey = 'accessToken';

  final FlutterSecureStorage _secureStorage;

  Future<String?> readAccessToken() async {
    try {
      final secure = await _secureStorage.read(key: _accessTokenKey);
      if (secure != null && secure.isNotEmpty) return secure;
    } catch (_) {
      // Secure storage unavailable (desktop/test) → fall back to prefs.
    }
    final prefs = await SharedPreferences.getInstance();
    final legacy = prefs.getString(_legacyAccessTokenKey);
    return (legacy != null && legacy.isNotEmpty) ? legacy : null;
  }

  Future<void> saveAccessToken(String token) async {
    try {
      await _secureStorage.write(key: _accessTokenKey, value: token);
    } catch (_) {
      // Ignored: prefs below still persist the token.
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_legacyAccessTokenKey, token);
  }

  Future<void> clear() async {
    try {
      await _secureStorage.delete(key: _accessTokenKey);
    } catch (_) {
      // Ignored.
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_legacyAccessTokenKey);
    await prefs.setBool('isLoggedIn', false);
  }
}
