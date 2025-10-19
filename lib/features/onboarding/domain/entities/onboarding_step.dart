/// Enum representing the different steps in the onboarding flow.
/// Each value corresponds to a specific onboarding screen or action.
enum OnboardingStepType {
  personalityTraitsChart,
  personalityTraitsSetting,
  personalityTraitsEdit,
  roles,
  traits,
  confident,
  clear,
  grounded,
  empathetic,
  warm,
  communicatePlatforms,
  // voiceWakeup,
  // voiceCustomWakeup,
  // voiceTrainSona,
  // voiceAvatar,
  // voiceAvatarList,
  // voiceAvatarReview,
  // voiceAvatarChoose,
  sonaReady,
  sonaCompleted,
}

/// Model representing a single onboarding step.
/// Contains the step type, image asset, and optional title.
/// Provides utility getters for UI logic.
class OnboardingStep {
  /// Creates an [OnboardingStep] with required type and image, and optional title.
  OnboardingStep({
    required this.type,
    required this.image,
    this.title,
  });

  /// Optional title for the onboarding step.
  final String? title;

  /// The type of onboarding step.
  final OnboardingStepType type;

  /// Image asset associated with the step.
  final String image;

  /// Returns true if this step is a previous step and should show a title.
  bool get isPrevStep =>
      isShowTitle &&
      type != OnboardingStepType.personalityTraitsSetting;
      // type != OnboardingStepType.voiceAvatarList &&


  /// Returns true if the title should be shown for this step.
  bool get isShowTitle =>
      // type != OnboardingStepType.voiceWakeup &&
      // type != OnboardingStepType.voiceAvatar &&
      type != OnboardingStepType.sonaReady &&
      type != OnboardingStepType.sonaCompleted;

  /// Returns true if this step is a training step.
  bool get isTrain =>
      // type == OnboardingStepType.voiceTrainSona ||
      // type == OnboardingStepType.voiceAvatarReview ||
      // type == OnboardingStepType.voiceAvatarChoose ||
      false;

  /// Returns true if this step is the personality traits edit step.
  bool get isEditTrain => type == OnboardingStepType.personalityTraitsEdit;
}