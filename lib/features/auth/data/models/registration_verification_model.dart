import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/registration_verification.dart';

class RegistrationVerificationModel extends RegistrationVerification {
  const RegistrationVerificationModel({
    required super.verificationToken,
    super.tokenType,
    super.expiresIn,
    super.expiresAt,
    super.verifiedContact,
    super.isRegistered,
    super.message,
  });

  factory RegistrationVerificationModel.fromJson(
    Map<String, dynamic> json, {
    int? statusCode,
  }) {
    final data = json.getMap(['data', 'payload']) ?? json;
    final verificationToken =
        data.getNullableString(['verification_token']) ??
        json.getNullableString(['verification_token']);
    if (verificationToken == null) {
      throw ApiBusinessException(
        message:
            data.getNullableString(['message', 'error', 'msg']) ??
            'Verification response did not include a verification token.',
        statusCode: statusCode,
      );
    }

    final contactJson =
        data.getMap(['verified_contact']) ?? json.getMap(['verified_contact']);
    final hasNestedExpiry = data.containsKey('expires_in');
    final expiresInValue =
        hasNestedExpiry ? data['expires_in'] : json['expires_in'];
    final expiresIn =
        expiresInValue == null
            ? null
            : hasNestedExpiry
            ? data.getInt(['expires_in'])
            : json.getInt(['expires_in']);
    final hasNestedRegistrationFlag = data.containsKey('is_registered');

    return RegistrationVerificationModel(
      verificationToken: verificationToken,
      tokenType: data.getString([
        'token_type',
      ], defaultValue: json.getString(['token_type'], defaultValue: 'Bearer')),
      expiresIn: expiresIn,
      expiresAt:
          data.getNullableDateTime(['expires_at']) ??
          json.getNullableDateTime(['expires_at']),
      verifiedContact:
          contactJson == null
              ? null
              : VerifiedRegistrationContact(
                type: contactJson.getString(['type']),
                value: contactJson.getString(['value']),
              ),
      isRegistered:
          hasNestedRegistrationFlag
              ? data.getBool(['is_registered'])
              : json.getBool(['is_registered']),
      message:
          json.getNullableString(['message', 'msg']) ??
          data.getNullableString(['message', 'msg']) ??
          '',
    );
  }
}
