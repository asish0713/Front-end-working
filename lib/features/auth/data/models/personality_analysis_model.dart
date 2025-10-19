// Model and utility classes for handling personality analysis data.
// Includes conversion between entity, model, and JSON representations.

import 'package:sona_mobile/features/auth/domain/entities/personality_analysis_entity.dart';

// PersonalityAnalysisModel extends the entity to add JSON and model conversion logic.
class PersonalityAnalysisModel extends PersonalityAnalysisEntity {
  // Constructs a PersonalityAnalysisModel with required fields.
  const PersonalityAnalysisModel({
    required this.id,
    required this.discMapImage,
    required this.character,
    required this.behavioralFactors,
  }) : super(
         id: id,
         discMapImage: discMapImage,
         character: character,
         behavioralFactors: behavioralFactors,
       );

  // Creates a model from an entity.
  factory PersonalityAnalysisModel.fromEntity(
    PersonalityAnalysisEntity entity,
  ) {
    return PersonalityAnalysisModel(
      id: entity.id,
      discMapImage: entity.discMapImage,
      character: entity.character,
      behavioralFactors: PersonalityTraitsSettingModel.fromEntity(
        entity.behavioralFactors,
      ),
    );
  }

  // Creates a model from a JSON map.
  factory PersonalityAnalysisModel.fromJson(Map<String, dynamic> json) {
    return PersonalityAnalysisModel(
      id: json['id'] as String,
      discMapImage: (json['discMapImage'] ?? '') as String,
      character: (json['summary']['key_characteristics'][0] ?? '') as String,
      behavioralFactors: PersonalityTraitsSettingModel.fromJson(
        (json['behavioralFactors'] ?? {}) as Map<String, dynamic>,
      ),
    );
  }

  // Unique identifier for the analysis.
  final String id;
  // Image representing the DISC map.
  final String discMapImage;
  // Key personality characteristic.
  final String character;
  // Behavioral factors as a model.
  final PersonalityTraitsSettingModel behavioralFactors;

  // Converts the model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'discMapImage': discMapImage,
      'character': character,
      'behavioralFactors': discMapImage, // Note: This may be a bug, should be behavioralFactors.toJson()
    };
  }

  // Converts the model back to an entity.
  PersonalityAnalysisEntity toEntity() {
    return PersonalityAnalysisEntity(
      id: id,
      discMapImage: discMapImage,
      character: character,
      behavioralFactors: behavioralFactors.toEntity(),
    );
  }
}

// Model for behavioral factors, extends the entity for conversion logic.
class PersonalityTraitsSettingModel extends PersonalityAnalysisSettingEntity {
  // Constructs the model with all required behavioral factors.
  const PersonalityTraitsSettingModel({
    required super.trustLevel,
    required super.optimism,
    required super.supportiveness,
    required super.expressiveness,
    required super.deliberation,
    required super.autonomy,
    required super.riskTolerance,
  });

  // Creates a model from an entity.
  factory PersonalityTraitsSettingModel.fromEntity(
    PersonalityAnalysisSettingEntity entity,
  ) {
    return PersonalityTraitsSettingModel(
      trustLevel: entity.trustLevel,
      optimism: entity.optimism,
      supportiveness: entity.supportiveness,
      expressiveness: entity.expressiveness,
      deliberation: entity.deliberation,
      autonomy: entity.autonomy,
      riskTolerance: entity.riskTolerance,
    );
  }

  // Creates a model from a JSON map.
  factory PersonalityTraitsSettingModel.fromJson(Map<String, dynamic> json) {
    return PersonalityTraitsSettingModel(
      trustLevel: (json['trust_level'] ?? 0) as int,
      optimism: (json['optimism'] ?? 0) as int,
      supportiveness: (json['supportiveness'] ?? 0) as int,
      expressiveness: (json['expressiveness'] ?? 0) as int,
      deliberation: (json['deliberation'] ?? 0) as int,
      autonomy: (json['autonomy'] ?? 0) as int,
      riskTolerance: (json['risk_tolerance'] ?? 0) as int,
    );
  }

  // Converts the model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'trust_level': trustLevel,
      'optimism': optimism,
      'supportiveness': supportiveness,
      'expressiveness': expressiveness,
      'deliberation': deliberation,
      'autonomy': autonomy,
      'risk_tolerance': riskTolerance,
    };
  }

  // Converts the model back to an entity.
  PersonalityAnalysisSettingEntity toEntity() {
    return PersonalityAnalysisSettingEntity(
      trustLevel: trustLevel,
      optimism: optimism,
      supportiveness: supportiveness,
      expressiveness: expressiveness,
      deliberation: deliberation,
      autonomy: autonomy,
      riskTolerance: riskTolerance,
    );
  }
}