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
  final String membership;
  final bool emailVerified;
  final bool approved;
  final bool blocked;
  final bool deactivated;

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
    emailVerified,
    approved,
    blocked,
    deactivated,
  ];
}
