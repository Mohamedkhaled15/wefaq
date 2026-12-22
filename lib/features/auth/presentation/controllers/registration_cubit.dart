import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_verification.dart';
import '../../domain/usecases/confirm_registration_code_usecase.dart';
import '../../domain/usecases/send_registration_code_usecase.dart';
import 'registration_state.dart';

/// Drives both the contact screen and the OTP screen.
class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit({
    required SendRegistrationCodeUseCase sendRegistrationCode,
    required ConfirmRegistrationCodeUseCase confirmRegistrationCode,
  }) : _sendRegistrationCode = sendRegistrationCode,
       _confirmRegistrationCode = confirmRegistrationCode,
       super(const RegistrationInitialState());

  final SendRegistrationCodeUseCase _sendRegistrationCode;
  final ConfirmRegistrationCodeUseCase _confirmRegistrationCode;

  Future<RegistrationCodeSendResult> sendCode(
    RegistrationContact contact,
  ) async {
    if (isClosed || state is RegistrationSubmittingState) {
      return RegistrationCodeSendResult.failed;
    }
    emit(const RegistrationSubmittingState());

    final result = await _sendRegistrationCode(contact);
    if (isClosed) return RegistrationCodeSendResult.failed;

    return result.fold(
      (failure) {
        if (failure.statusCode == 429) {
          emit(RegistrationRateLimitedState(failure.message));
          return RegistrationCodeSendResult.rateLimited;
        }
        emit(RegistrationErrorState(failure.message));
        return RegistrationCodeSendResult.failed;
      },
      (message) {
        emit(RegistrationCodeSentState(message));
        return RegistrationCodeSendResult.sent;
      },
    );
  }

  Future<RegistrationVerification?> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    if (isClosed || state is RegistrationSubmittingState) return null;
    emit(const RegistrationSubmittingState());

    final result = await _confirmRegistrationCode(contact: contact, code: code);
    if (isClosed) return null;

    return result.fold(
      (failure) {
        emit(RegistrationErrorState(failure.message));
        return null;
      },
      (verification) {
        emit(RegistrationVerifiedState(verification));
        return verification;
      },
    );
  }

  void clearError() {
    if (isClosed) return;
    emit(const RegistrationInitialState());
  }
}
