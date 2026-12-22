import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../entities/member_card.dart';
import '../entities/public_profile.dart';

abstract interface class DiscoverRepository {
  /// Latest members (`member/home-with-login`) and newcomers
  /// (`home/new-members`) loaded together.
  Future<Either<Failure, DiscoverFeed>> fetchFeed();

  /// Saved profiles (`member/my-shortlists`), paginated.
  Future<Either<Failure, PaginatedResponse<MemberCard>>> fetchShortlists({
    required int page,
  });

  /// Public profile plus the interaction flags for the current member.
  Future<Either<Failure, ProfileDetail>> fetchProfileDetail(int userId);

  Future<Either<Failure, String?>> expressInterest(int userId);

  Future<Either<Failure, String?>> addToShortlist(int userId);

  Future<Either<Failure, String?>> removeFromShortlist(int userId);

  Future<Either<Failure, String?>> addToIgnoreList(int userId);

  Future<Either<Failure, String?>> reportMember({
    required int userId,
    required String reason,
  });

  Future<Either<Failure, String?>> requestProfilePictureView(int userId);

  Future<Either<Failure, String?>> requestGalleryView(int userId);

  Future<Either<Failure, String?>> requestContactView(int userId);
}
