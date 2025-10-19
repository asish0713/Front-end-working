part of 'auth_bloc.dart';

/// The possible authentication statuses.
/// - [unknown] → Initial state, no information yet
/// - [authenticated] → User is logged in with valid profile
/// - [unauthenticated] → User is logged out or account deleted
enum AuthStatus { unknown, authenticated, unauthenticated }

/// Holds the current state of authentication and profile data.
/// Includes auth status, profile, personality analysis, and loading flags.
class AuthState extends BaseState {
  /// Creates an authenticated state with [profile].
  const AuthState.authenticated(UserEntity profile)
      : this._(status: AuthStatus.authenticated, profile: profile);

  /// Creates an unknown (initial) state.
  const AuthState.unknown() : this._(status: AuthStatus.unknown);

  /// Creates an unauthenticated state.
  const AuthState.unauthenticated()
      : this._(status: AuthStatus.unauthenticated);

  /// Internal constructor with full control over properties.
  const AuthState._({
    required this.status,
    this.profile,
    this.personalityAnalysis,
    this.personalityFactors,
    this.hasCompletedAssessment = false,
    this.isProfileLoading = false,
    this.profileError,
    this.isLogoutLoading = false,
    this.isDeleteAccountLoading = false,
  });

  /// Current authentication status.
  final AuthStatus status;

  /// Current authenticated user profile (null if logged out).
  final UserEntity? profile;

  /// Personality analysis result (may be null if not yet analyzed).
  final PersonalityAnalysisEntity? personalityAnalysis;

  /// Map of behavioral traits/factors derived from personality analysis.
  final Map<String, dynamic>? personalityFactors;

  /// Whether the user has completed their personality assessment.
  final bool hasCompletedAssessment;

  /// Whether the profile is currently being loaded or refreshed.
  final bool isProfileLoading;

  /// Error message if profile-related operations failed.
  final String? profileError;

  /// Whether logout is in progress.
  final bool isLogoutLoading;

  /// Whether delete account is in progress.
  final bool isDeleteAccountLoading;

  /// Create a new state by copying current values and overriding some.
  AuthState copyWith({
    AuthStatus? status,
    UserEntity? profile,
    PersonalityAnalysisEntity? personalityAnalysis,
    Map<String, dynamic>? personalityFactors,
    bool? hasCompletedAssessment,
    bool? isProfileLoading,
    String? profileError,
    bool? isLogoutLoading,
    bool? isDeleteAccountLoading,
  }) {
    return AuthState._(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      personalityAnalysis: personalityAnalysis ?? this.personalityAnalysis,
      personalityFactors: personalityFactors ?? this.personalityFactors,
      hasCompletedAssessment: hasCompletedAssessment ?? this.hasCompletedAssessment,
      isProfileLoading: isProfileLoading ?? this.isProfileLoading,
      profileError: profileError ?? this.profileError,
      isLogoutLoading: isLogoutLoading ?? this.isLogoutLoading,
      isDeleteAccountLoading:
          isDeleteAccountLoading ?? this.isDeleteAccountLoading,
    );
  }

  /// Update onboarding status of the current profile.
  /// Returns the same state if no profile is available.
  AuthState updateIsOnboarding({required bool isOnboarding}) {
    if (profile == null) return this;
    return copyWith(profile: profile!.copyWith(isOnboarding: isOnboarding));
  }

  @override
  List<Object?> get props => [
        status,
        profile,
        personalityAnalysis,
        personalityFactors,
        hasCompletedAssessment,
        isProfileLoading,
        profileError,
        isLogoutLoading,
        isDeleteAccountLoading,
      ];

  /// Whether the user is authenticated.
  bool get isAuth => status == AuthStatus.authenticated;

  /// Whether the user is unauthenticated.
  bool get isUnauth => status == AuthStatus.unauthenticated;

  /// Whether the auth status is unknown (initial).
  bool get isUnknown => status == AuthStatus.unknown;

  /// Whether the user is still onboarding.
  bool get isOnboarding => profile?.isOnboarding ?? false;

  /// Whether a profile is available.
  bool get hasProfile => profile != null;

  /// Whether there was a profile-related error.
  bool get hasProfileError => profileError != null;

  // -----------------
  // Convenience getters for user profile data
  // -----------------

  String? get userId => profile?.id;
  String? get userName => profile?.name;
  String? get userEmail => profile?.email;
  String? get userPicture => profile?.picture;

  // -----------------
  // Convenience getters for personality data
  // -----------------

  String? get personalityId => personalityAnalysis?.id;
  String? get personalityImage => personalityAnalysis?.discMapImage;
  String? get personalityUserName => personalityAnalysis?.firstWord;
  String? get personalityContent => personalityAnalysis?.withoutFirst;

  @override
  String toString() {
    return 'AuthState(status: $status, '
        'profile: $profile, '
        'personalityAnalysis: $personalityAnalysis, '
        'isProfileLoading: $isProfileLoading, '
        'profileError: $profileError)';
  }
}
