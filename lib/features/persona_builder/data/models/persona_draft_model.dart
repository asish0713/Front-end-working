import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

part 'persona_draft_model.g.dart';

/// Data model for persona draft with Hive caching support
/// Handles JSON serialization/deserialization and local storage
/// Used to cache draft persona data locally and convert between API responses and domain entities
@HiveType(typeId: HiveTypeIds.personaDraft)
class PersonaDraftModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final String? category;

  @HiveField(3)
  final List<TraitDraftModel> traits;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final DateTime updatedAt;

  PersonaDraftModel({
    required this.id,
    this.title,
    this.category,
    required this.traits,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PersonaDraftModel.fromEntity(PersonaDraftEntity entity) {
    return PersonaDraftModel(
      id: entity.id,
      title: entity.title,
      category: entity.category,
      traits: entity.traits
          .map((trait) => TraitDraftModel.fromTrait(trait))
          .toList(),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  PersonaDraftEntity toEntity() {
    return PersonaDraftEntity(
      id: id,
      title: title,
      category: category,
      traits: traits.map((trait) => trait.toTrait()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  PersonaDraftModel copyWith({
    String? id,
    String? title,
    String? category,
    List<TraitDraftModel>? traits,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonaDraftModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      traits: traits ?? this.traits,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@HiveType(typeId: HiveTypeIds.traitDraft)
class TraitDraftModel extends HiveObject {
  @HiveField(0)
  final String left;

  @HiveField(1)
  final String keyLeft;

  @HiveField(2)
  final String right;

  @HiveField(3)
  final String keyRight;

  @HiveField(4)
  final String leftDescription;

  @HiveField(5)
  final String rightDescription;

  @HiveField(6)
  final double value;

  TraitDraftModel({
    required this.left,
    required this.keyLeft,
    required this.right,
    required this.keyRight,
    required this.leftDescription,
    required this.rightDescription,
    required this.value,
  });

  factory TraitDraftModel.fromTrait(TraitModel trait) {
    return TraitDraftModel(
      left: trait.left,
      keyLeft: trait.keyLeft,
      right: trait.right,
      keyRight: trait.keyRight,
      leftDescription: trait.leftDescription,
      rightDescription: trait.rightDescription,
      value: trait.value,
    );
  }

  TraitModel toTrait() {
    return TraitModel(
      left: left,
      keyLeft: keyLeft,
      right: right,
      keyRight: keyRight,
      leftDescription: leftDescription,
      rightDescription: rightDescription,
      value: value,
    );
  }
}
