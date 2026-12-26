import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_status_info.dart';
import '../../domain/usecases/get_profile_status_usecase.dart';
import '../../domain/usecases/load_profile_draft_usecase.dart';
import 'profile_status_state.dart';

class ProfileStatusCubit extends Cubit<ProfileStatusState> {
  ProfileStatusCubit({
    required LoadProfileDraftUseCase loadDraft,
    required GetProfileStatusUseCase getStatus,
  }) : _loadDraft = loadDraft,
       _getStatus = getStatus,
       super(const ProfileStatusLoadingState());

  final LoadProfileDraftUseCase _loadDraft;
  final GetProfileStatusUseCase _getStatus;

  Future<void> load() async {
    if (isClosed) return;
    emit(const ProfileStatusLoadingState());

    final draftResult = await _loadDraft();
    if (isClosed) return;

    await draftResult.fold(
      (failure) async => emit(ProfileStatusFailureState(failure.message)),
      (draft) async {
        final localDraft = draft ?? const ProfileDraft();
        final statusResult = await _getStatus();
        if (isClosed) return;

        statusResult.fold(
          (failure) => emit(
            ProfileStatusLoadedState(
              draft: localDraft,
              status: ProfileStatusInfo(
                status: localDraft.status,
                completion: localDraft.completionPercent,
              ),
              syncError: failure.message,
            ),
          ),
          (status) =>
              emit(ProfileStatusLoadedState(draft: localDraft, status: status)),
        );
      },
    );
  }
}
