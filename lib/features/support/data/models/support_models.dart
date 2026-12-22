import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/support_entities.dart';

class SupportCategoryModel extends SupportCategory {
  const SupportCategoryModel({required super.id, required super.name});

  factory SupportCategoryModel.fromJson(Map<String, dynamic> json) {
    return SupportCategoryModel(
      id: json.getInt(['id']),
      name: json.getString(['name']),
    );
  }

  SupportCategory toEntity() => SupportCategory(id: id, name: name);
}

class SupportReplyModel extends SupportReply {
  const SupportReplyModel({
    required super.reply,
    super.userImage,
    super.attachment,
    super.createdAt,
  });

  factory SupportReplyModel.fromJson(Map<String, dynamic> json) {
    return SupportReplyModel(
      reply: json.getString(['reply']),
      userImage: json.getString(['replied_user_image']),
      attachment: json.getString(['reply_attachment']),
      createdAt: DateTime.tryParse(json.getString(['created_at'])),
    );
  }

  SupportReply toEntity() => SupportReply(
    reply: reply,
    userImage: userImage,
    attachment: attachment,
    createdAt: createdAt,
  );
}

class SupportTicketModel extends SupportTicket {
  const SupportTicketModel({
    required super.id,
    super.ticketId,
    super.status,
    super.subject,
    super.description,
    super.categoryName,
    super.createdAt,
    super.replies,
  });

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) {
    final replies =
        json
            .getList(['reply'])
            .whereType<Map>()
            .map(
              (item) =>
                  SupportReplyModel.fromJson(Map<String, dynamic>.from(item))
                      .toEntity(),
            )
            .toList();

    return SupportTicketModel(
      id: json.getInt(['id']),
      ticketId: json.getString(['ticket_id']),
      status: json.getInt(['status']),
      subject: json.getString(['subject']),
      description: json.getString(['description']),
      categoryName: json.getString(['support_category_name']),
      createdAt: DateTime.tryParse(json.getString(['created_at'])),
      replies: replies,
    );
  }

  SupportTicket toEntity() => SupportTicket(
    id: id,
    ticketId: ticketId,
    status: status,
    subject: subject,
    description: description,
    categoryName: categoryName,
    createdAt: createdAt,
    replies: replies,
  );
}
