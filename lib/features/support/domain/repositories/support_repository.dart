import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/support_entities.dart';

abstract interface class SupportRepository {
  /// `GET member/my-tickets`
  Future<Either<Failure, List<SupportTicket>>> fetchTickets();

  /// `GET member/support-ticket/categories`
  Future<Either<Failure, List<SupportCategory>>> fetchCategories();

  /// `POST member/support-ticket/store`
  Future<Either<Failure, String?>> createTicket({
    required String subject,
    required int categoryId,
    required String description,
  });

  /// `POST member/ticket-reply`
  Future<Either<Failure, String?>> replyToTicket({
    required int ticketId,
    required String reply,
  });
}
