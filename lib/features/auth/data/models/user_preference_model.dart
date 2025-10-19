// Model for representing user preferences and personality traits, including Hive integration and conversion utilities.

import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

part 'user_preference_model.g.dart';

// HiveType annotation for storing UserPreferenceModel in Hive database.
@HiveType(typeId: HiveTypeIds.userPreference)
class UserPreferenceModel extends HiveObject {
  // Constructs a UserPreferenceModel with all required fields.
  UserPreferenceModel({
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

  // Creates a UserPreferenceModel from a JSON map.
  factory UserPreferenceModel.fromJson(Map<String, dynamic> json) {
    return UserPreferenceModel(
      roles: List<String>.from(json['roles'] as List),
      traits: List<String>.from(json['traits'] as List),
      isConfident: List<bool>.from(json['isConfident'] as List),
      isClear: List<bool>.from(json['isClear'] as List),
      isGrounded: List<bool>.from(json['isGrounded'] as List),
      isEmpathetic: List<bool>.from(json['isEmpathetic'] as List),
      isWarm: List<bool>.from(json['isWarm'] as List),
      personalityTraitsSetting: PersonalityTraitsSettingModel.fromJson(
        json['personalityTraitsSetting'] as Map<String, dynamic>,
      ),
      communicatePlatforms: List<String>.from(
        json['communicatePlatforms'] as List,
      ),
    );
  }

  // Creates a UserPreferenceModel from a UserPreferenceEntity.
  factory UserPreferenceModel.fromEntity(UserPreferenceEntity entity) {
    return UserPreferenceModel(
      roles: entity.roles,
      traits: entity.traits,
      isConfident: entity.isConfident,
      isClear: entity.isClear,
      isGrounded: entity.isGrounded,
      isEmpathetic: entity.isEmpathetic,
      isWarm: entity.isWarm,
      personalityTraitsSetting: PersonalityTraitsSettingModel.fromEntity(
        entity.personalityTraitsSetting,
      ),
      communicatePlatforms: entity.communicatePlatforms,
    );
  }

  // List of user roles.
  @HiveField(0)
  final List<String> roles;

  // List of user traits.
  @HiveField(1)
  final List<String> traits;

  // List indicating if the user is confident.
  @HiveField(2)
  final List<bool> isConfident;

  // List indicating if the user is clear.
  @HiveField(3)
  final List<bool> isClear;

  // List indicating if the user is grounded.
  @HiveField(4)
  final List<bool> isGrounded;

  // List indicating if the user is empathetic.
  @HiveField(5)
  final List<bool> isEmpathetic;

  // List indicating if the user is warm.
  @HiveField(6)
  final List<bool> isWarm;

  // Personality traits settings for the user.
  @HiveField(7)
  final PersonalityTraitsSettingModel personalityTraitsSetting;

  // List of communication platforms used by the user.
  @HiveField(8)
  final List<String> communicatePlatforms;

  // Converts the UserPreferenceModel to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'roles': roles,
      'traits': traits,
      'isConfident': isConfident,
      'isClear': isClear,
      'isGrounded': isGrounded,
      'isEmpathetic': isEmpathetic,
      'isWarm': isWarm,
      'personalityTraitsSetting': personalityTraitsSetting.toJson(),
      'communicatePlatforms': communicatePlatforms,
    };
  }

  // Converts the UserPreferenceModel to a UserPreferenceEntity.
  UserPreferenceEntity toEntity() {
    return UserPreferenceEntity(
      roles: roles,
      traits: traits,
      isConfident: isConfident,
      isClear: isClear,
      isGrounded: isGrounded,
      isEmpathetic: isEmpathetic,
      isWarm: isWarm,
      personalityTraitsSetting: personalityTraitsSetting.toEntity(),
      communicatePlatforms: communicatePlatforms,
    );
  }
}

// HiveType annotation for storing PersonalityTraitsSettingModel in Hive database.
@HiveType(typeId: HiveTypeIds.personalityTraitsSetting)
class PersonalityTraitsSettingModel extends HiveObject {
  // Constructs a PersonalityTraitsSettingModel with all required trait values.
  PersonalityTraitsSettingModel({
    required this.trustingSkeptical,
    required this.optimisticPragmatic,
    required this.supportingDominant,
    required this.matterOfFactExpressive,
    required this.deliberatePastPaced,
    required this.autonomousCollaborative,
    required this.riskTolerantRiskAverse,
  });

  // Creates a PersonalityTraitsSettingModel from an entity.
  factory PersonalityTraitsSettingModel.fromEntity(
    PersonalityTraitsSettingEntity entity,
  ) {
    return PersonalityTraitsSettingModel(
      trustingSkeptical: entity.trustingSkeptical,
      optimisticPragmatic: entity.optimisticPragmatic,
      supportingDominant: entity.supportingDominant,
      matterOfFactExpressive: entity.matterOfFactExpressive,
      deliberatePastPaced: entity.deliberatePastPaced,
      autonomousCollaborative: entity.autonomousCollaborative,
      riskTolerantRiskAverse: entity.riskTolerantRiskAverse,
    );
  }

  // Creates a PersonalityTraitsSettingModel from a JSON map.
  factory PersonalityTraitsSettingModel.fromJson(Map<String, dynamic> json) {
    return PersonalityTraitsSettingModel(
      trustingSkeptical: (json['trusting-skeptical'] ?? 0) as int,
      optimisticPragmatic: (json['optimistic-pragmatic'] ?? 0) as int,
      supportingDominant: (json['supporting-dominant'] ?? 0) as int,
      matterOfFactExpressive: (json['matterOfFact-expressive'] ?? 0) as int,
      deliberatePastPaced: (json['deliberate-fastPaced'] ?? 0) as int,
      autonomousCollaborative: (json['autonomous-collaborative'] ?? 0) as int,
      riskTolerantRiskAverse: (json['riskTolerant-riskAverse'] ?? 0) as int,
    );
  }

  // Trusting vs. skeptical trait value.
  @HiveField(0)
  final int trustingSkeptical;

  // Optimistic vs. pragmatic trait value.
  @HiveField(1)
  final int optimisticPragmatic;

  // Supporting vs. dominant trait value.
  @HiveField(2)
  final int supportingDominant;

  // Matter-of-fact vs. expressive trait value.
  @HiveField(3)
  final int matterOfFactExpressive;

  // Deliberate vs. fast-paced trait value.
  @HiveField(4)
  final int deliberatePastPaced;

  // Autonomous vs. collaborative trait value.
  @HiveField(5)
  final int autonomousCollaborative;

  // Risk-tolerant vs. risk-averse trait value.
  @HiveField(6)
  final int riskTolerantRiskAverse;

  // Converts the PersonalityTraitsSettingModel to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'trusting-skeptical': trustingSkeptical,
      'optimistic-pragmatic': optimisticPragmatic,
      'supporting-dominant': supportingDominant,
      'matterOfFact-expressive': matterOfFactExpressive,
      'deliberate-fastPaced': deliberatePastPaced,
      'autonomous-collaborative': autonomousCollaborative,
      'riskTolerant-riskAverse': riskTolerantRiskAverse,
    };
  }

  // Converts the PersonalityTraitsSettingModel to a PersonalityTraitsSettingEntity.
  PersonalityTraitsSettingEntity toEntity() {
    return PersonalityTraitsSettingEntity(
      trustingSkeptical: trustingSkeptical,
      optimisticPragmatic: optimisticPragmatic,
      supportingDominant: supportingDominant,
      matterOfFactExpressive: matterOfFactExpressive,
      deliberatePastPaced: deliberatePastPaced,
      autonomousCollaborative: autonomousCollaborative,
      riskTolerantRiskAverse: riskTolerantRiskAverse,
    );
  }
}