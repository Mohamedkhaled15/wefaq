import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/registration_verification.dart';

class RegistrationVerificationModel extends RegistrationVerification {
  const RegistrationVerificationModel({
    required super.message,
    required super.token,
    super.isRegistered,
  });

  factory RegistrationVerificationModel.fromJson(Map<String, dynamic> json) {
    final data = json.getMap(['data']) ?? json;
    return RegistrationVerificationModel(
      message: json.getString(['message', 'msg']).ifEmpty(
        data.getString(['message', 'msg']),
      ),
      token: data
          .getString([
            'verification_token',
            'verificationToken',
            'token',
          ])
          .ifEmpty(
            json.getString(['verification_token', 'verificationToken', 'token']),
          ),
      isRegistered:
          json.getBool(['is_registered', 'isRegistered']) ||
          data.getBool(['is_registered', 'isRegistered']),
    );
  }

  RegistrationVerification toEntity() => RegistrationVerification(
    message: message,
    token: token,
    isRegistered: isRegistered,
  );

  factory RegistrationVerificationModel.demo() =>
      const RegistrationVerificationModel(
        message: 'Verified',
        token: 'demo_verification_token',
      );
}

extension _IfEmpty on String {
  String ifEmpty(String fallback) => trim().isEmpty ? fallback : this;
}
