import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/errors/failures.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_channel.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_contact.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_gender.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_options.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_signup_request.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_signup_result.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_verification.dart';
import 'package:wesall_app/features/auth/domain/repositories/registration_repository.dart';
import 'package:wesall_app/features/auth/domain/usecases/confirm_registration_code_usecase.dart';
import 'package:wesall_app/features/auth/domain/usecases/send_registration_code_usecase.dart';
import 'package:wesall_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:wesall_app/features/auth/presentation/controllers/registration_cubit.dart';
import 'package:wesall_app/features/auth/presentation/controllers/registration_state.dart';
import 'package:wesall_app/features/profile_builder/domain/entities/profile_draft.dart';
import 'package:wesall_app/features/profile_builder/domain/entities/profile_status_info.dart';
import 'package:wesall_app/features/profile_builder/domain/repositories/profile_draft_repository.dart';
import 'package:wesall_app/features/profile_builder/domain/usecases/save_profile_draft_usecase.dart';

void main() {
  late _FakeRegistrationRepository registrationRepository;
  late _FakeProfileDraftRepository draftRepository;
  late RegistrationCubit cubit;

  const contact = RegistrationContact(
    channel: RegistrationChannel.phone,
    countryCode: '966',
    phoneNational: '551234821',
    phoneFull: '+966551234821',
  );

  setUp(() async {
    registrationRepository = _FakeRegistrationRepository();
    draftRepository = _FakeProfileDraftRepository();
    cubit = RegistrationCubit(
      sendRegistrationCode: SendRegistrationCodeUseCase(registrationRepository),
      confirmRegistrationCode: ConfirmRegistrationCodeUseCase(
        registrationRepository,
      ),
      signUp: SignUpUseCase(registrationRepository),
      saveProfileDraft: SaveProfileDraftUseCase(draftRepository),
    );

    expect(await cubit.sendCode(contact), isTrue);
    expect(await cubit.confirmCode(contact: contact, code: '123456'), isTrue);
    cubit.acceptTermsAndPrivacy(
      termsVersion: '1.0',
      privacyVersion: '1.0',
      covenantVersion: '1.0',
    );
    cubit.acceptCovenant();
  });

  tearDown(() => cubit.close());

  Future<bool> submit() => cubit.submitSignUp(
    firstName: ' Ahmad ',
    lastName: 'Ali',
    gender: RegistrationGender.male,
    dateOfBirth: DateTime(1995, 4, 12),
    password: 'password123',
    passwordConfirmation: 'password123',
    onBehalf: 2,
  );

  test(
    'a successful signup prefills the wizard draft with its basics',
    () async {
      expect(await submit(), isTrue);
      expect(cubit.state, isA<RegistrationCompletedState>());

      final saved = draftRepository.saved;
      expect(saved, isNotNull);
      expect(saved!.firstName, 'Ahmad');
      expect(saved.lastName, 'Ali');
      expect(saved.gender, 'male');
      expect(saved.dateOfBirth, '1995-04-12');
      expect(saved.onBehalf, 2);

      // Marital status is not part of signup, so the six-field submit gate
      // stays closed until the member answers it in the wizard.
      expect(saved.hasBasics, isFalse);
    },
  );

  test('a cache failure while prefilling never fails the signup', () async {
    draftRepository.failSave = true;

    expect(await submit(), isTrue);
    expect(cubit.state, isA<RegistrationCompletedState>());
    expect(draftRepository.saved, isNull);
  });

  test('a failed signup leaves the wizard draft untouched', () async {
    registrationRepository.signUpResult = const Left(ServerFailure());

    expect(await submit(), isFalse);
    expect(cubit.state, isA<RegistrationErrorState>());
    expect(draftRepository.saved, isNull);
  });
}

class _FakeRegistrationRepository implements RegistrationRepository {
  Either<Failure, RegistrationSignupResult>? signUpResult;
  RegistrationSignupRequest? lastRequest;

  @override
  Future<Either<Failure, RegistrationOptions>> fetchOptions() async =>
      const Left(NetworkFailure());

  @override
  Future<Either<Failure, String>> sendCode(RegistrationContact contact) async =>
      const Right('sent');

  @override
  Future<Either<Failure, RegistrationVerification>> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async =>
      const Right(RegistrationVerification(message: 'ok', token: 'token-1'));

  @override
  Future<Either<Failure, RegistrationSignupResult>> signUp(
    RegistrationSignupRequest request,
  ) async {
    lastRequest = request;
    return signUpResult ??
        const Right(RegistrationSignupResult(message: 'created'));
  }
}

class _FakeProfileDraftRepository implements ProfileDraftRepository {
  ProfileDraft? saved;
  bool failSave = false;

  @override
  Future<Either<Failure, ProfileDraft?>> loadDraft() async =>
      Right<Failure, ProfileDraft?>(saved);

  @override
  Future<Either<Failure, void>> saveDraft(ProfileDraft draft) async {
    if (failSave) return const Left(CacheFailure());
    saved = draft;
    return const Right(null);
  }

  @override
  Future<Either<Failure, ProfileDraft>> submitForReview(
    ProfileDraft draft,
  ) async => Right<Failure, ProfileDraft>(draft);

  @override
  Future<Either<Failure, ProfileStatusInfo>> fetchStatus() async =>
      const Right(ProfileStatusInfo(rawStatus: 'draft'));
}
