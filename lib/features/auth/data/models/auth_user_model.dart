import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.avatar,
    super.membership,
    super.emailVerified,
    super.approved,
    super.blocked,
    super.deactivated,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final data = json.getMap(['user', 'user_data', 'UserData', 'data']) ?? json;

    return AuthUserModel(
      id: data.getString(['id', 'user_id', 'userId']),
      name: data.getString(['name', 'full_name', 'fullName', 'user_name']),
      email: data.getString(['email', 'user_email']),
      phone: data.getString(['phone', 'mobile', 'phone_number']),
      avatar: data.getString([
        'avatar',
        'avatar_original',
        'avatar_url',
        'image',
        'photo',
      ]),
      membership: data.getString(['membership', 'package', 'plan']),
      emailVerified: data.getString(['email_verified_at']).isNotEmpty,
      approved: data.getBool(['approved'], defaultValue: true),
      blocked: data.getBool(['blocked'], defaultValue: false),
      deactivated: data.getBool(['deactivated'], defaultValue: false),
    );
  }

  AuthUser toEntity() => AuthUser(
    id: id,
    name: name,
    email: email,
    phone: phone,
    avatar: avatar,
    membership: membership,
    emailVerified: emailVerified,
    approved: approved,
    blocked: blocked,
    deactivated: deactivated,
  );
}
