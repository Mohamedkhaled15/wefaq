import 'package:equatable/equatable.dart';

import '../../data/models/landing_slide_model.dart';
import '../../domain/entities/landing_slide.dart';

/// Distinct states for the public landing hero.
sealed class LandingState extends Equatable {
  const LandingState();

  @override
  List<Object?> get props => [];
}

class LandingInitialState extends LandingState {
  const LandingInitialState();
}

class LandingLoadingState extends LandingState {
  LandingLoadingState({List<LandingSlide>? demoSlides})
    : demoSlides =
          demoSlides ??
          LandingSlideModel.demoList()
              .map((model) => model.toEntity())
              .toList();

  /// Placeholder slides that keep the shimmer layout identical to the hero.
  final List<LandingSlide> demoSlides;

  @override
  List<Object?> get props => [demoSlides];
}

class LandingLoadedState extends LandingState {
  const LandingLoadedState(this.slides);

  final List<LandingSlide> slides;

  @override
  List<Object?> get props => [slides];
}

/// The hero is decorative, so a failure never blocks the sign-in CTA.
class LandingErrorState extends LandingState {
  const LandingErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
