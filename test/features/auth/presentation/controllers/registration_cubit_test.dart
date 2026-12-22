import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/errors/failures.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_channel.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_contact.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_verification.dart';
import 'package:wesall_app/features/auth/domain/usecases/confirm_registration_code_usecase.dart';
import 'package:wesall_app/features/auth/domain/usecases/send_registration_code_usecase.dart';
import 'package:wesall_app/features/auth/presentation/controllers/registration_cubit.dart';
import 'package:wesall_app/features/auth/presentation/controllers/registration_state.dart';

void main() {
  const contact = RegistrationContact(
    channel: RegistrationChannel.email,
    email: 'person@example.com',
  );

  test(
    'rate-limited code request continues to OTP without claiming success',
    () async {
      final cubit = RegistrationCubit(
        sendRegistrationCode: _SendRegistrationCodeUseCase(
          const Left(
            ServerFailure(statusCode: 429, localMessage: 'Too many requests'),
          ),
        ),
        confirmRegistrationCode: _ConfirmRegistrationCodeUseCase(),
      );
      addTearDown(cubit.close);

      final result = await cubit.sendCode(contact);

      expect(result, RegistrationCodeSendResult.rateLimited);
      expect(cubit.state, isA<RegistrationRateLimitedState>());
    },
  );

  test('other send failures do not continue to OTP', () async {
    final cubit = RegistrationCubit(
      sendRegistrationCode: _SendRegistrationCodeUseCase(
        const Left(
          ServerFailure(statusCode: 500, localMessage: 'Server error'),
        ),
      ),
      confirmRegistrationCode: _ConfirmRegistrationCodeUseCase(),
    );
    addTearDown(cubit.close);

    final result = await cubit.sendCode(contact);

    expect(result, RegistrationCodeSendResult.failed);
    expect(cubit.state, isA<RegistrationErrorState>());
  });
}

class _SendRegistrationCodeUseCase implements SendRegistrationCodeUseCase {
  const _SendRegistrationCodeUseCase(this.result);

  final Either<Failure, String> result;

  @override
  Future<Either<Failure, String>> call(RegistrationContact contact) async =>
      result;
}

class _ConfirmRegistrationCodeUseCase
    implements ConfirmRegistrationCodeUseCase {
  @override
  Future<Either<Failure, RegistrationVerification>> call({
    required RegistrationContact contact,
    required String code,
  }) async => const Right(
    RegistrationVerification(verificationToken: 'verification-token'),
  );
}
