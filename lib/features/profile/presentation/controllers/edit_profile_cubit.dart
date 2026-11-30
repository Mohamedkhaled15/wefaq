import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../profile_builder/domain/entities/profile_draft.dart';
import '../../../profile_builder/domain/usecases/load_profile_draft_usecase.dart';
import '../../../profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import 'edit_profile_state.dart';

/// Owns the editable draft of the edit-profile flow.
///
/// It reads and writes the same locally persisted [ProfileDraft] as the signup
/// wizard, through the shared use cases, so both flows are one source of truth.
/// A single instance is provided above the hub and the section editors, which
/// is why a saved section shows up on the hub without a reload.
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit({
    required LoadProfileDraftUseCase loadDraft,
    required SaveProfileDraftUseCase saveDraft,
  }) : _loadDraft = loadDraft,
       _saveDraft = saveDraft,
       super(const EditProfileLoadingState());

  final LoadProfileDraftUseCase _loadDraft;
  final SaveProfileDraftUseCase _saveDraft;

  /// Loads the stored draft, falling back to [seed] while the member has never
  /// saved one (first run, or an install that predates the wizard).
  Future<void> load({ProfileDraft? seed}) async {
    if (isClosed) return;
    emit(const EditProfileLoadingState());

    final result = await _loadDraft();
    if (isClosed) return;

    result.fold(
      (failure) => emit(EditProfileFailureState(failure.message)),
      (draft) => emit(
        EditProfileReadyState(draft: draft ?? seed ?? const ProfileDraft()),
      ),
    );
  }

  /// Applies an edit in place and stamps the draft, exactly like the wizard.
  void update(ProfileDraft Function(ProfileDraft draft) transform) {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return;

    emit(
      current.copyWith(
        draft: transform(current.draft).copyWith(updatedAt: DateTime.now()),
      ),
    );
  }

  /// Restores a persisted snapshot, used when a save fails so the in-memory
  /// draft never diverges from what is on the device.
  void revert(ProfileDraft draft) {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return;
    emit(current.copyWith(draft: draft));
  }

  /// Persists the draft. Returns `null` on success, or the failure message so
  /// the page can show it as a toast without holding error state of its own.
  Future<String?> save() async {
    final current = state;
    if (isClosed || current is! EditProfileReadyState) return null;

    emit(current.copyWith(isSaving: true));

    final result = await _saveDraft(current.draft);
    if (isClosed) return null;

    return result.fold(
      (failure) {
        final latest = state;
        if (latest is EditProfileReadyState) {
          emit(latest.copyWith(isSaving: false));
        }
        return failure.message;
      },
      (_) {
        final latest = state;
        if (latest is EditProfileReadyState) {
          emit(latest.copyWith(isSaving: false, savedAt: DateTime.now()));
        }
        return null;
      },
    );
  }
}
