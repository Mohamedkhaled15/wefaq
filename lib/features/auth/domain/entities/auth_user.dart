import 'package:equatable/equatable.dart';

/// Pure domain representation of the authenticated member.
class AuthUser extends Equatable {
  const AuthUser({
    required this.id,
    required this.name,
    this.email = '',
    this.phone = '',
    this.avatar = '',
    this.membership = '',
    this.membershipCode = 0,
    this.type = '',
    this.profileStatus = '',
    this.emailVerified = false,
    this.approved = false,
    this.blocked = false,
    this.deactivated = false,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final String avatar;

  /// Human-readable plan label (the contract's `membership` field).
  final String membership;

  /// Database plan code: `1` free, `2` premium.
  ///
  /// Every membership check must use this value; [membership] is for display
  /// only and may be localized by the backend.
  final int membershipCode;

  /// Member account type (`member`, `admin`, ...), when provided.
  final String type;

  /// Profile publishing status (`draft`, `underReview`, `approved`, ...).
  final String profileStatus;

  final bool emailVerified;
  final bool approved;
  final bool blocked;
  final bool deactivated;

  bool get isPremium => membershipCode == 2;

  bool get isFree => membershipCode == 1;

  String get displayName => name.trim().isEmpty ? email : name;

  bool get canUseApp => !blocked && !deactivated;

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    avatar,
    membership,
    membershipCode,
    type,
    profileStatus,
    emailVerified,
    approved,
    blocked,
    deactivated,
  ];
}
