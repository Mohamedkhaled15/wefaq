import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/errors/failures.dart';
import 'package:wesall_app/core/network/network_info.dart';
import 'package:wesall_app/core/storage/token_storage.dart';
import 'package:wesall_app/features/auth/data/datasources/registration_remote_data_source.dart';
import 'package:wesall_app/features/auth/data/debug/dev_registration_bypass.dart';
import 'package:wesall_app/features/auth/data/repositories/registration_repository_impl.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_channel.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_consent.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_contact.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_gender.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_options.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_signup_request.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_signup_result.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_verification.dart';

void main() {
  group('DevRegistrationBypass', () {
    test('accepts only the documented debug codes', () {
      expect(DevRegistrationBypass.matchesCode('000000'), isTrue);
      expect(DevRegistrationBypass.matchesCode(' 0000 '), isTrue);
      expect(DevRegistrationBypass.matchesCode('123456'), isFalse);
      expect(DevRegistrationBypass.matchesCode(''), isFalse);
    });

    test('recognises the sentinel token only in debug', () {
      expect(
        DevRegistrationBypass.matchesToken(' ${DevRegistrationBypass.token} '),
        isTrue,
      );
      expect(DevRegistrationBypass.matchesToken('real-token'), isFalse);
    });

    test('continues after a throttle or a 5xx send failure', () {
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const RateLimitFailure(),
        ),
        isTrue,
      );
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const ServerFailure(statusCode: 500),
        ),
        isTrue,
      );
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const ServerFailure(statusCode: 503),
        ),
        isTrue,
      );
    });

    test('never hides duplicate, validation, network or 4xx failures', () {
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const DuplicateAccountFailure(),
        ),
        isFalse,
      );
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const ValidationFailure(),
        ),
        isFalse,
      );
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const NetworkFailure(),
        ),
        isFalse,
      );
      expect(
        DevRegistrationBypass.shouldContinueAfterSendFailure(
          const ServerFailure(statusCode: 400),
        ),
        isFalse,
      );
    });

    test('builds a local session from the signup request', () {
      final result = DevRegistrationBypass.signUpResult(_request);
      final session = result.session;

      expect(session, isNotNull);
      expect(session!.accessToken, DevRegistrationBypass.mockAccessToken);
      expect(session.user.name, 'Amina Yusuf');
      expect(session.user.email, 'amina@example.com');
      expect(session.user.membershipCode, 1);
      expect(session.user.profileStatus, 'draft');
    });
  });

  group('registration repository debug bypass', () {
    late _FakeRemote remote;
    late _FakeTokenStorage storage;
    late RegistrationRepositoryImpl repository;

    setUp(() {
      remote = _FakeRemote();
      storage = _FakeTokenStorage();
      repository = RegistrationRepositoryImpl(
        remoteDataSource: remote,
        tokenStorage: storage,
        networkInfo: _FakeNetworkInfo(),
      );
    });

    test('a throttled send still lets the flow continue', () async {
      remote.sendError = _dioError(
        429,
        headers: {
          'retry-after': ['60'],
        },
      );

      final result = await repository.sendCode(_contact);
      final message = result.getOrElse(() => '');

      expect(message, contains(DevRegistrationBypass.primaryCode));
      expect(remote.sendCalls, 1);
    });

    test('a duplicate contact is still surfaced', () async {
      remote.sendError = _dioError(409, data: {'is_registered': true});

      final result = await repository.sendCode(_contact);

      expect(result.isLeft(), isTrue);
      result.fold(
        (failure) => expect(failure, isA<DuplicateAccountFailure>()),
        (_) => fail('a duplicate contact must not be bypassed'),
      );
    });

    test('the debug code skips the confirmation request', () async {
      final result = await repository.confirmCode(
        contact: _contact,
        code: '000000',
      );

      expect(
        result.getOrElse(() => throw StateError('expected success')).token,
        DevRegistrationBypass.token,
      );
      expect(remote.confirmCalls, 0);
    });

    test('a real code still reaches the backend', () async {
      remote.verification = const RegistrationVerification(
        message: 'Verified',
        token: 'real-token',
      );

      final result = await repository.confirmCode(
        contact: _contact,
        code: '123456',
      );

      expect(
        result.getOrElse(() => throw StateError('expected success')).token,
        'real-token',
      );
      expect(remote.confirmCalls, 1);
    });

    test(
      'signup with the bypass token stays local and is not persisted',
      () async {
        final result = await repository.signUp(_request);
        final signup = result.getOrElse(
          () => throw StateError('expected success'),
        );

        expect(
          signup.session?.accessToken,
          DevRegistrationBypass.mockAccessToken,
        );
        expect(signup.session?.user.name, 'Amina Yusuf');
        expect(remote.signUpCalls, 0);
        expect(storage.saved, isFalse);
      },
    );
  });
}

const _contact = RegistrationContact(
  channel: RegistrationChannel.phone,
  countryCode: '966',
  phoneNational: '535332003',
  phoneFull: '+966535332003',
);

final _request = RegistrationSignupRequest(
  firstName: 'Amina',
  lastName: 'Yusuf',
  email: 'amina@example.com',
  gender: RegistrationGender.female,
  dateOfBirth: DateTime(1995, 4, 12),
  password: 'password123',
  passwordConfirmation: 'password123',
  verificationToken: DevRegistrationBypass.token,
  consent: const RegistrationConsent(),
  locale: 'ar',
);

DioException _dioError(
  int statusCode, {
  Map<String, List<String>>? headers,
  Map<String, dynamic>? data,
}) {
  final options = RequestOptions(path: '/');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response<Map<String, dynamic>>(
      requestOptions: options,
      statusCode: statusCode,
      headers: headers == null ? null : Headers.fromMap(headers),
      data: data ?? const <String, dynamic>{},
    ),
  );
}

class _FakeRemote implements RegistrationRemoteDataSource {
  Object? sendError;
  RegistrationVerification? verification;
  RegistrationSignupResult? signup;

  int sendCalls = 0;
  int confirmCalls = 0;
  int signUpCalls = 0;

  @override
  Future<RegistrationOptions> fetchOptions() async {
    throw UnimplementedError();
  }

  @override
  Future<String> sendCode(RegistrationContact contact) async {
    sendCalls++;
    final error = sendError;
    if (error != null) throw error;
    return 'sent';
  }

  @override
  Future<RegistrationVerification> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    confirmCalls++;
    final result = verification;
    if (result == null) throw StateError('no verification configured');
    return result;
  }

  @override
  Future<RegistrationSignupResult> signUp(
    RegistrationSignupRequest request,
  ) async {
    signUpCalls++;
    final result = signup;
    if (result == null) throw StateError('no signup configured');
    return result;
  }
}

class _FakeNetworkInfo implements NetworkInfo {
  @override
  Future<bool> get isConnected async => true;

  @override
  Stream<bool> get onConnectivityChanged => const Stream<bool>.empty();
}

class _FakeTokenStorage extends TokenStorage {
  bool saved = false;

  @override
  Future<String?> readAccessToken() async => null;

  @override
  Future<void> saveAccessToken(String token) async {
    saved = true;
  }

  @override
  Future<void> clear() async {}
}
