part of 'onboarding_bloc.dart';

/// Decodes dynamic values from JSON to their respective model/entity.
/// Handles decoding for TraitModel, ChipEntity, CommunicationApp, and lists.
dynamic _decode(dynamic v) {
  if (v is Map<String, dynamic> && v.containsKey('type')) {
    switch (v['type']) {
      case 'TraitModel':
        return TraitModel.fromJson(v);
      case 'ChipEntity':
        return ChipEntity.fromJson(v);
      case 'CommunicationApp':
        return CommunicationApp.fromJson(v);
    }
  } else if (v is List) {
    return v.map(_decode).toList();
  }
  return v;
}

/// State class for onboarding flow.
/// Stores loading status, current step, history step, and answers.
class OnboardingState extends BaseState {
  /// Creates an [OnboardingState] with optional initial values.
  const OnboardingState({
    this.isLoading = false,
    this.currentStep = 0,
    this.historyStep = 1,
    this.answers = const {},
  });

  /// Factory constructor to create [OnboardingState] from JSON.
  factory OnboardingState.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> decodeMap(Map<String, dynamic>? input) {
      if (input == null) return {};
      return input.map((k, v) => MapEntry(k, _decode(v)));
    }

    return OnboardingState(
      currentStep: (json['currentStep'] ?? 0) as int,
      historyStep: (json['historyStep'] ?? 1) as int,
      answers: decodeMap(json['answers'] as Map<String, dynamic>?),
      isLoading: (json['isLoading'] ?? false) as bool,
    );
  }

  /// Indicates if onboarding is loading.
  final bool isLoading;

  /// Current onboarding step index.
  final int currentStep;

  /// Step history for navigation.
  final int historyStep;

  /// Answers collected during onboarding.
  final Map<String, dynamic> answers;

  /// Returns a copy of this state with updated fields.
  OnboardingState copyWith({
    bool? isLoading,
    int? currentStep,
    int? historyStep,
    Map<String, dynamic>? answers,
  }) {
    return OnboardingState(
      isLoading: isLoading ?? this.isLoading,
      currentStep: currentStep ?? this.currentStep,
      historyStep: historyStep ?? this.historyStep,
      answers: answers ?? this.answers,
    );
  }

  /// Converts this state to JSON for persistence.
  Map<String, dynamic> toJson() => {
    'currentStep': currentStep,
    'historyStep': historyStep,
    'answers': answers,
  };

  /// String representation for debugging.
  @override
  String toString() {
    return 'OnboardingLoaded(currentStep: $currentStep, historyStep: $historyStep, answers: $answers)';
  }

  /// Equatable props for state comparison.
  @override
  List<Object> get props => [isLoading, currentStep, historyStep, answers];
}

/// Extension for extracting and formatting onboarding answers as preference data.
/// Used for preparing data to update user profile.
extension OnboardingDataPreference on OnboardingState {
  /// Returns a formatted map of onboarding answers for profile update.
  Map<String, dynamic> get dataPreference {
    final data = Map<String, dynamic>.from(answers)
      ..remove(ApiKeys.avatarName)
      ..remove(ApiKeys.customCall);

    final personalityTraitsSetting = <String, dynamic>{};
    final behavioralFactors = <String, dynamic>{};
    final roles = List<ChipEntity>.from((data[ApiKeys.roles] ?? []) as List);
    final traits = List<ChipEntity>.from((data[ApiKeys.traits] ?? []) as List);
    final traitsSetting = List<TraitModel>.from(
      (data[ApiKeys.personalityTraitsSetting] ?? []) as List,
    );
    final communicatePlatforms = List<CommunicationApp>.from(
      (data[ApiKeys.communicatePlatforms] ?? []) as List,
    );

    // Extract selected roles and traits as titles.
    data[ApiKeys.roles] = roles
        .where((element) => element.selected)
        .toList()
        .map<String>((e) => e.title)
        .toList();

    data[ApiKeys.traits] = traits
        .where((element) => element.selected)
        .toList()
        .map<String>((e) => e.title)
        .toList();

    // Extract communication platform names.
    data[ApiKeys.communicatePlatforms] = communicatePlatforms
        .map<String>((e) => e.name)
        .toList();

    // Map trait settings to personality and behavioral factors.
    for (final trait in traitsSetting) {
      final value = (trait.value * 100).toInt();
      personalityTraitsSetting.addAll({
        trait.keyLeft: value,
      });
      behavioralFactors.addAll({
        trait.keyRight: value,
      });
    }

    data[ApiKeys.personalityTraitsSetting] = personalityTraitsSetting;
    data[ApiKeys.behavioralFactors] = behavioralFactors;

    debugPrint('Onboarding data: $data');

    return {ApiKeys.preference: data};
  }
}