import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/paginated_response.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_data_source.dart';
import '../models/app_notification_model.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl({
    required NotificationsRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final NotificationsRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, PaginatedResponse<AppNotification>>>
  fetchNotifications({required int page}) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final response = await _remote.fetchNotifications(page: page);
      return Right(_toEntities(response));
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, void>> markAllAsRead() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      await _remote.markAllAsRead();
      return const Right(null);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  PaginatedResponse<AppNotification> _toEntities(
    PaginatedResponse<AppNotificationModel> response,
  ) {
    return PaginatedResponse<AppNotification>(
      items: response.items.map((model) => model.toEntity()).toList(),
      currentPage: response.currentPage,
      totalPages: response.totalPages,
      totalItems: response.totalItems,
      hasMore: response.hasMore,
    );
  }
}
