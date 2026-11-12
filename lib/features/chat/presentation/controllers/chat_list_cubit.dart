import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_chat_threads_usecase.dart';
import 'chat_list_state.dart';

class ChatListCubit extends Cubit<ChatListState> {
  ChatListCubit({required GetChatThreadsUseCase getChatThreads})
    : _getChatThreads = getChatThreads,
      super(const ChatListInitialState());

  final GetChatThreadsUseCase _getChatThreads;

  /// Invalidates responses that arrive after a newer request.
  int _requestId = 0;

  Future<void> load() async {
    if (isClosed) return;

    final requestId = ++_requestId;
    emit(ChatListLoadingState());

    final result = await _getChatThreads();
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(ChatListErrorState(failure.message)),
      (threads) => emit(ChatListLoadedState(items: threads)),
    );
  }

  /// Pull-to-refresh.
  ///
  /// Returns the failure message, or `null` when the refresh succeeded, so the
  /// page can show a toast without dropping the already loaded conversations.
  Future<String?> refresh() async {
    if (isClosed) return null;

    final current = state;
    if (current is! ChatListLoadedState) {
      await load();
      final latest = state;
      return latest is ChatListErrorState ? latest.message : null;
    }

    final requestId = ++_requestId;
    emit(current.copyWith(isRefreshing: true));

    final result = await _getChatThreads();
    if (isClosed || requestId != _requestId) return null;

    return result.fold(
      (failure) {
        final latest = state;
        if (latest is ChatListLoadedState) {
          emit(latest.copyWith(isRefreshing: false));
        }
        return failure.message;
      },
      (threads) {
        emit(ChatListLoadedState(items: threads));
        return null;
      },
    );
  }

  /// Silent background sync used by the inbox polling timer.
  Future<void> poll() async {
    if (isClosed) return;

    final current = state;
    if (current is! ChatListLoadedState) return;

    final requestId = ++_requestId;
    final result = await _getChatThreads();
    if (isClosed || requestId != _requestId) return;

    result.fold((_) {
      // Keep the visible conversations on a failed background sync.
    }, (threads) => emit(ChatListLoadedState(items: threads)));
  }
}
