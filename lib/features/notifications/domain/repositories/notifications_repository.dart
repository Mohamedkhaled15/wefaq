import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../entities/app_notification.dart';

abstract interface class NotificationsRepository {
  Future<Either<Failure, PaginatedResponse<AppNotification>>>
  fetchNotifications({required int page});

  Future<Either<Failure, void>> markAllAsRead();
}
