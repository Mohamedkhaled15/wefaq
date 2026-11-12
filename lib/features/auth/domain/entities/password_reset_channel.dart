/// Where the password-reset verification code is delivered.
enum PasswordResetChannel {
  email('email'),
  phone('phone');

  const PasswordResetChannel(this.apiValue);

  /// Value sent as `send_code_by` to the backend.
  final String apiValue;
}
