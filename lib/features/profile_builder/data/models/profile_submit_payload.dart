import '../../domain/entities/profile_draft.dart';

/// Maps the wizard draft to the `data` object of
/// `POST /member/profile/submit`.
///
/// The frozen contract documents these six fields as the minimum. Everything
/// else in the wizard stays local until the backend publishes the rest of the
/// profile schema, so an unsupported enum value can never fail the submit.
abstract final class ProfileSubmitPayload {
  static Map<String, dynamic> fromDraft(ProfileDraft draft) {
    return {
      'first_name': draft.firstName.trim(),
      'last_name': draft.lastName.trim(),
      'gender': draft.gender.trim().toLowerCase(),
      'date_of_birth': draft.dateOfBirth.trim(),
      'on_behalf': draft.onBehalf,
      'marital_status_id': draft.resolvedMaritalStatusId,
    };
  }
}
