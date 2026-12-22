import 'package:equatable/equatable.dart';

import '../../domain/entities/public_profile.dart';

/// Distinct states for the member profile detail screen.
sealed class ProfileDetailState extends Equatable {
  const ProfileDetailState();

  @override
  List<Object?> get props => [];
}

class ProfileDetailInitialState extends ProfileDetailState {
  const ProfileDetailInitialState();
}

class ProfileDetailLoadingState extends ProfileDetailState {
  const ProfileDetailLoadingState();
}

class ProfileDetailErrorState extends ProfileDetailState {
  const ProfileDetailErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ProfileDetailLoadedState extends ProfileDetailState {
  const ProfileDetailLoadedState({
    required this.detail,
    this.isActionRunning = false,
  });

  final ProfileDetail detail;

  /// A write action (interest / shortlist / report / request) is in flight.
  final bool isActionRunning;

  ProfileDetailLoadedState copyWith({
    ProfileDetail? detail,
    bool? isActionRunning,
  }) {
    return ProfileDetailLoadedState(
      detail: detail ?? this.detail,
      isActionRunning: isActionRunning ?? this.isActionRunning,
    );
  }

  @override
  List<Object?> get props => [detail, isActionRunning];
}
