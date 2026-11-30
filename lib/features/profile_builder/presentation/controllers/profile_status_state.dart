import 'package:equatable/equatable.dart';

import '../../domain/entities/profile_draft.dart';

sealed class ProfileStatusState extends Equatable {
  const ProfileStatusState();

  @override
  List<Object?> get props => [];
}

class ProfileStatusLoadingState extends ProfileStatusState {
  const ProfileStatusLoadingState();
}

class ProfileStatusLoadedState extends ProfileStatusState {
  const ProfileStatusLoadedState(this.draft);

  final ProfileDraft draft;

  @override
  List<Object?> get props => [draft];
}

class ProfileStatusFailureState extends ProfileStatusState {
  const ProfileStatusFailureState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
