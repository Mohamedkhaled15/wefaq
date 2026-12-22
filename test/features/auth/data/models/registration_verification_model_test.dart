import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/api_response.dart';
import 'package:wesall_app/features/auth/data/models/registration_verification_model.dart';

void main() {
  test('parses the short-lived verification token and contact metadata', () {
    final verification = RegistrationVerificationModel.fromJson({
      'result': true,
      'data': {
        'verification_token': 'temporary-token',
        'token_type': 'Bearer',
        'expires_in': 900,
        'expires_at': '2026-12-22T13:00:00Z',
        'verified_contact': {'type': 'email', 'value': 'member@example.com'},
        'is_registered': false,
      },
    });

    expect(verification.authorizationHeader, 'Bearer temporary-token');
    expect(verification.expiresIn, 900);
    expect(verification.verifiedContact?.type, 'email');
    expect(verification.verifiedContact?.value, 'member@example.com');
    expect(verification.isRegistered, isFalse);
  });

  test('rejects a confirmation response without a verification token', () {
    expect(
      () => RegistrationVerificationModel.fromJson({
        'result': true,
        'message': 'Contact verified',
      }),
      throwsA(isA<ApiBusinessException>()),
    );
  });
}
