import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/registration_signup_request.dart';
import '../../domain/entities/registration_signup_result.dart';
import 'auth_session_model.dart';
import 'auth_user_model.dart';

/// Parses the `POST /signup` response.
///
/// The contract returns the created account together with an `access_token`
/// when the member is signed in immediately. Some responses omit the `user`
/// object, so the request details are used as a fallback profile.
class RegistrationSignupResultModel extends RegistrationSignupResult {
  const RegistrationSignupResultModel({
    required super.message,
    super.session,
  });

  factory RegistrationSignupResultModel.fromJson(
    Map<String, dynamic> json, {
    RegistrationSignupRequest? request,
  }) {
    final data = json.getMap(['data']) ?? json;

    final message = json
        .getString(['message', 'msg'])
        .ifEmpty(data.getString(['message', 'msg']));

    final token = data
        .getString(['access_token', 'accessToken', 'token'])
        .ifEmpty(json.getString(['access_token', 'accessToken', 'token']));

    AuthSession? session;
    if (token.isNotEmpty) {
      final userJson =
          data.getMap(['user', 'user_data']) ??
          json.getMap(['user', 'user_data']);
      final user =
          userJson != null
              ? AuthUserModel.fromJson(userJson)
              : _fallbackUser(request);

      session = AuthSession(
        accessToken: token,
        tokenType: data
            .getString(['token_type', 'tokenType'], defaultValue: 'Bearer')
            .ifEmpty(
              json.getString(['token_type', 'tokenType'], defaultValue: 'Bearer'),
            ),
        user: user.toEntity(),
      );
    }

    return RegistrationSignupResultModel(message: message, session: session);
  }

  static AuthUserModel _fallbackUser(RegistrationSignupRequest? request) {
    if (request == null) return AuthUserModel.demo();

    return AuthUserModel(
      id: '',
      name: request.fullName,
      email: request.email.trim(),
      phone:
          request.isPhone
              ? '+${request.countryCode.replaceAll(RegExp(r'[^0-9]'), '')}${request.phone.trim()}'
              : '',
      membership: 'Free',
      membershipCode: 1,
      type: 'member',
      profileStatus: 'draft',
      approved: true,
    );
  }

  factory RegistrationSignupResultModel.demo() => RegistrationSignupResultModel(
    message: 'Account created',
    session: AuthSessionModel.demo(),
  );
}

extension _IfEmpty on String {
  String ifEmpty(String fallback) => trim().isEmpty ? fallback : this;
}
