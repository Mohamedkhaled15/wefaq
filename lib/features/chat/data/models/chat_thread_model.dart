import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/chat_thread.dart';

class ChatThreadModel extends ChatThread {
  const ChatThreadModel({
    required super.id,
    required super.memberId,
    required super.memberName,
    super.memberPhoto,
    super.lastMessage,
    super.lastMessageLabel,
    super.lastMessageAt,
    super.unreadCount,
    super.isOnline,
    super.isBlocked,
    super.packageName,
    super.packageImage,
  });

  factory ChatThreadModel.fromJson(Map<String, dynamic> json) {
    final package = json.getMap(['member_package', 'memberPackage', 'package']);
    final rawActive = json['active'];
    final blockedByUser = json['blocked_by_user'];

    return ChatThreadModel(
      id: json.getInt(['id', 'chat_id', 'chat_thread_id', 'thread_id']),
      memberId: json.getInt(['user_id', 'member_id', 'userId']),
      memberName: json.getString([
        'member_name',
        'name',
        'memberName',
        'full_name',
      ]),
      memberPhoto: json.getString([
        'member_photo',
        'photo',
        'image',
        'avatar',
        'profile_photo',
      ]),
      lastMessage: json.getString(['last_message', 'lastMessage', 'message']),
      lastMessageLabel: json.getString([
        'last_message_time',
        'lastMessageTime',
        'time',
      ]),
      lastMessageAt: json.getNullableDateTime([
        'last_message_time',
        'lastMessageTime',
        'updated_at',
      ]),
      unreadCount: json.getInt([
        'unseen_message_count',
        'unread_count',
        'unreadCount',
        'unseen_count',
      ]),
      isOnline:
          rawActive is bool
              ? rawActive
              : json.getBool([
                'active',
                'is_online',
                'online',
              ], defaultValue: false),
      isBlocked:
          blockedByUser is bool
              ? blockedByUser
              : blockedByUser is num
              ? blockedByUser != 0
              : false,
      packageName: package?.getString(['name', 'package_name']) ?? '',
      packageImage:
          package?.getString(['image', 'icon', 'package_image']) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': memberId,
      'member_name': memberName,
      'member_photo': memberPhoto,
      'last_message': lastMessage,
      'last_message_time': lastMessageLabel,
      'unseen_message_count': unreadCount,
      'active': isOnline,
      'blocked_by_user': isBlocked,
      'member_package': {'name': packageName, 'image': packageImage},
    };
  }

  ChatThread toEntity() => ChatThread(
    id: id,
    memberId: memberId,
    memberName: memberName,
    memberPhoto: memberPhoto,
    lastMessage: lastMessage,
    lastMessageLabel: lastMessageLabel,
    lastMessageAt: lastMessageAt,
    unreadCount: unreadCount,
    isOnline: isOnline,
    isBlocked: isBlocked,
    packageName: packageName,
    packageImage: packageImage,
  );

  factory ChatThreadModel.demo({int index = 0}) {
    return ChatThreadModel(
      id: 900 + index,
      memberId: 100 + index,
      memberName: 'Member ${index + 1}',
      memberPhoto: 'https://i.pravatar.cc/200?img=${index + 11}',
      lastMessage: 'Hello, nice to meet you.',
      lastMessageLabel: '',
      lastMessageAt: DateTime.now().subtract(Duration(minutes: 5 + index * 7)),
      unreadCount: index % 3 == 0 ? 0 : index,
      isOnline: index.isEven,
      packageName: index.isEven ? 'Premium' : 'Free',
      packageImage: '',
    );
  }

  static List<ChatThreadModel> demoList([int count = 6]) {
    return List.generate(count, (index) => ChatThreadModel.demo(index: index));
  }
}
