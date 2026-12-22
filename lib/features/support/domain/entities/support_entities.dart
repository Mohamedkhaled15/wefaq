import 'package:equatable/equatable.dart';

class SupportCategory extends Equatable {
  const SupportCategory({required this.id, required this.name});

  final int id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

class SupportReply extends Equatable {
  const SupportReply({
    required this.reply,
    this.userImage = '',
    this.attachment = '',
    this.createdAt,
  });

  final String reply;
  final String userImage;
  final String attachment;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [reply, userImage, attachment, createdAt];
}

class SupportTicket extends Equatable {
  const SupportTicket({
    required this.id,
    this.ticketId = '',
    this.status = 0,
    this.subject = '',
    this.description = '',
    this.categoryName = '',
    this.createdAt,
    this.replies = const [],
  });

  final int id;
  final String ticketId;
  final int status;
  final String subject;
  final String description;
  final String categoryName;
  final DateTime? createdAt;
  final List<SupportReply> replies;

  bool get isSolved => status == 1;

  @override
  List<Object?> get props => [
    id,
    ticketId,
    status,
    subject,
    description,
    categoryName,
    createdAt,
    replies,
  ];
}
