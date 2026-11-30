import 'package:equatable/equatable.dart';

import 'auth_user.dart';

class AuthSession extends Equatable {
  const AuthSession({
    required this.accessToken,
    required this.user,
    this.tokenType = 'Bearer',
  });

  final String accessToken;
  final String tokenType;
  final AuthUser user;

  @override
  List<Object?> get props => [accessToken, tokenType, user];
}
