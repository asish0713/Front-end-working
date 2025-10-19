import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/chip_entity.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/communication_app.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

/// Bloc for managing onboarding flow and state.
/// Handles navigation between steps, state caching/restoration, and completion logic.
class OnboardingBloc extends BaseBloc<OnboardingEvent, OnboardingState> {
  /// Creates an [OnboardingBloc] with required dependencies.
  OnboardingBloc({
    required AuthBloc authBloc,
    required SharedPreferencesHelper sharedPreferencesHelper,
  }) : _authBloc = authBloc,
       _sharedPreferencesHelper = sharedPreferencesHelper,
       super(const OnboardingState()) {
    // Register event handlers.
    on<OnboardingNextStep>(_onNextStep);
    on<OnboardingPreviousStep>(_onPreviousStep);
    on<OnboardingLoad>(_onLoad);
    on<OnboardingCompleted>(_onCompleted);
    on<OnboardingError>(_onError);

    add(const OnboardingLoad()); // Load cached onboarding state on initialization.
  }

  /// Reference to authentication bloc for profile updates.
  final AuthBloc _authBloc;

  /// Helper for shared preferences storage.
  final SharedPreferencesHelper _sharedPreferencesHelper;

  /// Saves current onboarding state to SharedPreferences.
  Future<void> _cacheState(OnboardingState state) async {
    await _sharedPreferencesHelper.saveOnboardingData(
      jsonEncode(state.toJson()),
    );
    debugPrint('Onboarding State ${jsonEncode(state.toJson())}');
  }

  /// Restores onboarding state from SharedPreferences on bloc start.
  /// Handles loading onboarding answers and merging them into state.
  FutureOr<void> _onNextStep(
    OnboardingNextStep event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.currentStep < Mocks.onboardingSteps.length - 1) {
      final maxIndex = Mocks.onboardingSteps.length - 1;
  final desiredIndex = state.currentStep + event.step;
  final targetIndex = desiredIndex.clamp(0, maxIndex);
  final actualStep = targetIndex - state.currentStep;

      var historyStep = actualStep;
      if (historyStep == 1) {
        final currentType =
            Mocks.onboardingSteps[state.currentStep].type;
        final nextType = Mocks.onboardingSteps[targetIndex].type;

        if (currentType == OnboardingStepType.personalityTraitsSetting &&
            nextType == OnboardingStepType.personalityTraitsEdit) {
          historyStep = 2;
        }
      }

      final newState = state.copyWith(
        currentStep: targetIndex,
        historyStep: historyStep,
      );
      emit(newState);
      await _cacheState(newState);
    } else {
      emit(state.copyWith(isLoading: true));
      _handleUpdateProfile();
    }
  }

  /// Handles moving to the previous onboarding step.
  FutureOr<void> _onPreviousStep(
    OnboardingPreviousStep event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.currentStep > 0) {
      final maxIndex = Mocks.onboardingSteps.length - 1;
      var targetIndex =
          (state.currentStep - state.historyStep).clamp(0, maxIndex);

      if (targetIndex >= 0 &&
          Mocks.onboardingSteps[targetIndex].type ==
              OnboardingStepType.personalityTraitsSetting) {
        targetIndex = (targetIndex - 1).clamp(0, maxIndex);
      }

      final stepDelta = state.currentStep - targetIndex;

      final newState = state.copyWith(
        currentStep: targetIndex,
        historyStep: stepDelta,
      );
      emit(newState);
      await _cacheState(newState);
    }
  }

  /// Handles loading onboarding answers and merging them into state.
  FutureOr<void> _onLoad(
    OnboardingLoad event,
    Emitter<OnboardingState> emit,
  ) async {
    // First try to restore cached state
    final json = await _sharedPreferencesHelper.onboardingData;
    if (json != null) {
      final restored = OnboardingState.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      );
      emit(restored);
      return;
    }
    
    // If no cached state, merge provided answers
    final newState = state.copyWith(
      answers: {...state.answers, ...event.answers},
    );
    emit(newState);
    await _cacheState(newState);
  }

  /// Handles completion of onboarding and clears cached data.
  FutureOr<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(const OnboardingState());
    await _sharedPreferencesHelper.clearOnboardingData();
  }

  /// Handles onboarding error and resets loading state.
  FutureOr<void> _onError(
    OnboardingError event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(isLoading: false));
  }

  /// Handles updating the user profile with onboarding data.
  FutureOr<void> _handleUpdateProfile() {
    final dataPreference = state.dataPreference;
    final behavioralFactors = Map<String, dynamic>.from(
      dataPreference[ApiKeys.preference][ApiKeys.behavioralFactors]
          as Map<String, dynamic>,
    );

    // Remove behavioral factors from preference before saving.
    dataPreference.remove(ApiKeys.behavioralFactors);

    // Dispatch event to save personality factors in auth bloc.
    _authBloc.add(
      AuthPersonalitySaveFactorsRequested(
        preference: dataPreference,
        behavioralFactors: behavioralFactors,
      ),
    );
  }
}