import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/app_notification.dart';

class AppNotificationModel extends AppNotification {
  const AppNotificationModel({
    required super.id,
    required super.type,
    super.actorId,
    super.photo,
    super.message,
    super.timeLabel,
    super.isRead,
    super.isChecked,
  });

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) {
    final readAt = json.getNullableString([
      'read_at',
      'readAt',
      'read',
      'seen_at',
    ]);

    return AppNotificationModel(
      id: json.getString(['notification_id', 'id', 'notificationId']),
      type: json.getString(['type', 'notification_type']),
      actorId: json.getInt(['notify_by', 'notifyBy', 'actor_id', 'user_id']),
      photo: json.getString(['photo', 'image', 'avatar', 'profile_photo']),
      message: json.getString(['message', 'body', 'text', 'content']),
      timeLabel: json.getString(['time', 'created_at', 'createdAt', 'date']),
      isRead: _resolveRead(readAt),
      isChecked: json.getBool(['check', 'checked'], defaultValue: false),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notification_id': id,
      'type': type,
      'notify_by': actorId,
      'photo': photo,
      'message': message,
      'time': timeLabel,
      'read_at': isRead ? 'read' : null,
      'check': isChecked,
    };
  }

  AppNotification toEntity() => AppNotification(
    id: id,
    type: type,
    actorId: actorId,
    photo: photo,
    message: message,
    timeLabel: timeLabel,
    isRead: isRead,
    isChecked: isChecked,
  );

  /// The backend uses the literal `read` marker, but accepts ISO timestamps
  /// and null (unread) as well.
  static bool _resolveRead(String? readAt) {
    if (readAt == null) return false;
    final normalized = readAt.toLowerCase().trim();
    if (normalized.isEmpty || normalized == 'unread' || normalized == '0') {
      return false;
    }
    if (normalized == 'read' || normalized == '1' || normalized == 'true') {
      return true;
    }
    return DateTime.tryParse(readAt) != null;
  }

  factory AppNotificationModel.demo({int index = 0}) {
    const types = [
      'express_interest',
      'accept_interest',
      'profile_picture_view',
      'gallery_image_view',
    ];
    return AppNotificationModel(
      id: 'demo_$index',
      type: types[index % types.length],
      actorId: 100 + index,
      photo: 'https://i.pravatar.cc/200?img=${index + 1}',
      message: 'أرسل لك إعجاباً ويرغب في التعرف عليك',
      timeLabel: index.isEven ? 'منذ ساعة' : 'منذ 5 ساعات',
      isRead: index.isOdd,
    );
  }

  static List<AppNotificationModel> demoList([int count = 6]) {
    return List.generate(
      count,
      (index) => AppNotificationModel.demo(index: index),
    );
  }
}
