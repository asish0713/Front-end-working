/// A collection of constant error codes used across the application.
///
/// Provides a central place to define error identifiers for easier
/// handling and comparison.
class ErrorCodes {
  // Private constructor to prevent instantiation.
  ErrorCodes._();

  /// Error code returned when a user cancels the LinkedIn login flow.
  static const String userCancelledLogin = 'user_cancelled_login';
}
