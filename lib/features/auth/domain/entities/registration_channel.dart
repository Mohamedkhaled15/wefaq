/// How the registration verification code reaches the member.
enum RegistrationChannel {
  phone,
  email;

  String get apiValue => switch (this) {
    RegistrationChannel.phone => 'phone',
    RegistrationChannel.email => 'email',
  };
}
