import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/profile_draft.dart';
import '../../domain/usecases/load_profile_draft_usecase.dart';
import 'profile_status_state.dart';

class ProfileStatusCubit extends Cubit<ProfileStatusState> {
  ProfileStatusCubit({required LoadProfileDraftUseCase loadDraft})
    : _loadDraft = loadDraft,
      super(const ProfileStatusLoadingState());

  final LoadProfileDraftUseCase _loadDraft;

  Future<void> load() async {
    if (isClosed) return;
    emit(const ProfileStatusLoadingState());

    final result = await _loadDraft();
    if (isClosed) return;

    result.fold(
      (failure) => emit(ProfileStatusFailureState(failure.message)),
      (draft) => emit(ProfileStatusLoadedState(draft ?? const ProfileDraft())),
    );
  }
}
