import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../repositories/notifications_repository.dart';

class MarkAllNotificationsReadUseCase implements NoParamsUseCase<void> {
  const MarkAllNotificationsReadUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, void>> call() => _repository.markAllAsRead();
}
