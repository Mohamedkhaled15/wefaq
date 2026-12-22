import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';
import '../entities/profile_review_status.dart';

abstract interface class ProfileDraftRepository {
  /// Reads the locally saved draft, or `null` when the member has not started.
  Future<Either<Failure, ProfileDraft?>> loadDraft();

  Future<Either<Failure, void>> saveDraft(ProfileDraft draft);

  /// Uploads the profile for review and persists the returned status locally.
  Future<Either<Failure, ProfileDraft>> submitForReview(
    ProfileDraft draft, {
    String? authorizationHeader,
  });

  /// Reads the review status from the server (source of truth after submit).
  Future<Either<Failure, ProfileReviewStatus>> fetchReviewStatus();

  /// Reads the editable profile snapshot from the server (`GET member/profile`),
  /// falling back to the local cache when unavailable.
  Future<Either<Failure, ProfileDraft?>> fetchEditableProfile();
}
