import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

class NotificationsParams extends Equatable {
  const NotificationsParams({this.page = 1});

  final int page;

  @override
  List<Object?> get props => [page];
}

class GetNotificationsUseCase
    implements
        UseCase<PaginatedResponse<AppNotification>, NotificationsParams> {
  const GetNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, PaginatedResponse<AppNotification>>> call(
    NotificationsParams params,
  ) {
    return _repository.fetchNotifications(page: params.page);
  }
}
