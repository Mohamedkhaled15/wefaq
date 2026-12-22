import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_profile_review_status_usecase.dart';
import 'profile_status_state.dart';

class ProfileStatusCubit extends Cubit<ProfileStatusState> {
  ProfileStatusCubit({
    required GetProfileReviewStatusUseCase getReviewStatus,
  }) : _getReviewStatus = getReviewStatus,
       super(const ProfileStatusLoadingState());

  final GetProfileReviewStatusUseCase _getReviewStatus;

  Future<void> load() async {
    if (isClosed) return;
    emit(const ProfileStatusLoadingState());

    final result = await _getReviewStatus();
    if (isClosed) return;

    result.fold(
      (failure) => emit(ProfileStatusFailureState(failure.message)),
      (reviewStatus) => emit(ProfileStatusLoadedState(reviewStatus)),
    );
  }
}
