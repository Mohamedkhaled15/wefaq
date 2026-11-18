import 'package:equatable/equatable.dart';

import '../../../profile_builder/domain/entities/profile_draft.dart';

/// Distinct states for the edit-profile flow.
sealed class EditProfileState extends Equatable {
  const EditProfileState();

  @override
  List<Object?> get props => const <Object?>[];
}

class EditProfileLoadingState extends EditProfileState {
  const EditProfileLoadingState();
}

/// The draft could not be read from the device.
class EditProfileFailureState extends EditProfileState {
  const EditProfileFailureState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// The draft is loaded and ready to be edited.
class EditProfileReadyState extends EditProfileState {
  const EditProfileReadyState({
    required this.draft,
    this.isSaving = false,
    this.savedAt,
  });

  final ProfileDraft draft;
  final bool isSaving;
  final DateTime? savedAt;

  EditProfileReadyState copyWith({
    ProfileDraft? draft,
    bool? isSaving,
    DateTime? savedAt,
  }) {
    return EditProfileReadyState(
      draft: draft ?? this.draft,
      isSaving: isSaving ?? this.isSaving,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  List<Object?> get props => [draft, isSaving, savedAt];
}
