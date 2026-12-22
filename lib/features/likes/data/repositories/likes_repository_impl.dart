import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/paginated_response.dart';
import '../../domain/entities/interest_member.dart';
import '../../domain/repositories/likes_repository.dart';
import '../datasources/likes_remote_data_source.dart';

class LikesRepositoryImpl implements LikesRepository {
  LikesRepositoryImpl({
    required LikesRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final LikesRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, PaginatedResponse<InterestMember>>>
  fetchInterestRequests({required int page}) {
    return _guard(() async {
      final response = await _remote.fetchInterestRequests(page: page);
      return PaginatedResponse<InterestMember>(
        items: response.items.map((model) => model.toEntity()).toList(),
        currentPage: response.currentPage,
        totalPages: response.totalPages,
        totalItems: response.totalItems,
        hasMore: response.hasMore,
      );
    });
  }

  @override
  Future<Either<Failure, PaginatedResponse<InterestMember>>> fetchMyInterests({
    required int page,
  }) {
    return _guard(() async {
      final response = await _remote.fetchMyInterests(page: page);
      return PaginatedResponse<InterestMember>(
        items: response.items.map((model) => model.toEntity()).toList(),
        currentPage: response.currentPage,
        totalPages: response.totalPages,
        totalItems: response.totalItems,
        hasMore: response.hasMore,
      );
    });
  }

  @override
  Future<Either<Failure, String?>> acceptInterest(int interestId) {
    return _guard(() => _remote.acceptInterest(interestId));
  }

  @override
  Future<Either<Failure, String?>> rejectInterest(int interestId) {
    return _guard(() => _remote.rejectInterest(interestId));
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    if (!await _networkInfo.isConnected) {
      return Left<Failure, T>(const NetworkFailure());
    }
    try {
      return Right<Failure, T>(await action());
    } catch (error) {
      return Left<Failure, T>(ErrorHandler.handle(error));
    }
  }
}
