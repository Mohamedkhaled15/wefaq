import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required SignInUseCase signInUseCase,
    required SignOutUseCase signOutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
    required TokenStorage tokenStorage,
  }) : _signInUseCase = signInUseCase,
       _signOutUseCase = signOutUseCase,
       _getCurrentUserUseCase = getCurrentUserUseCase,
       _tokenStorage = tokenStorage,
       super(const AuthInitialState());

  final SignInUseCase _signInUseCase;
  final SignOutUseCase _signOutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final TokenStorage _tokenStorage;

  AuthUser? _lastUser;

  bool get isAuthenticated => state is AuthAuthenticatedState;

  /// Restores the session from the stored token. Safe to call once at startup.
  Future<void> restoreSession() async {
    if (isClosed) return;
    emit(const AuthCheckingState());

    final token = await _tokenStorage.readAccessToken();
    if (token == null || token.isEmpty) {
      if (!isClosed) emit(const AuthUnauthenticatedState());
      return;
    }

    final result = await _getCurrentUserUseCase();
    if (isClosed) return;

    result.fold(
      (failure) {
        _lastUser = null;
        emit(const AuthUnauthenticatedState());
      },
      (user) {
        _lastUser = user;
        emit(AuthAuthenticatedState(user));
      },
    );
  }

  Future<bool> signIn({
    required String emailOrPhone,
    required String password,
  }) async {
    if (isClosed) return false;
    emit(const AuthSubmittingState());

    final result = await _signInUseCase(
      SignInParams(emailOrPhone: emailOrPhone, password: password),
    );
    if (isClosed) return false;

    return result.fold(
      (failure) {
        emit(AuthErrorState(failure.message));
        return false;
      },
      (session) {
        _lastUser = session.user;
        emit(AuthAuthenticatedState(session.user));
        return true;
      },
    );
  }

  Future<void> signOut() async {
    if (isClosed) return;
    emit(const AuthSubmittingState());
    await _signOutUseCase();
    if (isClosed) return;
    _lastUser = null;
    emit(const AuthUnauthenticatedState());
  }

  /// Clears an error without losing the previous session snapshot.
  void clearError() {
    if (isClosed) return;
    final user = _lastUser;
    emit(
      user == null
          ? const AuthUnauthenticatedState()
          : AuthAuthenticatedState(user),
    );
  }
}
