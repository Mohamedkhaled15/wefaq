import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_registration_options_usecase.dart';
import 'registration_options_state.dart';

/// Loads `registration/options` + `countries` once for the auth flow.
class RegistrationOptionsCubit extends Cubit<RegistrationOptionsState> {
  RegistrationOptionsCubit({required GetRegistrationOptionsUseCase getOptions})
    : _getOptions = getOptions,
      super(const RegistrationOptionsInitialState());

  final GetRegistrationOptionsUseCase _getOptions;

  Future<void> load({bool force = false}) async {
    if (isClosed || state is RegistrationOptionsLoadingState) return;
    if (!force && state is RegistrationOptionsLoadedState) return;

    emit(const RegistrationOptionsLoadingState());

    final result = await _getOptions();
    if (isClosed) return;

    result.fold(
      (failure) => emit(RegistrationOptionsFailureState(failure.message)),
      (options) => emit(RegistrationOptionsLoadedState(options)),
    );
  }

  /// Kicks off the first load without blocking the screen build.
  void ensureLoaded() {
    if (state is RegistrationOptionsInitialState) {
      unawaited(load());
    }
  }
}
