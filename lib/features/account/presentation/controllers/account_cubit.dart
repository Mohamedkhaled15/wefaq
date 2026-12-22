import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/account_entities.dart';
import '../../domain/repositories/account_repository.dart';

sealed class AccountState extends Equatable {
  const AccountState();

  @override
  List<Object?> get props => [];
}

class AccountInitialState extends AccountState {
  const AccountInitialState();
}

class AccountLoadingState extends AccountState {
  const AccountLoadingState();
}

class AccountErrorState extends AccountState {
  const AccountErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class AccountLoadedState extends AccountState {
  const AccountLoadedState(this.dashboard);

  final AccountDashboard dashboard;

  @override
  List<Object?> get props => [dashboard];
}

class AccountCubit extends Cubit<AccountState> {
  AccountCubit({required AccountRepository repository})
    : _repository = repository,
      super(const AccountInitialState());

  final AccountRepository _repository;

  Future<void> load() async {
    if (isClosed) return;
    emit(const AccountLoadingState());

    final result = await _repository.fetchDashboard();
    if (isClosed) return;

    result.fold(
      (failure) => emit(AccountErrorState(failure.message)),
      (dashboard) => emit(AccountLoadedState(dashboard)),
    );
  }

  Future<String?> refresh() async {
    if (isClosed) return null;
    final result = await _repository.fetchDashboard();
    if (isClosed) return null;

    return result.fold((failure) => failure.message, (dashboard) {
      emit(AccountLoadedState(dashboard));
      return null;
    });
  }
}
