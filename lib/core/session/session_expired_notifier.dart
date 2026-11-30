/// Single hook for "the backend rejected the access token" (HTTP 401).
///
/// Two network stacks coexist in the app: the migrated Dio client and the
/// legacy `http` helpers. Both report through here, and the composition root
/// wires the handler to [AuthCubit], whose unauthenticated state GoRouter's
/// redirect turns into the login screen.
abstract final class SessionExpiredNotifier {
  static void Function()? _handler;

  static void setHandler(void Function() handler) => _handler = handler;

  /// Safe to call from any layer, including before the handler is registered
  /// (during startup the stored token is cleared but there is nowhere to go).
  static void notify() => _handler?.call();
}
