import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/paginated_response.dart';
import '../../domain/entities/member_card.dart';
import '../../domain/entities/public_profile.dart';
import '../../domain/repositories/discover_repository.dart';
import '../datasources/discover_remote_data_source.dart';
import '../models/member_card_model.dart';
import '../models/member_interaction_model.dart';
import '../models/public_profile_model.dart';

class DiscoverRepositoryImpl implements DiscoverRepository {
  DiscoverRepositoryImpl({
    required DiscoverRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final DiscoverRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, DiscoverFeed>> fetchFeed() {
    return _guard(() async {
      final results = await Future.wait<List<MemberCardModel>>([
        _remote.fetchHomeFeed(),
        _remote.fetchNewMembers(),
      ]);

      return DiscoverFeed(
        latest: results[0].map((model) => model.toEntity()).toList(),
        newcomers: results[1].map((model) => model.toEntity()).toList(),
      );
    });
  }

  @override
  Future<Either<Failure, PaginatedResponse<MemberCard>>> fetchShortlists({
    required int page,
  }) {
    return _guard(() async {
      final response = await _remote.fetchShortlists(page: page);
      return PaginatedResponse<MemberCard>(
        items: response.items.map((model) => model.toEntity()).toList(),
        currentPage: response.currentPage,
        totalPages: response.totalPages,
        totalItems: response.totalItems,
        hasMore: response.hasMore,
      );
    });
  }

  @override
  Future<Either<Failure, ProfileDetail>> fetchProfileDetail(int userId) {
    return _guard(() async {
      final results = await Future.wait<Object>([
        _remote.fetchPublicProfile(userId),
        _remote.fetchMemberInteraction(userId),
      ]);

      final profile = results[0] as PublicProfileModel;
      final interaction = results[1] as MemberInteractionModel;

      return ProfileDetail(
        profile: profile.toEntity(),
        interaction: interaction.toEntity(),
      );
    });
  }

  @override
  Future<Either<Failure, String?>> expressInterest(int userId) {
    return _guard(() => _remote.expressInterest(userId));
  }

  @override
  Future<Either<Failure, String?>> addToShortlist(int userId) {
    return _guard(() => _remote.addToShortlist(userId));
  }

  @override
  Future<Either<Failure, String?>> removeFromShortlist(int userId) {
    return _guard(() => _remote.removeFromShortlist(userId));
  }

  @override
  Future<Either<Failure, String?>> addToIgnoreList(int userId) {
    return _guard(() => _remote.addToIgnoreList(userId));
  }

  @override
  Future<Either<Failure, String?>> reportMember({
    required int userId,
    required String reason,
  }) {
    return _guard(
      () => _remote.reportMember(userId: userId, reason: reason),
    );
  }

  @override
  Future<Either<Failure, String?>> requestProfilePictureView(int userId) {
    return _guard(() => _remote.requestProfilePictureView(userId));
  }

  @override
  Future<Either<Failure, String?>> requestGalleryView(int userId) {
    return _guard(() => _remote.requestGalleryView(userId));
  }

  @override
  Future<Either<Failure, String?>> requestContactView(int userId) {
    return _guard(() => _remote.requestContactView(userId));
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
