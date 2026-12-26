import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/password_reset_channel.dart';
import '../../domain/entities/registration_contact.dart';
import '../models/country_dial_code_model.dart';
import '../models/registration_verification_model.dart';
import '../models/auth_session_model.dart';
import '../models/auth_user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthSessionModel> signIn({
    required String emailOrPhone,
    required String password,
  });

  Future<AuthUserModel> currentUser();

  Future<void> signOut();

  Future<String> requestPasswordReset({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  });

  Future<String> resetPassword({
    required PasswordResetChannel channel,
    required String emailOrPhone,
    required String code,
    required String password,
    required String passwordConfirmation,
  });

  Future<String> sendRegistrationCode(RegistrationContact contact);

  Future<RegistrationVerificationModel> confirmRegistrationCode({
    required RegistrationContact contact,
    required String code,
  });

  /// Fetches the country dial codes shown by the sign-up phone picker.
  Future<List<CountryDialCodeModel>> fetchCountryDialCodes();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<AuthSessionModel> signIn({
    required String emailOrPhone,
    required String password,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.signIn,
      data: {
        'email_or_phone': emailOrPhone,
        'password': password,
        'identity_matrix': ApiEndpoints.identityMatrix,
      },
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    if (!json.getBool(['result', 'success'])) {
      throw ApiBusinessException(
        message: json.getNullableString(['message', 'error']),
        statusCode: response.statusCode,
      );
    }

    final session = AuthSessionModel.fromJson(json);
    if (session.accessToken.isEmpty) {
      throw ApiBusinessException(
        message: json.getNullableString(['message']),
        statusCode: response.statusCode,
      );
    }
    return session;
  }

  @override
  Future<AuthUserModel> currentUser() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.userByToken,
    );
    final json = _payload(response.data, response.statusCode);
    if (json.containsKey('result') && !json.getBool(['result'])) {
      throw ApiBusinessException(
        message: json.getNullableString(['message', 'error']),
        statusCode: response.statusCode,
      );
    }
    return AuthUserModel.fromJson(json);
  }

  @override
  Future<void> signOut() async {
    await _client.post<Map<String, dynamic>>(ApiEndpoints.logout);
  }

  @override
  Future<String> requestPasswordReset({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.forgotPassword,
      data: {'send_code_by': channel.apiValue, 'email_or_phone': emailOrPhone},
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']) ?? '';
  }

  @override
  Future<String> resetPassword({
    required PasswordResetChannel channel,
    required String emailOrPhone,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.resetPassword,
      data: {
        'send_code_by': channel.apiValue,
        'email_or_phone': emailOrPhone,
        'verification_code': code,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']) ?? '';
  }

  @override
  Future<String> sendRegistrationCode(RegistrationContact contact) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.registrationSendCode,
      data:
          contact.isPhone
              ? {
                'country_code': contact.countryCode,
                'phone': contact.phoneNational,
              }
              : {'email': contact.email},
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']) ?? '';
  }

  @override
  Future<RegistrationVerificationModel> confirmRegistrationCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.registrationConfirmCode,
      data:
          contact.isPhone
              ? {'code': code, 'phone': contact.phoneFull}
              : {'code': code, 'email': contact.email},
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return RegistrationVerificationModel.fromJson(
      json,
      statusCode: response.statusCode,
    );
  }

  @override
  Future<List<CountryDialCodeModel>> fetchCountryDialCodes() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.countries,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json
        .getListAs<CountryDialCodeModel>([
          'data',
          'countries',
        ], CountryDialCodeModel.fromJson)
        .where((country) => country.dialCode.trim().isNotEmpty)
        .toList();
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

  /// Aiz-style endpoints report business failures with HTTP 200 + `result`.
  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    final hasResultFlag =
        json.containsKey('result') || json.containsKey('success');
    if (hasResultFlag && !json.getBool(['result', 'success'])) {
      throw ApiBusinessException(
        message: json.getNullableString(['message', 'error']),
        statusCode: statusCode,
        errors: json.getMap(['errors']),
      );
    }
  }
}
