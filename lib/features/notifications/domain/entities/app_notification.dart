import 'package:equatable/equatable.dart';

/// Pure domain representation of a single member notification.
class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.type,
    this.actorId = 0,
    this.photo = '',
    this.message = '',
    this.timeLabel = '',
    this.isRead = false,
    this.isChecked = false,
  });

  final String id;

  /// Backend notification type, e.g. `express_interest`.
  final String type;

  /// Member who triggered the notification.
  final int actorId;

  final String photo;
  final String message;

  /// Human-readable relative time supplied by the backend.
  final String timeLabel;

  final bool isRead;
  final bool isChecked;

  AppNotification copyWith({bool? isRead, bool? isChecked}) {
    return AppNotification(
      id: id,
      type: type,
      actorId: actorId,
      photo: photo,
      message: message,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
      isChecked: isChecked ?? this.isChecked,
    );
  }

  @override
  List<Object?> get props => [
    id,
    type,
    actorId,
    photo,
    message,
    timeLabel,
    isRead,
    isChecked,
  ];
}
