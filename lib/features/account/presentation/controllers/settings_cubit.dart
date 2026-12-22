import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/account_entities.dart';
import '../../domain/repositories/account_repository.dart';

class SettingsState extends Equatable {
  const SettingsState({
    this.isBusy = false,
    this.staticPages = const [],
  });

  final bool isBusy;
  final List<StaticPageContent> staticPages;

  SettingsState copyWith({
    bool? isBusy,
    List<StaticPageContent>? staticPages,
  }) {
    return SettingsState(
      isBusy: isBusy ?? this.isBusy,
      staticPages: staticPages ?? this.staticPages,
    );
  }

  @override
  List<Object?> get props => [isBusy, staticPages];
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({required AccountRepository repository})
    : _repository = repository,
      super(const SettingsState());

  final AccountRepository _repository;

  Future<({List<StaticPageContent> pages, String? error})>
  loadStaticPages() async {
    if (state.staticPages.isNotEmpty) {
      return (pages: state.staticPages, error: null);
    }
    if (!isClosed) emit(state.copyWith(isBusy: true));
    final result = await _repository.fetchStaticPages();
    if (isClosed) return (pages: const <StaticPageContent>[], error: null);

    return result.fold(
      (failure) {
        emit(state.copyWith(isBusy: false));
        return (pages: const <StaticPageContent>[], error: failure.message);
      },
      (pages) {
        emit(state.copyWith(isBusy: false, staticPages: pages));
        return (pages: pages, error: null);
      },
    );
  }

  Future<({String? message, String? error})> deactivateAccount() async {
    if (isClosed || state.isBusy) return (message: null, error: null);
    emit(state.copyWith(isBusy: true));
    final result = await _repository.deactivateAccount();
    if (isClosed) return (message: null, error: null);

    emit(state.copyWith(isBusy: false));
    return result.fold(
      (failure) => (message: null, error: failure.message),
      (message) => (message: message, error: null),
    );
  }

  Future<({String? message, String? error})> deleteAccount() async {
    if (isClosed || state.isBusy) return (message: null, error: null);
    emit(state.copyWith(isBusy: true));
    final result = await _repository.deleteAccount();
    if (isClosed) return (message: null, error: null);

    emit(state.copyWith(isBusy: false));
    return result.fold(
      (failure) => (message: null, error: failure.message),
      (message) => (message: message, error: null),
    );
  }
}
