import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/registration_contact.dart';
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

  Future<bool> sendCode(RegistrationContact contact) async {
    if (isClosed || state is RegistrationSubmittingState) return false;
    emit(const RegistrationSubmittingState());

    final result = await _sendRegistrationCode(contact);
    if (isClosed) return false;

    return result.fold(
      (failure) {
        emit(RegistrationErrorState(failure.message));
        return false;
      },
      (message) {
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
        emit(RegistrationErrorState(failure.message));
        return false;
      },
      (message) {
        emit(RegistrationVerifiedState(message));
        return true;
      },
    );
  }

  void clearError() {
    if (isClosed) return;
    emit(const RegistrationInitialState());
  }
}
