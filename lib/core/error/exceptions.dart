/// Thrown when a server-side error occurs.
///
/// Contains a descriptive [message] about the error.
class ServerException implements Exception {
  /// Creates a new [ServerException] with the given [message].
  ServerException({required this.message});

  /// Error message describing the server failure.
  final String message;
}

/// Thrown when a caching operation fails.
///
/// No additional information is provided.
class CacheException implements Exception {}

/// Thrown when a social login operation fails.
///
/// Contains a descriptive [message] about the failure.
class SocialLoginException implements Exception {
  /// Creates a new [SocialLoginException] with the given [message].
  SocialLoginException({required this.message});

  /// Error message describing the social login failure.
  final String message;
}

/// Extracts a user-friendly error message from any [error] object.
///
/// Supports [ServerException] and [SocialLoginException] by returning
/// their respective messages. For other exceptions, returns the
/// `toString()` representation of the error.
///
/// Example usage:
/// ```dart
/// try {
///   // some operation that may throw
/// } catch (e) {
///   final message = extractErrorMessage(e);
///   print(message);
/// }
/// ```
String extractErrorMessage(dynamic error) {
  if (error is ServerException) {
    return error.message;
  } else if (error is SocialLoginException) {
    return error.message;
  } else {
    return error.toString();
  }
}
