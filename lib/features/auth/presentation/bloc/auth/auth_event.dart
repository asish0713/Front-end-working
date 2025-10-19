part of 'auth_bloc.dart';

/// Base class for all authentication-related events.
abstract class AuthEvent extends BaseEvent {
  const AuthEvent();
}

/// Request to check the current authentication status.
/// - Triggers subscription to the auth stream
/// - Ensures correct initialization (e.g. logout on first run)
class AuthStatusRequested extends AuthEvent {}

/// Fired when the authentication status has changed.
/// - [profile] contains the new user profile or `null` if logged out
class AuthStatusChanged extends AuthEvent {
  const AuthStatusChanged(this.profile);

  final UserEntity? profile;

  @override
  List<Object?> get props => [profile];
}

/// Update user profile with a set of preferences.
/// - Used after saving personality factors or changing profile data
class AuthUserProfileUpdated extends AuthEvent {
  const AuthUserProfileUpdated({
    required this.preference,
  });

  final Map<String, dynamic> preference;

  @override
  List<Object?> get props => [preference];
}

/// Request to log out the user.
class AuthLogoutRequested extends AuthEvent {}

/// Request to delete the current user account permanently.
class AuthDeleteAccountRequested extends AuthEvent {}

/// Request to load the user profile directly from the backend.
class AuthLoadProfileRequested extends AuthEvent {}

/// Request to refresh profile:
/// - Loads from cache first, then from network.
class AuthRefreshProfileRequested extends AuthEvent {}

/// Request to analyze the user's personality based on LinkedIn data.
/// - Requires [userId] and [linkedinUrl]
class AuthPersonalityAnalysisRequested extends AuthEvent {
  const AuthPersonalityAnalysisRequested({
    required this.userId,
    required this.linkedinUrl,
  });

  final String userId;
  final String linkedinUrl;

  @override
  List<Object?> get props => [userId, linkedinUrl];
}

/// Request to save personality factors and update preferences.
/// - Typically used after user edits their behavioral traits.
class AuthPersonalitySaveFactorsRequested extends AuthEvent {
  const AuthPersonalitySaveFactorsRequested({
    required this.behavioralFactors,
    required this.preference,
  });

  final Map<String, dynamic> behavioralFactors;
  final Map<String, dynamic> preference;

  @override
  List<Object?> get props => [behavioralFactors, preference];
}

/// Request to update existing personality factors.
/// - Triggers retrieval of behavioral traits after update.
class AuthPersonalityUpdateFactorsRequested extends AuthEvent {
  const AuthPersonalityUpdateFactorsRequested({
    required this.behavioralFactors,
  });

  final Map<String, dynamic> behavioralFactors;

  @override
  List<Object?> get props => [behavioralFactors];
}

/// Request to fetch user's behavioral traits.
/// - Usually called after saving/updating personality factors.
class AuthPersonalityGetBehavioralTraitsRequested extends AuthEvent {
  const AuthPersonalityGetBehavioralTraitsRequested();
}

/// Request to refresh the authentication token.
/// - Useful for silent re-authentication when token expires.
class AuthRefreshTokenRequested extends AuthEvent {}

/// Request to check if the user has completed their assessment.
/// - Updates the hasCompletedAssessment field in the state.
class AuthCheckAssessmentStatusRequested extends AuthEvent {
  const AuthCheckAssessmentStatusRequested();
}
