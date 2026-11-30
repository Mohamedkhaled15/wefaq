import 'package:equatable/equatable.dart';

/// Pure domain representation of one conversation in the member inbox.
class ChatThread extends Equatable {
  const ChatThread({
    required this.id,
    required this.memberId,
    required this.memberName,
    this.memberPhoto = '',
    this.lastMessage = '',
    this.lastMessageLabel = '',
    this.lastMessageAt,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isBlocked = false,
    this.packageName = '',
    this.packageImage = '',
  });

  /// Conversation (thread) identifier used by `member/chat-view/{id}`.
  final int id;

  /// The other member in the conversation.
  final int memberId;

  final String memberName;
  final String memberPhoto;

  final String lastMessage;

  /// Backend-provided relative label, e.g. `2 hours ago`.
  final String lastMessageLabel;

  final DateTime? lastMessageAt;

  final int unreadCount;

  /// `active` flag from the backend (online / offline presence).
  final bool isOnline;

  final bool isBlocked;

  final String packageName;
  final String packageImage;

  bool get hasUnread => unreadCount > 0;

  @override
  List<Object?> get props => [
    id,
    memberId,
    memberName,
    memberPhoto,
    lastMessage,
    lastMessageLabel,
    lastMessageAt,
    unreadCount,
    isOnline,
    isBlocked,
    packageName,
    packageImage,
  ];
}
