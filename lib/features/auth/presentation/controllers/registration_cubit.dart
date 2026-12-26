import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/error_strings.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/localization/app_language.dart';
import '../../domain/entities/registration_consent.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_gender.dart';
import '../../domain/entities/registration_signup_request.dart';
import '../../domain/entities/registration_verification.dart';
import '../../domain/usecases/confirm_registration_code_usecase.dart';
import '../../domain/usecases/send_registration_code_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../../profile_builder/domain/entities/profile_draft.dart';
import '../../../profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import 'registration_state.dart';

/// Drives the whole Phase 1 registration flow: contact verification, consent,
/// covenant and the final `POST /signup` request.
///
/// The single-use `verification_token` and the consent record stay inside the
/// cubit so the member can move between the screens without losing them.
class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit({
    required SendRegistrationCodeUseCase sendRegistrationCode,
    required ConfirmRegistrationCodeUseCase confirmRegistrationCode,
    required SignUpUseCase signUp,
    required SaveProfileDraftUseCase saveProfileDraft,
  }) : _sendRegistrationCode = sendRegistrationCode,
       _confirmRegistrationCode = confirmRegistrationCode,
       _signUp = signUp,
       _saveProfileDraft = saveProfileDraft,
       super(const RegistrationInitialState());

  final SendRegistrationCodeUseCase _sendRegistrationCode;
  final ConfirmRegistrationCodeUseCase _confirmRegistrationCode;
  final SignUpUseCase _signUp;
  final SaveProfileDraftUseCase _saveProfileDraft;

  RegistrationContact? _contact;
  RegistrationVerification? _verification;
  RegistrationConsent _consent = const RegistrationConsent();

  RegistrationContact? get contact => _contact;

  RegistrationVerification? get verification => _verification;

  RegistrationConsent get consent => _consent;

  Future<bool> sendCode(RegistrationContact contact) async {
    if (isClosed || state is RegistrationSubmittingState) return false;
    emit(const RegistrationSubmittingState());

    final result = await _sendRegistrationCode(contact);
    if (isClosed) return false;

    return result.fold(
      (failure) {
        _emitFailure(failure);
        return false;
      },
      (message) {
        if (_contact != null && _contact != contact) {
          // A different contact invalidates the previous confirmation.
          _verification = null;
        }
        _contact = contact;
        emit(RegistrationCodeSentState(message));
        return true;
      },
    );
  }

  Future<bool> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    if (isClosed || state is RegistrationSubmittingState) return false;
    emit(const RegistrationSubmittingState());

    final result = await _confirmRegistrationCode(contact: contact, code: code);
    if (isClosed) return false;

    return result.fold(
      (failure) {
        _emitFailure(failure);
        return false;
      },
      (verification) {
        _contact = contact;
        _verification = verification;

        if (verification.isRegistered) {
          // The global duplicate rule always shows the same message.
          emit(
            RegistrationDuplicateAccountState(ErrorStrings.duplicateAccount),
          );
          return false;
        }

        emit(RegistrationVerifiedState(verification.message));
        return true;
      },
    );
  }

  /// Records the terms + privacy acceptance from the consent screen.
  void acceptTermsAndPrivacy({
    required String termsVersion,
    required String privacyVersion,
    required String covenantVersion,
  }) {
    if (isClosed) return;
    _consent = _consent.copyWith(
      termsAccepted: true,
      privacyAccepted: true,
      termsVersion: termsVersion,
      privacyVersion: privacyVersion,
      covenantVersion: covenantVersion,
    );
  }

  /// Records the covenant acceptance before the account details screen.
  void acceptCovenant() {
    if (isClosed) return;
    _consent = _consent.copyWith(covenantAccepted: true);
  }

  /// Calls `POST /signup` with the verified token and the recorded consent.
  Future<bool> submitSignUp({
    required String firstName,
    required String lastName,
    required RegistrationGender gender,
    required DateTime dateOfBirth,
    required String password,
    required String passwordConfirmation,
    required int onBehalf,
  }) async {
    if (isClosed || state is RegistrationSubmittingState) return false;

    final contact = _contact;
    final verification = _verification;
    if (contact == null || verification == null || !verification.hasToken) {
      emit(RegistrationErrorState(ErrorStrings.verificationRequired));
      return false;
    }
    if (!_consent.isComplete) {
      emit(RegistrationErrorState(ErrorStrings.consentRequired));
      return false;
    }

    emit(const RegistrationSubmittingState());

    final isPhone = contact.isPhone;
    final request = RegistrationSignupRequest(
      firstName: firstName,
      lastName: lastName,
      email: isPhone ? '' : contact.email.trim(),
      phone: isPhone ? contact.phoneNational : '',
      countryCode: isPhone ? contact.countryCode : '',
      gender: gender,
      onBehalf: onBehalf,
      dateOfBirth: dateOfBirth,
      password: password,
      passwordConfirmation: passwordConfirmation,
      verificationToken: verification.token,
      consent: _consent,
      locale: AppLanguage.code,
    );

    final result = await _signUp(request);
    if (isClosed) return false;

    return result.fold(
      (failure) async {
        _emitFailure(failure);
        return false;
      },
      (signup) async {
        // The account exists now: prefill the local wizard draft with the
        // basics collected here so the member does not retype them. Writing a
        // fresh draft also drops any answers left behind by another account on
        // this device. A cache failure must never turn a successful signup
        // into an error.
        await _saveProfileDraft(
          ProfileDraft(
            firstName: request.firstName.trim(),
            lastName: request.lastName.trim(),
            gender: request.gender.apiValue,
            dateOfBirth: request.dateOfBirthIso,
            onBehalf: request.onBehalf,
          ),
        );
        if (isClosed) return false;

        emit(
          RegistrationCompletedState(
            message: signup.message,
            session: signup.session,
          ),
        );
        return true;
      },
    );
  }

  void clearError() {
    if (isClosed) return;
    emit(const RegistrationInitialState());
  }

  void _emitFailure(Failure failure) {
    if (failure is DuplicateAccountFailure) {
      // Keep the global duplicate rule independent of the backend wording.
      emit(RegistrationDuplicateAccountState(ErrorStrings.duplicateAccount));
      return;
    }
    emit(
      RegistrationErrorState(
        failure.message.trim().isEmpty
            ? ErrorStrings.defaultError
            : failure.message,
      ),
    );
  }
}
