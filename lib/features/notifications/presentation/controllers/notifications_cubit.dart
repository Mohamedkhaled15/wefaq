import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_notification.dart';
import '../../domain/usecases/get_notifications_usecase.dart';
import '../../domain/usecases/mark_all_notifications_read_usecase.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkAllNotificationsReadUseCase markAllNotificationsReadUseCase,
  }) : _getNotifications = getNotificationsUseCase,
       _markAllNotificationsRead = markAllNotificationsReadUseCase,
       super(const NotificationsInitialState());

  final GetNotificationsUseCase _getNotifications;
  final MarkAllNotificationsReadUseCase _markAllNotificationsRead;

  /// Invalidates responses that arrive after a newer request.
  int _requestId = 0;

  Future<void> loadFirstPage() async {
    if (isClosed) return;

    final requestId = ++_requestId;
    emit(NotificationsLoadingState());

    final result = await _getNotifications(const NotificationsParams(page: 1));
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(NotificationsErrorState(failure.message)),
      (response) => emit(
        NotificationsLoadedState(
          items: response.items,
          page: response.currentPage,
          hasMore: response.hasMore,
        ),
      ),
    );
  }

  Future<void> refresh() => loadFirstPage();

  Future<void> loadNextPage() async {
    final current = state;
    if (current is! NotificationsLoadedState ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    emit(current.copyWith(isLoadingMore: true, clearPaginationError: true));

    final result = await _getNotifications(
      NotificationsParams(page: current.page + 1),
    );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) {
        final latest = state;
        if (latest is NotificationsLoadedState) {
          emit(
            latest.copyWith(
              isLoadingMore: false,
              paginationErrorMessage: failure.message,
            ),
          );
        }
      },
      (response) {
        final latest = state;
        if (latest is! NotificationsLoadedState) return;
        emit(
          latest.copyWith(
            items: _merge(latest.items, response.items),
            page: response.currentPage,
            hasMore: response.hasMore,
            isLoadingMore: false,
            clearPaginationError: true,
          ),
        );
      },
    );
  }

  /// Marks every notification as read.
  ///
  /// Returns the failure message, or `null` when the action succeeded, so the
  /// page can surface it through a toast without losing the loaded list.
  Future<String?> markAllAsRead() async {
    final current = state;
    if (current is! NotificationsLoadedState ||
        current.isMarkingAllRead ||
        !current.hasUnread) {
      return null;
    }

    emit(current.copyWith(isMarkingAllRead: true));

    final result = await _markAllNotificationsRead();
    if (isClosed) return null;

    return result.fold(
      (failure) {
        final latest = state;
        if (latest is NotificationsLoadedState) {
          emit(latest.copyWith(isMarkingAllRead: false));
        }
        return failure.message;
      },
      (_) {
        final latest = state;
        if (latest is NotificationsLoadedState) {
          emit(
            latest.copyWith(
              isMarkingAllRead: false,
              items:
                  latest.items
                      .map(
                        (item) =>
                            item.isRead ? item : item.copyWith(isRead: true),
                      )
                      .toList(),
            ),
          );
        }
        return null;
      },
    );
  }

  List<AppNotification> _merge(
    List<AppNotification> existing,
    List<AppNotification> incoming,
  ) {
    final seen = existing.map((item) => item.id).toSet();
    return [...existing, ...incoming.where((item) => seen.add(item.id))];
  }
}
