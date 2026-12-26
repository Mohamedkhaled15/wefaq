import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_session.dart';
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
  bool _sessionExpired = false;

  bool get isAuthenticated => state is AuthAuthenticatedState;

  /// Whether the last session was ended because the backend rejected the
  /// token (HTTP 401). The splash screen uses this to land on login instead of
  /// the onboarding/landing intro.
  bool get sessionExpired => _sessionExpired;

  /// Restores the session from the stored token. Safe to call once at startup.
  Future<void> restoreSession() async {
    if (isClosed) return;
    _sessionExpired = false;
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
        _sessionExpired = false;
        emit(AuthAuthenticatedState(session.user));
        return true;
      },
    );
  }

  /// Adopts the session returned by `POST /signup`.
  ///
  /// The registration repository has already persisted the access token, so
  /// flipping the auth state is enough for the router to treat the new member
  /// as signed in.
  void adoptSession(AuthSession session) {
    if (isClosed) return;
    _lastUser = session.user;
    _sessionExpired = false;
    emit(AuthAuthenticatedState(session.user));
  }

  Future<void> signOut() async {
    if (isClosed) return;
    emit(const AuthSubmittingState());
    await _signOutUseCase();
    if (isClosed) return;
    _lastUser = null;
    emit(const AuthUnauthenticatedState());
  }

  /// Ends the local session after the backend rejected the token (HTTP 401).
  ///
  /// The interceptor has already deleted the stored token; flipping the state
  /// is what makes GoRouter's redirect return to the login screen. Parallel
  /// 401 responses are ignored once the user is signed out.
  void expireSession() {
    if (isClosed || state is AuthUnauthenticatedState) return;
    _sessionExpired = true;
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
