import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../repositories/discover_repository.dart';

/// Every write action available from the Discover feed and profile detail.
enum DiscoverAction {
  expressInterest,
  addShortlist,
  removeShortlist,
  addToIgnore,
  report,
  requestPhoto,
  requestGallery,
  viewContact,
}

class DiscoverActionParams extends Equatable {
  const DiscoverActionParams({
    required this.action,
    required this.userId,
    this.reason = '',
  });

  final DiscoverAction action;
  final int userId;
  final String reason;

  @override
  List<Object?> get props => [action, userId, reason];
}

class DiscoverActionUseCase
    implements UseCase<String?, DiscoverActionParams> {
  const DiscoverActionUseCase(this._repository);

  final DiscoverRepository _repository;

  @override
  Future<Either<Failure, String?>> call(DiscoverActionParams params) {
    switch (params.action) {
      case DiscoverAction.expressInterest:
        return _repository.expressInterest(params.userId);
      case DiscoverAction.addShortlist:
        return _repository.addToShortlist(params.userId);
      case DiscoverAction.removeShortlist:
        return _repository.removeFromShortlist(params.userId);
      case DiscoverAction.addToIgnore:
        return _repository.addToIgnoreList(params.userId);
      case DiscoverAction.report:
        return _repository.reportMember(
          userId: params.userId,
          reason: params.reason,
        );
      case DiscoverAction.requestPhoto:
        return _repository.requestProfilePictureView(params.userId);
      case DiscoverAction.requestGallery:
        return _repository.requestGalleryView(params.userId);
      case DiscoverAction.viewContact:
        return _repository.requestContactView(params.userId);
    }
  }
}
