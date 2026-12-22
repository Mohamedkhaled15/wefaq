import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../entities/interest_member.dart';

abstract interface class LikesRepository {
  /// `GET member/interest-requests?page=`
  Future<Either<Failure, PaginatedResponse<InterestMember>>>
  fetchInterestRequests({required int page});

  /// `GET member/my-interests?page=`
  Future<Either<Failure, PaginatedResponse<InterestMember>>> fetchMyInterests({
    required int page,
  });

  /// `POST member/interest-accept`
  Future<Either<Failure, String?>> acceptInterest(int interestId);

  /// `POST member/interest-reject`
  Future<Either<Failure, String?>> rejectInterest(int interestId);
}
