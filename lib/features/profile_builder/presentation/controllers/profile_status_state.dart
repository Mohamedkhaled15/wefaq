import 'package:equatable/equatable.dart';

import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_status_info.dart';

sealed class ProfileStatusState extends Equatable {
  const ProfileStatusState();

  @override
  List<Object?> get props => [];
}

class ProfileStatusLoadingState extends ProfileStatusState {
  const ProfileStatusLoadingState();
}

class ProfileStatusLoadedState extends ProfileStatusState {
  const ProfileStatusLoadedState({
    required this.draft,
    required this.status,
    this.syncError,
  });

  final ProfileDraft draft;

  /// Server-side review state. Falls back to the local draft status when the
  /// status call fails.
  final ProfileStatusInfo status;

  /// Non-blocking message shown when the remote status could not be refreshed.
  final String? syncError;

  @override
  List<Object?> get props => [draft, status, syncError];
}

class ProfileStatusFailureState extends ProfileStatusState {
  const ProfileStatusFailureState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
