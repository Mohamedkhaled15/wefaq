import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';

abstract interface class ProfileDraftRepository {
  /// Reads the locally saved draft, or `null` when the member has not started.
  Future<Either<Failure, ProfileDraft?>> loadDraft();

  Future<Either<Failure, void>> saveDraft(ProfileDraft draft);

  /// Marks the profile as submitted for review and persists the new status.
  Future<Either<Failure, ProfileDraft>> submitForReview(ProfileDraft draft);
}
