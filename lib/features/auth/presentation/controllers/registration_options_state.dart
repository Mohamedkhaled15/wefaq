import 'package:equatable/equatable.dart';

import '../../domain/entities/registration_options.dart';

sealed class RegistrationOptionsState extends Equatable {
  const RegistrationOptionsState();

  @override
  List<Object?> get props => [];
}

class RegistrationOptionsInitialState extends RegistrationOptionsState {
  const RegistrationOptionsInitialState();
}

class RegistrationOptionsLoadingState extends RegistrationOptionsState {
  const RegistrationOptionsLoadingState();
}

class RegistrationOptionsLoadedState extends RegistrationOptionsState {
  const RegistrationOptionsLoadedState(this.options);

  final RegistrationOptions options;

  @override
  List<Object?> get props => [options];
}

class RegistrationOptionsFailureState extends RegistrationOptionsState {
  const RegistrationOptionsFailureState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
