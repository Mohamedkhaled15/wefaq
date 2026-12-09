import 'package:equatable/equatable.dart';

import 'error_strings.dart';

enum MessageSource {
  /// Use the backend message when present, otherwise the built-in translated one.
  preferBackend,

  /// Always use the built-in translated message.
  localOnly,

  /// Use the backend message only.
  backendOnly,
}

/// Base class for every handled error that reaches the domain layer.
abstract class Failure extends Equatable {
  const Failure({
    this.localMessage = '',
    this.backendMessage,
    this.statusCode,
    this.messageSource = MessageSource.preferBackend,
  });

  final String localMessage;
  final String? backendMessage;
  final int? statusCode;
  final MessageSource messageSource;

  /// Default localized sentence used when [localMessage] is empty.
  String get defaultMessage => ErrorStrings.defaultError;

  /// Final, user-ready message.
  String get message {
    final local =
        localMessage.trim().isNotEmpty ? localMessage : defaultMessage;
    final backend = backendMessage?.trim();
    switch (messageSource) {
      case MessageSource.backendOnly:
        return backend != null && backend.isNotEmpty ? backend : local;
      case MessageSource.localOnly:
        return local;
      case MessageSource.preferBackend:
        return backend != null && backend.isNotEmpty ? backend : local;
    }
  }

  @override
  List<Object?> get props => [
    localMessage,
    backendMessage,
    statusCode,
    messageSource,
  ];
}

class ServerFailure extends Failure {
  const ServerFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.internalServerError;
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    super.localMessage,
    super.messageSource = MessageSource.localOnly,
  });

  @override
  String get defaultMessage => ErrorStrings.noInternet;
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.localMessage,
    super.messageSource = MessageSource.localOnly,
  });

  @override
  String get defaultMessage => ErrorStrings.timeout;
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 401,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.unauthorized;
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 403,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.forbidden;
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 404,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.notFound;
}

class ValidationFailure extends Failure {
  const ValidationFailure({
    super.localMessage,
    super.backendMessage,
    this.errors,
    super.statusCode = 422,
    super.messageSource,
  });

  final Map<String, dynamic>? errors;

  /// First field-level error, handy for inline form presentation.
  String? get firstFieldError {
    if (errors == null || errors!.isEmpty) return null;
    final value = errors!.values.first;
    if (value is List && value.isNotEmpty) return value.first?.toString();
    return value?.toString();
  }

  /// Field-level message for a specific payload key.
  String? fieldError(String field) {
    final value = errors?[field];
    if (value is List && value.isNotEmpty) return value.first?.toString();
    return value?.toString();
  }

  @override
  String get defaultMessage => ErrorStrings.validationError;

  @override
  List<Object?> get props => [...super.props, errors];
}

class CacheFailure extends Failure {
  const CacheFailure({
    super.localMessage,
    super.messageSource = MessageSource.localOnly,
  });

  @override
  String get defaultMessage => ErrorStrings.cacheError;
}

class CancelledFailure extends Failure {
  const CancelledFailure({
    super.localMessage,
    super.messageSource = MessageSource.localOnly,
  });

  @override
  String get defaultMessage => ErrorStrings.requestCancelled;
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    super.localMessage,
    super.backendMessage,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.defaultError;
}

class BlockedFailure extends Failure {
  const BlockedFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 403,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.blocked;
}

class UnVerifiedFailure extends Failure {
  const UnVerifiedFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 403,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.unVerified;
}

/// The contact (email / phone) is already attached to a registered account.
///
/// The global registration rule is to show "Account already exists" and send
/// the member to the sign-in screen.
class DuplicateAccountFailure extends Failure {
  const DuplicateAccountFailure({
    super.localMessage,
    super.backendMessage,
    super.statusCode = 409,
    super.messageSource,
  });

  @override
  String get defaultMessage => ErrorStrings.duplicateAccount;
}

/// The backend asked the client to back off (HTTP 429 / `retry_after`).
class RateLimitFailure extends Failure {
  const RateLimitFailure({
    super.localMessage,
    super.backendMessage,
    this.retryAfter,
    super.statusCode = 429,
    super.messageSource,
  });

  /// Cooldown requested by the server, when it provided one.
  final Duration? retryAfter;

  @override
  String get defaultMessage => ErrorStrings.rateLimit(retryAfter?.inSeconds);

  @override
  List<Object?> get props => [...super.props, retryAfter];
}
