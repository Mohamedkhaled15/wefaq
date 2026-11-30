import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/password_reset_channel.dart';
import '../../domain/usecases/request_password_reset_usecase.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit({
    required RequestPasswordResetUseCase requestPasswordReset,
  }) : _requestPasswordReset = requestPasswordReset,
       super(const ForgotPasswordInitialState());

  final RequestPasswordResetUseCase _requestPasswordReset;

  Future<bool> sendCode({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  }) async {
    if (isClosed || state is ForgotPasswordSubmittingState) return false;

    emit(const ForgotPasswordSubmittingState());

    final result = await _requestPasswordReset(
      RequestPasswordResetParams(channel: channel, emailOrPhone: emailOrPhone),
    );
    if (isClosed) return false;

    return result.fold(
      (failure) {
        emit(ForgotPasswordErrorState(failure.message));
        return false;
      },
      (message) {
        emit(ForgotPasswordCodeSentState(message));
        return true;
      },
    );
  }

  /// Clears an error without discarding the entered form data (kept in the page).
  void clearError() {
    if (isClosed) return;
    emit(const ForgotPasswordInitialState());
  }
}
