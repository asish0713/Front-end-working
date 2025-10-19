// Entity classes for user, user preferences, personality traits, and subscription.
// Used for domain logic and equality comparison.

import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';

// Represents a user in the domain layer.
class UserEntity extends Equatable {
  // Constructs a UserEntity with required and optional fields.
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.preference,
    this.subscription,
    this.picture,
    this.linkedinUrl,
    this.isOnboarding = false,
  });

  // Unique user ID.
  final String id;
  // User's name.
  final String name;
  // User's email.
  final String email;
  // User's preferences.
  final UserPreferenceEntity? preference;
  // User's subscription details.
  final SubscriptionEntity? subscription;
  // User's profile picture URL.
  final String? picture;
  // User's LinkedIn profile URL.
  final String? linkedinUrl;
  // Whether the user is onboarding.
  final bool isOnboarding;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    id,
    name,
    email,
    preference,
    subscription,
    picture,
    linkedinUrl,
    isOnboarding,
  ];

  // Returns a copy of the entity with updated fields.
  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    UserPreferenceEntity? preference,
    SubscriptionEntity? subscription,
    String? picture,
    String? linkedinUrl,
    bool? isOnboarding,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      preference: preference ?? this.preference,
      subscription: subscription ?? this.subscription,
      picture: picture ?? this.picture,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      isOnboarding: isOnboarding ?? this.isOnboarding,
    );
  }

  // Generates a deeplink for the user.
  String get deeplink => '${Endpoints.deeplinkDomain}?user_id=$id';
}

// Entity for user preferences.
class UserPreferenceEntity extends Equatable {
  // Constructs a UserPreferenceEntity with all required fields.
  const UserPreferenceEntity({
    required this.roles,
    required this.traits,
    required this.isConfident,
    required this.isClear,
    required this.isGrounded,
    required this.isEmpathetic,
    required this.isWarm,
    required this.personalityTraitsSetting,
    required this.communicatePlatforms,
  });

  // List of user roles.
  final List<String> roles;
  // List of user traits.
  final List<String> traits;
  // List indicating if the user is confident.
  final List<bool> isConfident;
  // List indicating if the user is clear.
  final List<bool> isClear;
  // List indicating if the user is grounded.
  final List<bool> isGrounded;
  // List indicating if the user is empathetic.
  final List<bool> isEmpathetic;
  // List indicating if the user is warm.
  final List<bool> isWarm;
  // Personality traits settings for the user.
  final PersonalityTraitsSettingEntity personalityTraitsSetting;
  // List of communication platforms used by the user.
  final List<String> communicatePlatforms;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    roles,
    traits,
    isConfident,
    isClear,
    isGrounded,
    isEmpathetic,
    isWarm,
    personalityTraitsSetting,
    communicatePlatforms,
  ];
}

// Entity for personality traits settings.
class PersonalityTraitsSettingEntity extends Equatable {
  // Constructs a PersonalityTraitsSettingEntity with all required trait values.
  const PersonalityTraitsSettingEntity({
    required this.trustingSkeptical,
    required this.optimisticPragmatic,
    required this.supportingDominant,
    required this.matterOfFactExpressive,
    required this.deliberatePastPaced,
    required this.autonomousCollaborative,
    required this.riskTolerantRiskAverse,
  });

  // Trusting vs. skeptical trait value.
  final int trustingSkeptical;
  // Optimistic vs. pragmatic trait value.
  final int optimisticPragmatic;
  // Supporting vs. dominant trait value.
  final int supportingDominant;
  // Matter-of-fact vs. expressive trait value.
  final int matterOfFactExpressive;
  // Deliberate vs. fast-paced trait value.
  final int deliberatePastPaced;
  // Autonomous vs. collaborative trait value.
  final int autonomousCollaborative;
  // Risk-tolerant vs. risk-averse trait value.
  final int riskTolerantRiskAverse;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    trustingSkeptical,
    optimisticPragmatic,
    supportingDominant,
    matterOfFactExpressive,
    deliberatePastPaced,
    autonomousCollaborative,
    riskTolerantRiskAverse,
  ];
}

// Entity for subscription details.
class SubscriptionEntity extends Equatable {
  // Constructs a SubscriptionEntity with all required fields.
  const SubscriptionEntity({
    required this.id,
    required this.plan,
    required this.status,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.cancelAtPeriodEnd,
    required this.amount,
    required this.currency,
    this.trialStart,
    this.trialEnd,
    required this.isActive,
  });

  // Unique subscription ID.
  final String id;
  // Name of the subscription plan.
  final String plan;
  // Current status of the subscription.
  final String status;
  // Start date of the current billing period.
  final DateTime currentPeriodStart;
  // End date of the current billing period.
  final DateTime currentPeriodEnd;
  // Indicates if the subscription will be cancelled at the end of the period.
  final bool cancelAtPeriodEnd;
  // Amount charged for the subscription.
  final int amount;
  // Currency of the subscription amount.
  final String currency;
  // Optional start date of the trial period.
  final DateTime? trialStart;
  // Optional end date of the trial period.
  final DateTime? trialEnd;
  // Indicates if the subscription is currently active.
  final bool isActive;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    id,
    plan,
    status,
    currentPeriodStart,
    currentPeriodEnd,
    cancelAtPeriodEnd,
    amount,
    currency,
    trialStart,
    trialEnd,
    isActive,
  ];
}