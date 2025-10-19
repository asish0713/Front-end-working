import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/personality_analysis_entity.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/domain/services/auth_event_bus.dart';
import 'package:sona_mobile/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_analysis_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_get_behavioral_traits_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_save_factors_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/update_user_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_profile_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

/// Bloc responsible for handling all authentication-related flows:
/// - Auth status management (login/logout/account deletion)
/// - Profile management (load, refresh, update)
/// - Personality analysis and behavioral traits management
/// - Event bus integration for global auth events
class AuthBloc extends BaseBloc<AuthEvent, AuthState> {
  AuthBloc({
    required GetAuthStatusUseCase getAuthStatusUseCase,
    required UpdateUserProfileUsecase updateUserProfileUsecase,
    required LogoutUseCase logoutUseCase,
    required DeleteAccountUseCase deleteAccountUseCase,
    required GetProfileUseCase getProfileUseCase,
    required GetCachedProfileUseCase getCachedProfileUseCase,
    required PersonalityAnalysisUsecase personalityAnalysisUsecase,
    required PersonalitySaveFactorsUsecase personalitySaveFactorsUsecase,
    required PersonalityGetBehavioralTraitsUsecase
    personalityGetBehavioralTraitsUsecase,
    required AuthEventBus authEventBus,
  }) : _getAuthStatusUseCase = getAuthStatusUseCase,
       _updateUserProfileUsecase = updateUserProfileUsecase,
       _logoutUseCase = logoutUseCase,
       _deleteAccountUseCase = deleteAccountUseCase,
       _getProfileUseCase = getProfileUseCase,
       _getCachedProfileUseCase = getCachedProfileUseCase,
       _personalityAnalysisUsecase = personalityAnalysisUsecase,
       _personalitySaveFactorsUsecase = personalitySaveFactorsUsecase,
       _personalityGetBehavioralTraitsUsecase =
           personalityGetBehavioralTraitsUsecase,
       _authEventBus = authEventBus,
       super(const AuthState.unknown()) {
    // Event handlers
    on<AuthStatusRequested>(_onAuthStatusRequested);
    on<AuthUserProfileUpdated>(_onUserProfileUpdated);
    on<AuthStatusChanged>(_onAuthStatusChanged);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthDeleteAccountRequested>(_onDeleteAccountRequested);
    on<AuthLoadProfileRequested>(_onLoadProfileRequested);
    on<AuthRefreshProfileRequested>(_onRefreshProfileRequested);
    on<AuthPersonalityAnalysisRequested>(_onPersonalityAnalysisRequested);
    on<AuthPersonalitySaveFactorsRequested>(_onPersonalitySaveFactorsRequested);
    on<AuthPersonalityUpdateFactorsRequested>(
      _onPersonalityUpdateFactorsRequested,
    );
    on<AuthPersonalityGetBehavioralTraitsRequested>(
      _onPersonalityGetBehavioralTraitsRequested,
    );
    on<AuthCheckAssessmentStatusRequested>(_onCheckAssessmentStatusRequested);

    // Listen to AuthEventBus for global auth triggers
    _authEventBus.stream.distinct().listen(add);
  }

  /// Use cases
  final GetAuthStatusUseCase _getAuthStatusUseCase;
  final UpdateUserProfileUsecase _updateUserProfileUsecase;
  final LogoutUseCase _logoutUseCase;
  final DeleteAccountUseCase _deleteAccountUseCase;
  final GetProfileUseCase _getProfileUseCase;
  final GetCachedProfileUseCase _getCachedProfileUseCase;
  final PersonalityAnalysisUsecase _personalityAnalysisUsecase;
  final PersonalitySaveFactorsUsecase _personalitySaveFactorsUsecase;
  final PersonalityGetBehavioralTraitsUsecase
  _personalityGetBehavioralTraitsUsecase;
  final AuthEventBus _authEventBus;

  /// Subscription to user profile stream
  StreamSubscription<UserEntity?>? _userSubscription;

  /// Handle auth status request:
  /// - Ensure logout on first app run
  /// - Subscribe to auth status stream
  Future<void> _onAuthStatusRequested(
    AuthStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (await BaseInjection.get<SharedPreferencesHelper>().firstRun) {
      add(AuthLogoutRequested());
      await BaseInjection.get<SharedPreferencesHelper>().saveFirstRun();
    }

    if (_userSubscription != null) return;

    _userSubscription = _getAuthStatusUseCase(
      NoParams(),
    ).listen((profile) => add(AuthStatusChanged(profile)));
  }

  /// Handle changes in auth status:
  /// - If authenticated → load profile, run analysis/traits
  /// - If null → unauthenticated state
  Future<void> _onAuthStatusChanged(
    AuthStatusChanged event,
    Emitter<AuthState> emit,
  ) async {
    if (event.profile != null) {
      emit(state.copyWith(isProfileLoading: true));

      if (event.profile!.linkedinUrl != null) {
        safeAdd(
          AuthPersonalityAnalysisRequested(
            userId: event.profile!.id,
            linkedinUrl: event.profile!.linkedinUrl!,
          ),
        );
      } else {
        emit(state.copyWith(isProfileLoading: false));
      }

      safeAdd(const AuthPersonalityGetBehavioralTraitsRequested());
      safeAdd(const AuthCheckAssessmentStatusRequested());
      emit(AuthState.authenticated(event.profile!));
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  /// Handle logout flow:
  /// - Trigger use case
  /// - Always end in unauthenticated state
  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLogoutLoading: true));

    final result = await _logoutUseCase(NoParams());
    result.fold(
      (_) => emit(const AuthState.unauthenticated()),
      (_) => emit(const AuthState.unauthenticated()),
    );
  }

  /// Handle delete account flow:
  /// - Trigger use case
  /// - Always end in unauthenticated state
  Future<void> _onDeleteAccountRequested(
    AuthDeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isDeleteAccountLoading: true));

    final result = await _deleteAccountUseCase(NoParams());
    result.fold(
      (_) => emit(const AuthState.unauthenticated()),
      (_) => emit(const AuthState.unauthenticated()),
    );
  }

  /// Update user profile preferences
  FutureOr<void> _onUserProfileUpdated(
    AuthUserProfileUpdated event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _updateUserProfileUsecase(
      UpdateUserProfileParams(data: event.preference),
    );

    result.fold(
      (failure) => emit(state.copyWith(profileError: failure.message)),
      (_) {},
    );
  }

  /// Load profile (from API)
  Future<void> _onLoadProfileRequested(
    AuthLoadProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (!state.isAuth) return;

    emit(state.copyWith(isProfileLoading: true));
    final result = await _getProfileUseCase(NoParams());

    result.fold(
      (failure) => emit(
        state.copyWith(isProfileLoading: false, profileError: failure.message),
      ),
      (profile) => emit(
        state.copyWith(isProfileLoading: false, profile: profile),
      ),
    );
  }

  /// Refresh profile:
  /// - Load from cache first
  /// - Then refresh from API
  Future<void> _onRefreshProfileRequested(
    AuthRefreshProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (!state.isAuth) return;

    final cachedResult = await _getCachedProfileUseCase(NoParams());
    cachedResult.fold(
      (_) => add(AuthLoadProfileRequested()),
      (profile) {
        emit(state.copyWith(profile: profile));
        add(AuthLoadProfileRequested());
      },
    );
  }

  /// Request personality analysis (e.g., from LinkedIn URL)
  FutureOr<void> _onPersonalityAnalysisRequested(
    AuthPersonalityAnalysisRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isProfileLoading: true));

    final result = await _personalityAnalysisUsecase(
      PersonalityAnalysisParams(
        userId: event.userId,
        linkedinUrl: event.linkedinUrl,
      ),
    );

    result.fold(
      (_) => emit(state.copyWith(isProfileLoading: false)),
      (analysis) => emit(
        state.copyWith(
          personalityAnalysis: analysis,
          isProfileLoading: false,
        ),
      ),
    );
  }

  /// Save personality factors and update profile preferences
  FutureOr<void> _onPersonalitySaveFactorsRequested(
    AuthPersonalitySaveFactorsRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _personalitySaveFactorsUsecase(
      PersonalitySaveFactorsParams(
        userId: state.userId!,
        behavioralFactors: event.behavioralFactors,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(profileError: failure.message)),
      (_) => safeAdd(AuthUserProfileUpdated(preference: event.preference)),
    );
  }

  /// Update personality factors and refresh traits
  FutureOr<void> _onPersonalityUpdateFactorsRequested(
    AuthPersonalityUpdateFactorsRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _personalitySaveFactorsUsecase(
      PersonalitySaveFactorsParams(
        userId: state.userId!,
        behavioralFactors: event.behavioralFactors,
      ),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          profileError: failure.message,
          isProfileLoading: false,
        ),
      ),
      (_) => safeAdd(const AuthPersonalityGetBehavioralTraitsRequested()),
    );
  }

  /// Get behavioral traits (from API)
  FutureOr<void> _onPersonalityGetBehavioralTraitsRequested(
    AuthPersonalityGetBehavioralTraitsRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _personalityGetBehavioralTraitsUsecase(
      PersonalityGetBehavioralTraitsParams(userId: state.userId!),
    );

    result.fold(
      (_) => {},
      (traits) => emit(state.copyWith(personalityFactors: traits)),
    );
  }

  /// Check assessment status by checking if personality factors exist
  FutureOr<void> _onCheckAssessmentStatusRequested(
    AuthCheckAssessmentStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state.userId == null) return;

    try {
      // Use the existing behavioral traits API to determine assessment status
      final result = await _personalityGetBehavioralTraitsUsecase(
        PersonalityGetBehavioralTraitsParams(userId: state.userId!),
      );

      result.fold(
        // If the API call fails (404), user hasn't completed assessment
        (_) => emit(state.copyWith(hasCompletedAssessment: false)),
        // If we get traits data, user has completed assessment
        (traits) => emit(state.copyWith(
          hasCompletedAssessment: traits.isNotEmpty,
          personalityFactors: traits,
        )),
      );
    } catch (e) {
      // On error, assume assessment not completed
      emit(state.copyWith(hasCompletedAssessment: false));
    }
  }

  /// Cleanup subscriptions when closing bloc
  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}
