part of 'onboarding_bloc.dart';

/// Base class for all onboarding events.
/// Extends [BaseEvent] for consistent event handling.
abstract class OnboardingEvent extends BaseEvent {
  const OnboardingEvent();
}

/// Event for moving to the next onboarding step.
/// Optionally accepts a step increment (default is 1).
class OnboardingNextStep extends OnboardingEvent {
  const OnboardingNextStep({this.step = 1});

  /// Number of steps to move forward.
  final int step;

  @override
  List<Object> get props => [step];
}

/// Event for moving to the previous onboarding step.
class OnboardingPreviousStep extends OnboardingEvent {
  const OnboardingPreviousStep();
}

/// Event for loading onboarding answers into state.
/// Accepts a map of answers to merge.
class OnboardingLoad extends OnboardingEvent {
  const OnboardingLoad({this.answers = const {}});

  /// Answers to merge into onboarding state.
  final Map<String, dynamic> answers;

  @override
  List<Object> get props => [answers];
}

/// Event for completing the onboarding flow.
class OnboardingCompleted extends OnboardingEvent {
  const OnboardingCompleted();
}

/// Event for handling onboarding errors.
/// Accepts an error message.
class OnboardingError extends OnboardingEvent {
  const OnboardingError(this.message);

  /// Error message for the event.
  final String message;

  @override
  List<Object> get props => [message];
}