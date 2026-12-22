import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/account_entities.dart';
import '../../domain/repositories/account_repository.dart';

sealed class InvoicesState extends Equatable {
  const InvoicesState();

  @override
  List<Object?> get props => [];
}

class InvoicesInitialState extends InvoicesState {
  const InvoicesInitialState();
}

class InvoicesLoadingState extends InvoicesState {
  const InvoicesLoadingState();
}

class InvoicesErrorState extends InvoicesState {
  const InvoicesErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class InvoicesLoadedState extends InvoicesState {
  const InvoicesLoadedState({
    required this.items,
    required this.currentPage,
    required this.hasMore,
    this.isLoadingMore = false,
    this.paginationError,
  });

  final List<PackageInvoice> items;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? paginationError;

  InvoicesLoadedState copyWith({
    List<PackageInvoice>? items,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    String? paginationError,
    bool clearPaginationError = false,
  }) {
    return InvoicesLoadedState(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      paginationError:
          clearPaginationError
              ? null
              : (paginationError ?? this.paginationError),
    );
  }

  @override
  List<Object?> get props => [
    items,
    currentPage,
    hasMore,
    isLoadingMore,
    paginationError,
  ];
}

class InvoicesCubit extends Cubit<InvoicesState> {
  InvoicesCubit({required AccountRepository repository})
    : _repository = repository,
      super(const InvoicesInitialState());

  final AccountRepository _repository;

  Future<void> loadFirstPage() async {
    if (isClosed) return;
    emit(const InvoicesLoadingState());

    final result = await _repository.fetchInvoices(page: 1);
    if (isClosed) return;

    result.fold(
      (failure) => emit(InvoicesErrorState(failure.message)),
      (response) => emit(
        InvoicesLoadedState(
          items: response.items,
          currentPage: response.currentPage,
          hasMore: response.hasMore,
        ),
      ),
    );
  }

  Future<String?> refresh() async {
    if (isClosed) return null;
    final result = await _repository.fetchInvoices(page: 1);
    if (isClosed) return null;

    return result.fold((failure) => failure.message, (response) {
      emit(
        InvoicesLoadedState(
          items: response.items,
          currentPage: response.currentPage,
          hasMore: response.hasMore,
        ),
      );
      return null;
    });
  }

  Future<void> loadNextPage() async {
    if (isClosed) return;
    final current = state;
    if (current is! InvoicesLoadedState ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true, clearPaginationError: true));
    final result = await _repository.fetchInvoices(
      page: current.currentPage + 1,
    );
    if (isClosed) return;

    final latest = state;
    if (latest is! InvoicesLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(isLoadingMore: false, paginationError: failure.message),
      ),
      (response) {
        final seen = latest.items.map((e) => e.id).toSet();
        emit(
          latest.copyWith(
            items: [
              ...latest.items,
              ...response.items.where((e) => seen.add(e.id)),
            ],
            currentPage: response.currentPage,
            hasMore: response.hasMore,
            isLoadingMore: false,
            clearPaginationError: true,
          ),
        );
      },
    );
  }
}
