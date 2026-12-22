import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/profile_draft.dart';
import '../../domain/usecases/load_profile_draft_usecase.dart';
import '../../domain/usecases/save_profile_draft_usecase.dart';
import '../../domain/usecases/submit_profile_usecase.dart';
import 'profile_builder_state.dart';

class ProfileBuilderCubit extends Cubit<ProfileBuilderState> {
  ProfileBuilderCubit({
    required LoadProfileDraftUseCase loadDraft,
    required SaveProfileDraftUseCase saveDraft,
    required SubmitProfileUseCase submitProfile,
    this.authorizationHeader,
  }) : _loadDraft = loadDraft,
       _saveDraft = saveDraft,
       _submitProfile = submitProfile,
       super(const ProfileBuilderLoadingState());

  final LoadProfileDraftUseCase _loadDraft;
  final SaveProfileDraftUseCase _saveDraft;
  final SubmitProfileUseCase _submitProfile;
  final String? authorizationHeader;

  Future<void> load() async {
    if (isClosed) return;
    emit(const ProfileBuilderLoadingState());

    final result = await _loadDraft();
    if (isClosed) return;

    result.fold(
      (failure) => emit(ProfileBuilderFailureState(failure.message)),
      (draft) =>
          emit(ProfileBuilderReadyState(draft: draft ?? const ProfileDraft())),
    );
  }

  /// Applies a change from a wizard field and clears the previous save badge.
  void update(ProfileDraft Function(ProfileDraft draft) transform) {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return;

    final draft = transform(current.draft).copyWith(updatedAt: DateTime.now());
    emit(current.copyWith(draft: draft, clearSavedAt: true, clearError: true));
  }

  Future<void> goToStep(int index) async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return;
    if (index < 0 || index >= kProfileBuilderStepCount) return;
    if (index == current.stepIndex) return;

    await _persist(current.draft, silent: true);
    if (isClosed) return;

    final latest = state;
    if (latest is ProfileBuilderReadyState) {
      emit(latest.copyWith(stepIndex: index, clearError: true));
    }
  }

  Future<void> nextStep() async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return;
    if (current.isLastStep) return;
    await goToStep(current.stepIndex + 1);
  }

  Future<void> previousStep() async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return;
    if (current.isFirstStep) return;
    await goToStep(current.stepIndex - 1);
  }

  Future<bool> saveDraft({bool silent = false}) async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return false;
    return _persist(current.draft, silent: silent);
  }

  Future<bool> _persist(ProfileDraft draft, {required bool silent}) async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return false;

    if (!silent) {
      emit(current.copyWith(isSaving: true, clearError: true));
    }

    final result = await _saveDraft(draft);
    if (isClosed) return false;

    return result.fold(
      (failure) {
        final latest = state;
        if (latest is ProfileBuilderReadyState) {
          emit(latest.copyWith(isSaving: false, errorMessage: failure.message));
        }
        return false;
      },
      (_) {
        final latest = state;
        if (latest is ProfileBuilderReadyState) {
          emit(
            latest.copyWith(
              isSaving: false,
              savedAt: DateTime.now(),
              clearError: true,
            ),
          );
        }
        return true;
      },
    );
  }

  /// Persists the profile as submitted. Returns the submitted draft on success.
  Future<ProfileDraft?> submitProfile() async {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return null;

    emit(current.copyWith(isSubmitting: true, clearError: true));

    final result = await _submitProfile(
      current.draft,
      authorizationHeader: authorizationHeader,
    );
    if (isClosed) return null;

    return result.fold(
      (failure) {
        final latest = state;
        if (latest is ProfileBuilderReadyState) {
          emit(
            latest.copyWith(isSubmitting: false, errorMessage: failure.message),
          );
        }
        return null;
      },
      (draft) {
        final latest = state;
        if (latest is ProfileBuilderReadyState) {
          emit(
            latest.copyWith(
              draft: draft,
              isSubmitting: false,
              didPublish: true,
              savedAt: DateTime.now(),
            ),
          );
        }
        return draft;
      },
    );
  }

  void clearError() {
    final current = state;
    if (isClosed || current is! ProfileBuilderReadyState) return;
    if (current.errorMessage == null) return;
    emit(current.copyWith(clearError: true));
  }
}
