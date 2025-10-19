import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_incomplete_personas_count_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_incomplete_personas_count_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_state.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_all_drafts_use_case.dart';
import 'dart:async';

class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required this.getProfileUseCase,
    required this.getCachedProfileUseCase,
    required this.getIncompletePersonasCountUseCase,
    required this.getCachedIncompletePersonasCountUseCase,
    required this.getAllDraftsUseCase,
    required this.authBloc,
  }) : super(const ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<LoadCachedProfileEvent>(_onLoadCachedProfile);
    on<RefreshProfileEvent>(_onRefreshProfile);
    on<LoadIncompletePersonasEvent>(_onLoadIncompletePersonas);
    on<RefreshIncompletePersonasEvent>(_onRefreshIncompletePersonas);
    on<NavigateToSectionEvent>(_onNavigateToSection);

    // Listen to AuthBloc for profile data
    _authBlocSubscription = authBloc.stream.listen((authState) {
      if (authState.hasProfile && authState.profile != null) {
        // Trigger LoadProfileEvent to update state
        add(const LoadProfileEvent());
      }
    });
  }
  final GetProfileUseCase getProfileUseCase;
  final GetCachedProfileUseCase getCachedProfileUseCase;
  final GetIncompletePersonasCountUseCase getIncompletePersonasCountUseCase;
  final GetCachedIncompletePersonasCountUseCase
  getCachedIncompletePersonasCountUseCase;
  final GetAllDraftsUseCase getAllDraftsUseCase;
  final AuthBloc authBloc;
  StreamSubscription<AuthState>? _authBlocSubscription;

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      ProfileLoading(
        profile: state.profile,
        incompletePersonasCount: state.incompletePersonasCount,
      ),
    );

    final result = await getProfileUseCase(NoParams());

    result.fold(
      (failure) => emit(
        ProfileError(
          profile: state.profile,
          incompletePersonasCount: state.incompletePersonasCount,
          message: failure.message,
        ),
      ),
      (profile) => emit(
        ProfileLoaded(
          profile: profile,
          incompletePersonasCount: state.incompletePersonasCount,
        ),
      ),
    );
  }

  Future<void> _onLoadCachedProfile(
    LoadCachedProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      ProfileLoading(
        profile: state.profile,
        incompletePersonasCount: state.incompletePersonasCount,
      ),
    );

    final result = await getCachedProfileUseCase(NoParams());

    result.fold(
      (failure) => emit(
        state.profile != null
            ? ProfileLoaded(
                profile: state.profile!,
                incompletePersonasCount: state.incompletePersonasCount,
              )
            : ProfileError(
                profile: state.profile,
                incompletePersonasCount: state.incompletePersonasCount,
                message: failure.message,
              ),
      ),
      (profile) => emit(
        ProfileLoaded(
          profile: profile,
          incompletePersonasCount: state.incompletePersonasCount,
        ),
      ),
    );
  }

  Future<void> _onRefreshProfile(
    RefreshProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    add(const LoadProfileEvent());
  }

  Future<void> _onLoadIncompletePersonas(
    LoadIncompletePersonasEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final result = await getAllDraftsUseCase(NoParams());
      result.fold(
        (failure) {
          // Keep current state but log error
          print('Failed to load drafts: ${failure.message}');
        },
        (drafts) {
          final count = drafts.length;
          if (state is ProfileLoaded) {
            emit(
              (state as ProfileLoaded).copyWith(
                incompletePersonasCount: count,
                incompleteDrafts: drafts,
              ),
            );
          } else if (state is ProfileLoading) {
            emit(
              ProfileLoading(
                profile: state.profile,
                incompletePersonasCount: count,
                incompleteDrafts: drafts,
              ),
            );
          } else if (state is ProfileError) {
            emit(
              ProfileError(
                profile: state.profile,
                incompletePersonasCount: count,
                message: (state as ProfileError).message!,
              ),
            );
          } else if (state is ProfileInitial) {
            // For initial state, we can't update count since it doesn't accept parameters
            // Just keep the current state

            emit(
              ProfileInitial(
                incompletePersonasCount: count,
                incompleteDrafts: drafts,
              ),
            );
          } else {
            // For any other state, just keep current state
            print('initial state');
          }
        },
      );
    } catch (e) {
      print('Error loading incomplete personas: $e');
    }
  }

  Future<void> _onRefreshIncompletePersonas(
    RefreshIncompletePersonasEvent event,
    Emitter<ProfileState> emit,
  ) async {
    // Same as load but force refresh
    await _onLoadIncompletePersonas(
      const LoadIncompletePersonasEvent(),
      emit,
    );
  }

  void _onNavigateToSection(
    NavigateToSectionEvent event,
    Emitter<ProfileState> emit,
  ) {
    // TODO: Implement navigation logic
    // This will be handled by the UI layer for now
  }

  @override
  Future<void> close() {
    _authBlocSubscription?.cancel();
    return super.close();
  }
}
