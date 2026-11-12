import 'package:equatable/equatable.dart';

import '../../data/models/chat_thread_model.dart';
import '../../domain/entities/chat_thread.dart';

/// Distinct states for the member inbox.
sealed class ChatListState extends Equatable {
  const ChatListState();

  @override
  List<Object?> get props => [];
}

class ChatListInitialState extends ChatListState {
  const ChatListInitialState();
}

/// First load is in flight and feeds the shimmer layout.
class ChatListLoadingState extends ChatListState {
  ChatListLoadingState({List<ChatThread>? demoItems})
    : demoItems =
          demoItems ??
          ChatThreadModel.demoList().map((model) => model.toEntity()).toList();

  final List<ChatThread> demoItems;

  @override
  List<Object?> get props => [demoItems];
}

class ChatListLoadedState extends ChatListState {
  const ChatListLoadedState({required this.items, this.isRefreshing = false});

  final List<ChatThread> items;

  /// A background refresh (poll or pull-to-refresh) is in flight.
  final bool isRefreshing;

  int get totalUnread =>
      items.fold(0, (total, thread) => total + thread.unreadCount);

  ChatListLoadedState copyWith({List<ChatThread>? items, bool? isRefreshing}) {
    return ChatListLoadedState(
      items: items ?? this.items,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object?> get props => [items, isRefreshing];
}

class ChatListErrorState extends ChatListState {
  const ChatListErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
