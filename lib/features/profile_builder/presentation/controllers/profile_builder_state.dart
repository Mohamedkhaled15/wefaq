import 'package:equatable/equatable.dart';

import '../../domain/entities/profile_draft.dart';

const int kProfileBuilderStepCount = 11;

/// Distinct states for the 11-step profile wizard.
sealed class ProfileBuilderState extends Equatable {
  const ProfileBuilderState();

  @override
  List<Object?> get props => [];
}

class ProfileBuilderLoadingState extends ProfileBuilderState {
  const ProfileBuilderLoadingState();
}

class ProfileBuilderReadyState extends ProfileBuilderState {
  const ProfileBuilderReadyState({
    required this.draft,
    this.stepIndex = 0,
    this.isSaving = false,
    this.isSubmitting = false,
    this.savedAt,
    this.errorMessage,
    this.didPublish = false,
  });

  final ProfileDraft draft;
  final int stepIndex;
  final bool isSaving;
  final bool isSubmitting;
  final DateTime? savedAt;
  final String? errorMessage;
  final bool didPublish;

  bool get isFirstStep => stepIndex <= 0;

  bool get isLastStep => stepIndex >= kProfileBuilderStepCount - 1;

  int get stepNumber => stepIndex + 1;

  double get completion => draft.completion;

  int get completionPercent => draft.completionPercent;

  ProfileBuilderReadyState copyWith({
    ProfileDraft? draft,
    int? stepIndex,
    bool? isSaving,
    bool? isSubmitting,
    DateTime? savedAt,
    String? errorMessage,
    bool clearError = false,
    bool clearSavedAt = false,
    bool? didPublish,
  }) {
    return ProfileBuilderReadyState(
      draft: draft ?? this.draft,
      stepIndex: stepIndex ?? this.stepIndex,
      isSaving: isSaving ?? this.isSaving,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      savedAt: clearSavedAt ? null : (savedAt ?? this.savedAt),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      didPublish: didPublish ?? this.didPublish,
    );
  }

  @override
  List<Object?> get props => [
    draft,
    stepIndex,
    isSaving,
    isSubmitting,
    savedAt,
    errorMessage,
    didPublish,
  ];
}

class ProfileBuilderFailureState extends ProfileBuilderState {
  const ProfileBuilderFailureState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
