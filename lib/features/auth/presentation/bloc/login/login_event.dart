part of 'login_bloc.dart';

/// Base class for all login-related events.
/// 
/// Extends [BaseEvent] to allow equality comparison and proper event handling.
abstract class LoginEvent extends BaseEvent {
  const LoginEvent();
}

/// Event triggered when a user submits their email and password.
/// 
/// Carries the user's [email] and [password] for authentication.
/// 
/// Used by [LoginBloc] to execute the email/password login flow.
class LoginWithEmailSubmitted extends LoginEvent {
  /// The user's email address.
  final String email;

  /// The user's password.
  final String password;

  /// Creates a new [LoginWithEmailSubmitted] event.
  const LoginWithEmailSubmitted({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

/// Event triggered when a user chooses to log in with Google.
/// 
/// Used by [LoginBloc] to start the Google login flow.
class LoginWithGoogleSubmitted extends LoginEvent {}

/// Event triggered when a user chooses to log in with Apple.
/// 
/// Used by [LoginBloc] to start the Apple login flow.
class LoginWithAppleSubmitted extends LoginEvent {}

/// Event triggered when a user submits a LinkedIn login token.
/// 
/// Carries the LinkedIn [token] retrieved from the OAuth flow.
/// 
/// Used by [LoginBloc] to execute LinkedIn login via [LoginLinkedInUseCase].
class LoginWithLinkedInSubmitted extends LoginEvent {
  /// The LinkedIn authentication token.
  final String token;

  /// Creates a new [LoginWithLinkedInSubmitted] event.
  const LoginWithLinkedInSubmitted({required this.token});

  @override
  List<Object> get props => [token];
}
