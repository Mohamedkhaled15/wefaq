import 'package:equatable/equatable.dart';

import '../../data/models/app_notification_model.dart';
import '../../domain/entities/app_notification.dart';

/// Distinct states for the notifications feed.
sealed class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

class NotificationsInitialState extends NotificationsState {
  const NotificationsInitialState();
}

/// First page (or pull-to-refresh) is in flight.
class NotificationsLoadingState extends NotificationsState {
  NotificationsLoadingState({List<AppNotification>? demoItems})
    : demoItems =
          demoItems ??
          AppNotificationModel.demoList()
              .map((model) => model.toEntity())
              .toList();

  /// Demo data that feeds the shimmer layout without changing its shape.
  final List<AppNotification> demoItems;

  @override
  List<Object?> get props => [demoItems];
}

class NotificationsLoadedState extends NotificationsState {
  const NotificationsLoadedState({
    required this.items,
    this.page = 1,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.paginationErrorMessage,
    this.isMarkingAllRead = false,
  });

  final List<AppNotification> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final String? paginationErrorMessage;
  final bool isMarkingAllRead;

  int get unreadCount => items.where((item) => !item.isRead).length;

  bool get hasUnread => unreadCount > 0;

  NotificationsLoadedState copyWith({
    List<AppNotification>? items,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    String? paginationErrorMessage,
    bool clearPaginationError = false,
    bool? isMarkingAllRead,
  }) {
    return NotificationsLoadedState(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      paginationErrorMessage:
          clearPaginationError
              ? null
              : (paginationErrorMessage ?? this.paginationErrorMessage),
      isMarkingAllRead: isMarkingAllRead ?? this.isMarkingAllRead,
    );
  }

  @override
  List<Object?> get props => [
    items,
    page,
    hasMore,
    isLoadingMore,
    paginationErrorMessage,
    isMarkingAllRead,
  ];
}

class NotificationsErrorState extends NotificationsState {
  const NotificationsErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
