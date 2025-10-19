// Entity classes for personality analysis and behavioral factors.
// Used for domain logic and equality comparison.

import 'package:equatable/equatable.dart';

// Represents the result of a personality analysis for a user.
class PersonalityAnalysisEntity extends Equatable {
  // Constructor for PersonalityAnalysisEntity.
  const PersonalityAnalysisEntity({
    required this.id,
    required this.discMapImage,
    required this.character,
    required this.behavioralFactors,
  });

  // Unique identifier for the analysis.
  final String id;
  // Image representing the DISC map.
  final String discMapImage;
  // Key personality characteristic.
  final String character;
  // Behavioral factors entity.
  final PersonalityAnalysisSettingEntity behavioralFactors;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    id,
    discMapImage,
    character,
    behavioralFactors,
  ];

  // Returns the first word of the character string.
  String get firstWord => character.split(' ').first;
  // Returns the character string without the first word.
  String get withoutFirst => character.split(' ').skip(1).join(' ');

  // Returns a copy of the entity with updated fields.
  PersonalityAnalysisEntity copyWith({
    String? id,
    String? discMapImage,
    String? character,
    PersonalityAnalysisSettingEntity? behavioralFactors,
  }) {
    return PersonalityAnalysisEntity(
      id: id ?? this.id,
      discMapImage: discMapImage ?? this.discMapImage,
      character: character ?? this.character,
      behavioralFactors: behavioralFactors ?? this.behavioralFactors,
    );
  }

  // String representation for debugging.
  @override
  String toString() {
    return 'PersonalityAnalysisEntity(id: $id, discMapImage: $discMapImage, character: $character, behavioralFactors: $behavioralFactors)';
  }
}

// Entity for behavioral factors in personality analysis.
class PersonalityAnalysisSettingEntity extends Equatable {
  // Constructor for PersonalityAnalysisSettingEntity.
  const PersonalityAnalysisSettingEntity({
    required this.trustLevel,
    required this.optimism,
    required this.supportiveness,
    required this.expressiveness,
    required this.deliberation,
    required this.autonomy,
    required this.riskTolerance,
  });

  // Trust level factor.
  final int trustLevel;
  // Optimism factor.
  final int optimism;
  // Supportiveness factor.
  final int supportiveness;
  // Expressiveness factor.
  final int expressiveness;
  // Deliberation factor.
  final int deliberation;
  // Autonomy factor.
  final int autonomy;
  // Risk tolerance factor.
  final int riskTolerance;

  // Converts the entity to a list of values.
  List<dynamic> toList() {
    return [
      trustLevel,
      optimism,
      supportiveness,
      expressiveness,
      deliberation,
      autonomy,
      riskTolerance,
    ];
  }

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [
    trustLevel,
    optimism,
    supportiveness,
    expressiveness,
    deliberation,
    autonomy,
    riskTolerance,
  ];

  // String representation for debugging.
  @override
  String toString() {
    return 'PersonalityAnalysisSettingEntity(trustLevel: $trustLevel, optimism: $optimism, supportiveness: $supportiveness, expressiveness: $expressiveness, deliberation: $deliberation, autonomy: $autonomy, riskTolerance: $riskTolerance)';
  }
}