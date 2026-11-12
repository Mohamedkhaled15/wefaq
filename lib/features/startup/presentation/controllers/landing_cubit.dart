import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_landing_slides_usecase.dart';
import 'landing_state.dart';

class LandingCubit extends Cubit<LandingState> {
  LandingCubit({required GetLandingSlidesUseCase getLandingSlides})
    : _getLandingSlides = getLandingSlides,
      super(const LandingInitialState());

  final GetLandingSlidesUseCase _getLandingSlides;

  int _requestId = 0;

  Future<void> load() async {
    if (isClosed) return;

    final requestId = ++_requestId;
    emit(LandingLoadingState());

    final result = await _getLandingSlides();
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(LandingErrorState(failure.message)),
      (slides) => emit(LandingLoadedState(slides)),
    );
  }
}
