import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_country.dart';
import '../../domain/entities/registration_options.dart';
import '../../domain/entities/registration_signup_request.dart';
import '../../domain/entities/registration_signup_result.dart';
import '../../domain/entities/registration_verification.dart';
import '../models/registration_country_model.dart';
import '../models/registration_options_model.dart';
import '../models/registration_signup_result_model.dart';
import '../models/registration_verification_model.dart';

/// Network access for the frozen registration contract.
///
/// Every call is public; no bearer token is required until the member signs
/// in with the access token returned by `POST /signup`.
abstract interface class RegistrationRemoteDataSource {
  Future<RegistrationOptions> fetchOptions();

  Future<String> sendCode(RegistrationContact contact);

  Future<RegistrationVerification> confirmCode({
    required RegistrationContact contact,
    required String code,
  });

  Future<RegistrationSignupResult> signUp(RegistrationSignupRequest request);
}

class RegistrationRemoteDataSourceImpl implements RegistrationRemoteDataSource {
  RegistrationRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<RegistrationOptions> fetchOptions() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.registrationOptions,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    final options = RegistrationOptionsModel.fromJson(json);
    final countries = await _fetchCanonicalCountries();

    // `GET /countries` is the canonical list used by the phone picker. The
    // options payload still carries countries as a fallback for offline or
    // older backends.
    if (countries.isNotEmpty) {
      return options.copyWith(countries: countries);
    }
    return options;
  }

  @override
  Future<String> sendCode(RegistrationContact contact) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.registrationSendCode,
      data:
          contact.isPhone
              ? {
                'country_code': _digits(contact.countryCode),
                'phone': contact.phoneNational.trim(),
              }
              : {'email': contact.email.trim()},
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return _message(json);
  }

  @override
  Future<RegistrationVerification> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.registrationConfirmCode,
      data:
          contact.isPhone
              ? {
                'code': code.trim(),
                'country_code': _digits(contact.countryCode),
                'phone': contact.phoneNational.trim(),
              }
              : {'code': code.trim(), 'email': contact.email.trim()},
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return RegistrationVerificationModel.fromJson(json);
  }

  @override
  Future<RegistrationSignupResult> signUp(
    RegistrationSignupRequest request,
  ) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.signUp,
      data: request.toJson(),
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return RegistrationSignupResultModel.fromJson(json, request: request);
  }

  Future<List<RegistrationCountry>> _fetchCanonicalCountries() async {
    try {
      final response = await _client.get<dynamic>(ApiEndpoints.countries);
      final data = response.data;

      if (data is List) {
        return _parseCountryList(data);
      }
      if (data is Map) {
        final map = Map<String, dynamic>.from(data);
        return _parseCountryList(map.getList(['data', 'countries', 'items']));
      }
    } catch (_) {
      // The phone picker falls back to the options payload (or demo list)
      // instead of blocking the registration flow on this secondary call.
    }
    return const <RegistrationCountry>[];
  }

  List<RegistrationCountry> _parseCountryList(List<dynamic> raw) {
    return raw
        .whereType<Map>()
        .map(
          (item) => RegistrationCountryModel.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .where((country) => country.name.isNotEmpty)
        .toList();
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

  /// The contract reports business failures either through the HTTP status or
  /// with HTTP 200 + `result: false`. `is_registered: true` always means the
  /// contact already has an account, even when `result` is missing. The
  /// confirmation endpoint also uses `reason` for invalid codes.
  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    final hasResultFlag =
        json.containsKey('result') || json.containsKey('success');
    final success = !hasResultFlag || json.getBool(['result', 'success']);
    final data = json.getMap(['data']);
    final isRegistered =
        json.getBool(['is_registered', 'isRegistered']) ||
        (data?.getBool(['is_registered', 'isRegistered']) ?? false);

    if (success && !isRegistered) return;

    throw ApiBusinessException(
      message: _nullableMessage(json),
      statusCode: statusCode ?? (isRegistered ? 409 : null),
      errors: json.getMap(['errors']),
      isRegistered: isRegistered,
      retryAfter: _parseRetryAfter(json['retry_after']),
    );
  }

  String _message(Map<String, dynamic> json) {
    return _nullableMessage(json) ?? '';
  }

  String? _nullableMessage(Map<String, dynamic> json) {
    final message = json.getNullableString([
      'message',
      'msg',
      'error',
      'reason',
    ]);
    if (message != null) return message;

    final data = json.getMap(['data']);
    return data?.getNullableString(['message', 'msg', 'error', 'reason']);
  }

  /// `retry_after` may be seconds or an absolute timestamp.
  static Duration? _parseRetryAfter(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) {
      final seconds = raw.toInt();
      return seconds > 0 ? Duration(seconds: seconds) : null;
    }

    final text = raw.toString().trim();
    if (text.isEmpty) return null;

    final direct = int.tryParse(text);
    if (direct != null) {
      return direct > 0 ? Duration(seconds: direct) : null;
    }

    final date = DateTime.tryParse(text);
    if (date != null) {
      final seconds = date.difference(DateTime.now()).inSeconds;
      return seconds > 0 ? Duration(seconds: seconds) : null;
    }
    return null;
  }

  static String _digits(String value) {
    return value.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
