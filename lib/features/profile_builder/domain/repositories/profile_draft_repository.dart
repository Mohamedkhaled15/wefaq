import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';
import '../entities/profile_status_info.dart';

abstract interface class ProfileDraftRepository {
  /// Reads the locally saved draft, or `null` when the member has not started.
  Future<Either<Failure, ProfileDraft?>> loadDraft();

  Future<Either<Failure, void>> saveDraft(ProfileDraft draft);

  /// Sends the draft to `POST /member/profile/submit` and persists the new
  /// review status locally.
  Future<Either<Failure, ProfileDraft>> submitForReview(ProfileDraft draft);

  /// Reads the server-side review state of the profile.
  Future<Either<Failure, ProfileStatusInfo>> fetchStatus();
}
