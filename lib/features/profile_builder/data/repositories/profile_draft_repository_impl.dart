import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/repositories/profile_draft_repository.dart';
import '../datasources/profile_draft_local_data_source.dart';
import '../models/profile_draft_model.dart';

class ProfileDraftRepositoryImpl implements ProfileDraftRepository {
  ProfileDraftRepositoryImpl({
    required ProfileDraftLocalDataSource localDataSource,
  }) : _local = localDataSource;

  final ProfileDraftLocalDataSource _local;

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
    try {
      final submitted = draft.copyWith(
        status: ProfileDraftStatus.underReview,
        updatedAt: DateTime.now(),
      );
      await _local.write(ProfileDraftModel.fromEntity(submitted));
      return Right(submitted);
    } catch (error) {
      return const Left(CacheFailure());
    }
  }
}
