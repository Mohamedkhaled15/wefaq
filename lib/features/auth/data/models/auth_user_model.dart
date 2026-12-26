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
    super.membershipCode,
    super.type,
    super.profileStatus,
    super.emailVerified,
    super.approved,
    super.blocked,
    super.deactivated,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final data = json.getMap(['user', 'user_data', 'UserData', 'data']) ?? json;
    final membership = _readMembership(data);
    final rawProfileStatus = data['profile_status'] ?? data['profileStatus'];

    return AuthUserModel(
      id: data.getString(['id', 'user_id', 'userId']),
      name: data.getString(['name', 'full_name', 'fullName', 'user_name']),
      email: data.getString(['email', 'user_email']),
      phone: data.getString(['phone', 'mobile', 'phone_number']),
      // The contract exposes `avatar_original` as the full-size asset; the
      // smaller `avatar`/`avatar_url` keys remain as fallbacks.
      avatar: data.getString([
        'avatar_original',
        'avatar',
        'avatar_url',
        'image',
        'photo',
      ]),
      membership: membership.label,
      membershipCode: membership.code,
      type: data.getString(['type', 'member_type', 'account_type']),
      profileStatus: _readProfileStatus(rawProfileStatus),
      emailVerified:
          data.getString(['email_verified_at']).isNotEmpty ||
          data.getBool(['email_verified', 'emailVerified']),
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
    membershipCode: membershipCode,
    type: type,
    profileStatus: profileStatus,
    emailVerified: emailVerified,
    approved: approved,
    blocked: blocked,
    deactivated: deactivated,
  );

  /// Supports the contract shapes: `membership` label, numeric
  /// `membership_code`, and the nested plan object some Aiz responses use.
  static ({String label, int code}) _readMembership(Map<String, dynamic> data) {
    var code = data.getInt([
      'membership_code',
      'membershipCode',
      'membership_id',
    ], defaultValue: 0);
    var label = '';

    final raw = data['membership'];
    if (raw is Map) {
      final map = Map<String, dynamic>.from(raw);
      if (code == 0) {
        code = map.getInt(['code', 'id', 'database_value'], defaultValue: 0);
      }
      label = map.getString(['label', 'name', 'title', 'value']);
    } else if (raw is num) {
      if (code == 0) code = raw.toInt();
    } else if (raw is String) {
      final text = raw.trim();
      final parsed = int.tryParse(text);
      if (parsed != null) {
        if (code == 0) code = parsed;
      } else {
        label = text;
      }
    }

    if (label.isEmpty) {
      label =
          data
              .getMap(['membership_plan', 'plan', 'package'])
              ?.getString(['label', 'name', 'title']) ??
          '';
    }

    if (code == 0 && label.isNotEmpty) {
      code = switch (label.toLowerCase()) {
        'free' || 'free member' => 1,
        'premium' || 'premium member' => 2,
        _ => 0,
      };
    }

    return (label: label, code: code);
  }

  /// `profile_status` may be a plain string or a `{value, label}` object.
  static String _readProfileStatus(dynamic raw) {
    if (raw is Map) {
      return Map<String, dynamic>.from(
        raw,
      ).getString(['value', 'status', 'name', 'code']);
    }
    return raw?.toString().trim() ?? '';
  }

  factory AuthUserModel.demo() => const AuthUserModel(
    id: '1',
    name: 'مستخدم تجريبي',
    email: 'user@example.com',
    phone: '+201000000000',
    avatar:
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400',
    membership: 'Free member',
    membershipCode: 1,
    type: 'member',
    profileStatus: 'approved',
    emailVerified: true,
    approved: true,
  );

  static List<AuthUserModel> demoList([int count = 4]) {
    return List.generate(
      count,
      (index) => AuthUserModel(
        id: '${index + 1}',
        name: 'مستخدم تجريبي ${index + 1}',
        email: 'user${index + 1}@example.com',
        phone: '+20100000000$index',
        avatar:
            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400',
        membership: index.isEven ? 'Free member' : 'Premium Member',
        membershipCode: index.isEven ? 1 : 2,
        type: 'member',
        profileStatus: 'approved',
        emailVerified: true,
        approved: true,
      ),
    );
  }
}
