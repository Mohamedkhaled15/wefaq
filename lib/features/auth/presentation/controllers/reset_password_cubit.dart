import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/password_reset_channel.dart';
import '../../domain/usecases/request_password_reset_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit({
    required RequestPasswordResetUseCase requestPasswordReset,
    required ResetPasswordUseCase resetPassword,
  }) : _requestPasswordReset = requestPasswordReset,
       _resetPassword = resetPassword,
       super(const ResetPasswordInitialState());

  final RequestPasswordResetUseCase _requestPasswordReset;
  final ResetPasswordUseCase _resetPassword;

  Future<bool> submit({
    required PasswordResetChannel channel,
    required String emailOrPhone,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (isClosed || state is ResetPasswordSubmittingState) return false;

    emit(const ResetPasswordSubmittingState());

    final result = await _resetPassword(
      ResetPasswordParams(
        channel: channel,
        emailOrPhone: emailOrPhone,
        code: code,
        password: password,
        passwordConfirmation: passwordConfirmation,
      ),
    );
    if (isClosed) return false;

    return result.fold(
      (failure) {
        emit(ResetPasswordErrorState(failure.message));
        return false;
      },
      (message) {
        emit(ResetPasswordSuccessState(message));
        return true;
      },
    );
  }

  Future<bool> resendCode({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  }) async {
    if (isClosed || state is ResetPasswordCodeSendingState) return false;

    emit(const ResetPasswordCodeSendingState());

    final result = await _requestPasswordReset(
      RequestPasswordResetParams(channel: channel, emailOrPhone: emailOrPhone),
    );
    if (isClosed) return false;

    return result.fold(
      (failure) {
        emit(ResetPasswordErrorState(failure.message));
        return false;
      },
      (message) {
        emit(ResetPasswordCodeSentState(message));
        return true;
      },
    );
  }

  void clearError() {
    if (isClosed) return;
    emit(const ResetPasswordInitialState());
  }
}
