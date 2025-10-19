import 'package:equatable/equatable.dart';

/// Base class for all failures in the app.
/// Extends [Equatable] for easy comparison.
/// Stores a failure message.
abstract class Failure extends Equatable {
  /// Constructor for [Failure].
  const Failure({required this.message});

  /// Description of the failure.
  final String message;

  @override
  List<Object> get props => [message];
}

/// Represents a server-related failure.
class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

/// Represents a cache-related failure.
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// Represents an authentication failure.
class AuthenticationFailure extends Failure {
  const AuthenticationFailure({required super.message});
}

/// Represents a platform-specific failure.
class PlatformFailure extends Failure {
  const PlatformFailure({required super.message});
}