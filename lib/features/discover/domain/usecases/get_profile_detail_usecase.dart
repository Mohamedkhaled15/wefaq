import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/public_profile.dart';
import '../repositories/discover_repository.dart';

class ProfileDetailParams extends Equatable {
  const ProfileDetailParams({required this.userId});

  final int userId;

  @override
  List<Object?> get props => [userId];
}

class GetProfileDetailUseCase
    implements UseCase<ProfileDetail, ProfileDetailParams> {
  const GetProfileDetailUseCase(this._repository);

  final DiscoverRepository _repository;

  @override
  Future<Either<Failure, ProfileDetail>> call(ProfileDetailParams params) {
    return _repository.fetchProfileDetail(params.userId);
  }
}
