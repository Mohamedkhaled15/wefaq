import 'package:equatable/equatable.dart';

import '../../domain/entities/interest_member.dart';

sealed class LikesState extends Equatable {
  const LikesState();

  @override
  List<Object?> get props => [];
}

class LikesInitialState extends LikesState {
  const LikesInitialState();
}

class LikesLoadingState extends LikesState {
  const LikesLoadingState();
}

class LikesErrorState extends LikesState {
  const LikesErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class LikesLoadedState extends LikesState {
  const LikesLoadedState({
    this.segment = receivedSegment,
    this.received = const [],
    this.receivedPage = 1,
    this.receivedHasMore = false,
    this.receivedLoadingMore = false,
    this.receivedErrorMessage,
    this.sent = const [],
    this.sentPage = 1,
    this.sentHasMore = false,
    this.sentLoading = false,
    this.sentLoadingMore = false,
    this.sentLoaded = false,
    this.sentErrorMessage,
    this.actingInterestId,
  });

  static const int receivedSegment = 0;
  static const int sentSegment = 1;

  final int segment;

  final List<InterestMember> received;
  final int receivedPage;
  final bool receivedHasMore;
  final bool receivedLoadingMore;
  final String? receivedErrorMessage;

  final List<InterestMember> sent;
  final int sentPage;
  final bool sentHasMore;
  final bool sentLoading;
  final bool sentLoadingMore;
  final bool sentLoaded;
  final String? sentErrorMessage;

  final int? actingInterestId;

  LikesLoadedState copyWith({
    int? segment,
    List<InterestMember>? received,
    int? receivedPage,
    bool? receivedHasMore,
    bool? receivedLoadingMore,
    String? receivedErrorMessage,
    bool clearReceivedError = false,
    List<InterestMember>? sent,
    int? sentPage,
    bool? sentHasMore,
    bool? sentLoading,
    bool? sentLoadingMore,
    bool? sentLoaded,
    String? sentErrorMessage,
    bool clearSentError = false,
    int? actingInterestId,
    bool clearActingInterestId = false,
  }) {
    return LikesLoadedState(
      segment: segment ?? this.segment,
      received: received ?? this.received,
      receivedPage: receivedPage ?? this.receivedPage,
      receivedHasMore: receivedHasMore ?? this.receivedHasMore,
      receivedLoadingMore: receivedLoadingMore ?? this.receivedLoadingMore,
      receivedErrorMessage:
          clearReceivedError
              ? null
              : (receivedErrorMessage ?? this.receivedErrorMessage),
      sent: sent ?? this.sent,
      sentPage: sentPage ?? this.sentPage,
      sentHasMore: sentHasMore ?? this.sentHasMore,
      sentLoading: sentLoading ?? this.sentLoading,
      sentLoadingMore: sentLoadingMore ?? this.sentLoadingMore,
      sentLoaded: sentLoaded ?? this.sentLoaded,
      sentErrorMessage:
          clearSentError ? null : (sentErrorMessage ?? this.sentErrorMessage),
      actingInterestId:
          clearActingInterestId
              ? null
              : (actingInterestId ?? this.actingInterestId),
    );
  }

  @override
  List<Object?> get props => [
    segment,
    received,
    receivedPage,
    receivedHasMore,
    receivedLoadingMore,
    receivedErrorMessage,
    sent,
    sentPage,
    sentHasMore,
    sentLoading,
    sentLoadingMore,
    sentLoaded,
    sentErrorMessage,
    actingInterestId,
  ];
}
