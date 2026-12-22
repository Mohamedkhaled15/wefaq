import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_review_status.dart';
import '../../domain/repositories/profile_draft_repository.dart';
import '../datasources/profile_draft_local_data_source.dart';
import '../datasources/profile_remote_data_source.dart';
import '../models/profile_draft_model.dart';

class ProfileDraftRepositoryImpl implements ProfileDraftRepository {
  ProfileDraftRepositoryImpl({
    required ProfileDraftLocalDataSource localDataSource,
    required ProfileRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _local = localDataSource,
       _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final ProfileDraftLocalDataSource _local;
  final ProfileRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, ProfileDraft?>> loadDraft() async {
    try {
      final model = await _local.read();
      return Right(model?.toEntity());
    } catch (error) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> saveDraft(ProfileDraft draft) async {
    try {
      await _local.write(ProfileDraftModel.fromEntity(draft));
      return const Right(null);
    } catch (error) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, ProfileDraft>> submitForReview(
    ProfileDraft draft, {
    String? authorizationHeader,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final submission = await _remote.submitProfile(
        draft: ProfileDraftModel.fromEntity(draft),
        authorizationHeader: authorizationHeader,
      );
      final submitted = draft.copyWith(
        status: submission.status,
        updatedAt: DateTime.now(),
      );
      await _cacheDraft(submitted);
      return Right(submitted);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, ProfileReviewStatus>> fetchReviewStatus() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final status = await _remote.fetchProfileStatus();
      return Right(status.toEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, ProfileDraft?>> fetchEditableProfile() async {
    if (await _networkInfo.isConnected) {
      try {
        final remote = await _remote.fetchProfile();
        if (remote != null) {
          final entity = remote.toEntity();
          await _cacheDraft(entity);
          return Right(entity);
        }
      } catch (_) {
        // Fall through to the local cache if the snapshot endpoint fails.
      }
    }
    return loadDraft();
  }

  /// The local draft is an offline cache; a cache failure must not turn a
  /// successful server submission into an error.
  Future<void> _cacheDraft(ProfileDraft draft) async {
    try {
      await _local.write(ProfileDraftModel.fromEntity(draft));
    } catch (_) {
      return;
    }
  }
}
