import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/error_strings.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_status_info.dart';
import '../../domain/repositories/profile_draft_repository.dart';
import '../datasources/profile_builder_remote_data_source.dart';
import '../datasources/profile_draft_local_data_source.dart';
import '../models/profile_draft_model.dart';

class ProfileDraftRepositoryImpl implements ProfileDraftRepository {
  ProfileDraftRepositoryImpl({
    required ProfileDraftLocalDataSource localDataSource,
    required ProfileBuilderRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _local = localDataSource,
       _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final ProfileDraftLocalDataSource _local;
  final ProfileBuilderRemoteDataSource _remote;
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
    ProfileDraft draft,
  ) async {
    if (!draft.hasBasics) {
      return Left(
        ValidationFailure(
          localMessage: ErrorStrings.profileNotCompleted,
          messageSource: MessageSource.localOnly,
        ),
      );
    }

    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      await _remote.submitProfile(draft);

      final submitted = draft.copyWith(
        status: ProfileDraftStatus.underReview,
        updatedAt: DateTime.now(),
      );
      await _local.write(ProfileDraftModel.fromEntity(submitted));
      return Right(submitted);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, ProfileStatusInfo>> fetchStatus() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final status = await _remote.fetchStatus();

      // Keep the local draft in sync so a later offline visit still shows the
      // latest known review state.
      try {
        final local = await _local.read();
        if (local != null) {
          final current = local.toEntity();
          final shouldUpdate =
              status.status != ProfileDraftStatus.draft ||
              current.status == ProfileDraftStatus.draft;
          if (shouldUpdate && current.status != status.status) {
            await _local.write(
              ProfileDraftModel.fromEntity(
                current.copyWith(status: status.status),
              ),
            );
          }
        }
      } catch (_) {
        // The status itself succeeded; a cache write failure must not hide it.
      }

      return Right(status);
    } on DioException catch (error) {
      // A fresh account has no profile record yet; that is not a failure.
      if (error.response?.statusCode == 404) {
        return Right(await _localStatus());
      }
      return Left(ErrorHandler.handle(error));
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  Future<ProfileStatusInfo> _localStatus() async {
    try {
      final local = await _local.read();
      final draft = local?.toEntity();
      return ProfileStatusInfo(
        status: draft?.status ?? ProfileDraftStatus.draft,
        completion: draft?.completionPercent ?? 0,
        rawStatus: (draft?.status ?? ProfileDraftStatus.draft).name,
      );
    } catch (_) {
      return const ProfileStatusInfo(rawStatus: 'draft');
    }
  }
}
