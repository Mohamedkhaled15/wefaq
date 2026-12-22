import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/support_entities.dart';
import '../../domain/repositories/support_repository.dart';

sealed class SupportState extends Equatable {
  const SupportState();

  @override
  List<Object?> get props => [];
}

class SupportInitialState extends SupportState {
  const SupportInitialState();
}

class SupportLoadingState extends SupportState {
  const SupportLoadingState();
}

class SupportErrorState extends SupportState {
  const SupportErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SupportLoadedState extends SupportState {
  const SupportLoadedState({
    required this.tickets,
    this.categories = const [],
    this.isSubmitting = false,
  });

  final List<SupportTicket> tickets;
  final List<SupportCategory> categories;
  final bool isSubmitting;

  SupportLoadedState copyWith({
    List<SupportTicket>? tickets,
    List<SupportCategory>? categories,
    bool? isSubmitting,
  }) {
    return SupportLoadedState(
      tickets: tickets ?? this.tickets,
      categories: categories ?? this.categories,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [tickets, categories, isSubmitting];
}

class SupportCubit extends Cubit<SupportState> {
  SupportCubit({required SupportRepository repository})
    : _repository = repository,
      super(const SupportInitialState());

  final SupportRepository _repository;

  Future<void> load() async {
    if (isClosed) return;
    emit(const SupportLoadingState());

    final ticketsResult = await _repository.fetchTickets();
    final categoriesResult = await _repository.fetchCategories();
    if (isClosed) return;

    final categories = categoriesResult.fold(
      (_) => const <SupportCategory>[],
      (items) => items,
    );

    ticketsResult.fold(
      (failure) => emit(SupportErrorState(failure.message)),
      (tickets) =>
          emit(SupportLoadedState(tickets: tickets, categories: categories)),
    );
  }

  Future<String?> refresh() async {
    if (isClosed) return null;
    final ticketsResult = await _repository.fetchTickets();
    if (isClosed) return null;

    final latest = state;
    final categories =
        latest is SupportLoadedState
            ? latest.categories
            : const <SupportCategory>[];

    return ticketsResult.fold((failure) => failure.message, (tickets) {
      emit(SupportLoadedState(tickets: tickets, categories: categories));
      return null;
    });
  }

  Future<String?> createTicket({
    required String subject,
    required int categoryId,
    required String description,
  }) async {
    if (isClosed) return null;
    final current = state;
    if (current is SupportLoadedState) {
      emit(current.copyWith(isSubmitting: true));
    }

    final result = await _repository.createTicket(
      subject: subject,
      categoryId: categoryId,
      description: description,
    );
    if (isClosed) return null;

    final failure = result.fold((f) => f.message, (_) => null);
    if (failure != null) {
      final latest = state;
      if (latest is SupportLoadedState) {
        emit(latest.copyWith(isSubmitting: false));
      }
      return failure;
    }

    await refresh();
    return null;
  }

  Future<String?> reply({
    required int ticketId,
    required String replyText,
  }) async {
    if (isClosed) return null;
    final current = state;
    if (current is SupportLoadedState) {
      emit(current.copyWith(isSubmitting: true));
    }

    final result = await _repository.replyToTicket(
      ticketId: ticketId,
      reply: replyText,
    );
    if (isClosed) return null;

    final failure = result.fold((f) => f.message, (_) => null);
    if (failure != null) {
      final latest = state;
      if (latest is SupportLoadedState) {
        emit(latest.copyWith(isSubmitting: false));
      }
      return failure;
    }

    await refresh();
    return null;
  }
}
