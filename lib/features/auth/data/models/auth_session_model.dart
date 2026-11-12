import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/auth_session.dart';
import 'auth_user_model.dart';

class AuthSessionModel extends AuthSession {
  const AuthSessionModel({
    required super.accessToken,
    required super.tokenType,
    required AuthUserModel super.user,
  });

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    return AuthSessionModel(
      accessToken: json.getString(['access_token', 'accessToken', 'token']),
      tokenType: json.getString([
        'token_type',
        'tokenType',
      ], defaultValue: 'Bearer'),
      user: AuthUserModel.fromJson(
        json.getMap(['user', 'user_data', 'data']) ?? json,
      ),
    );
  }

  AuthSession toEntity() => AuthSession(
    accessToken: accessToken,
    tokenType: tokenType,
    user: (user as AuthUserModel).toEntity(),
  );

  factory AuthSessionModel.demo() => AuthSessionModel(
    accessToken: 'demo_token',
    tokenType: 'Bearer',
    user: AuthUserModel.demo(),
  );
}
