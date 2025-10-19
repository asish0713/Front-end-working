part of 'login_bloc.dart';

/// Base class for all login-related states.
/// 
/// Extends [BaseState] to allow equality comparison and state management.
abstract class LoginState extends BaseState {
  const LoginState();
}

/// The initial state of the login flow.
/// 
/// Emitted when the [LoginBloc] is first created and no action has been taken yet.
class LoginInitial extends LoginState {}

/// Represents a loading state during a login attempt.
/// 
/// Holds the [LoginType] to identify which provider (email, Google, Apple, LinkedIn)
/// is currently in progress.  
/// 
/// Example usage:
/// - [isGoogle] → true if Google login is loading.
/// - [isApple] → true if Apple login is loading.
/// - [isLinkedIn] → true if LinkedIn login is loading.
class LoginLoading extends LoginState {
  /// The type of login currently being processed.
  final LoginType type;

  /// Creates a new [LoginLoading] state.
  const LoginLoading({required this.type});

  @override
  List<Object> get props => [type];

  /// Returns true if the login in progress is Google.
  bool get isGoogle => type == LoginType.google;

  /// Returns true if the login in progress is Apple.
  bool get isApple => type == LoginType.apple;

  /// Returns true if the login in progress is LinkedIn.
  bool get isLinkedIn => type == LoginType.linkedin;
}

/// Represents a successful login attempt.
/// 
/// Emitted when authentication succeeds regardless of the provider.
class LoginSuccess extends LoginState {}

/// Represents a failed login attempt.
/// 
/// Carries the [error] message describing the failure reason (e.g., invalid credentials,
/// network error, server error, etc.).
class LoginFailure extends LoginState {
  /// Error message describing why login failed.
  final String error;

  /// Creates a new [LoginFailure] state.
  const LoginFailure({required this.error});

  @override
  List<Object> get props => [error];
}
