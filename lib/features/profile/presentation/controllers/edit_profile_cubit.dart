import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../profile_builder/domain/entities/profile_draft.dart';
import '../../../profile_builder/domain/repositories/profile_draft_repository.dart';
import '../../../profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import '../../../profile_builder/domain/usecases/submit_profile_usecase.dart';
import 'edit_profile_state.dart';

/// Owns the editable profile state for the edit-profile flow.
///
/// Loads from `GET member/profile` first (with the local draft as an offline
/// cache), and saves updates both locally and to `POST member/profile/submit`.
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit({
    required ProfileDraftRepository repository,
    required SaveProfileDraftUseCase saveDraft,
    required SubmitProfileUseCase submitProfile,
  }) : _repository = repository,
       _saveDraft = saveDraft,
       _submitProfile = submitProfile,
       super(const EditProfileLoadingState());

  final ProfileDraftRepository _repository;
  final SaveProfileDraftUseCase _saveDraft;
  final SubmitProfileUseCase _submitProfile;

  /// Loads the editable profile from the server (with local cache fallback).
  Future<void> load() async {
    if (isClosed) return;
    emit(const EditProfileLoadingState());

    final result = await _repository.fetchEditableProfile();
    if (isClosed) return;

    result.fold(
      (failure) => emit(EditProfileFailureState(failure.message)),
      (draft) => emit(
        EditProfileReadyState(draft: draft ?? const ProfileDraft()),
      ),
    );
  }

  /// Applies an edit in place and stamps the draft.
  void update(ProfileDraft Function(ProfileDraft draft) transform) {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return;

    emit(
      current.copyWith(
        draft: transform(current.draft).copyWith(updatedAt: DateTime.now()),
      ),
    );
  }

  /// Restores a snapshot when a save fails.
  void revert(ProfileDraft draft) {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return;
    emit(current.copyWith(draft: draft));
  }

  /// Persists the draft locally and submits it to the server.
  /// Returns `null` on success, or the failure message.
  Future<String?> save() async {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return null;

    emit(current.copyWith(isSaving: true));

    final localResult = await _saveDraft(current.draft);
    if (isClosed) return null;

    final localError = localResult.fold((f) => f.message, (_) => null);
    if (localError != null) {
      final latest = state;
      if (latest is EditProfileReadyState) {
        emit(latest.copyWith(isSaving: false));
      }
      return localError;
    }

    final remoteResult = await _submitProfile(current.draft);
    if (isClosed) return null;

    return remoteResult.fold(
      (failure) {
        final latest = state;
        if (latest is EditProfileReadyState) {
          emit(latest.copyWith(isSaving: false));
        }
        return failure.message;
      },
      (submitted) {
        final latest = state;
        if (latest is EditProfileReadyState) {
          emit(
            latest.copyWith(
              draft: submitted,
              isSaving: false,
              savedAt: DateTime.now(),
            ),
          );
        }
        return null;
      },
    );
  }
}
