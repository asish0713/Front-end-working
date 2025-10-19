import 'package:equatable/equatable.dart';

/// Data model for create persona response that extends Equatable
/// Handles JSON serialization/deserialization for persona creation API responses
/// Used in data layer to convert between API responses and domain entities
class CreatePersonaResponseModel extends Equatable {
  final String message;
  final PersonaDataModel data;

  const CreatePersonaResponseModel({
    required this.message,
    required this.data,
  });

  factory CreatePersonaResponseModel.fromJson(Map<String, dynamic> json) {
    return CreatePersonaResponseModel(
      message: json['message'] as String,
      data: PersonaDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  @override
  List<Object?> get props => [message, data];
}

class PersonaDataModel extends Equatable {
  final String id;
  final String title;
  final String category;
  final List<TraitDataModel> traits;
  final bool isDefault;
  final bool isCustom;
  final bool isDeleted;
  final bool isEnabled;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PersonaDataModel({
    required this.id,
    required this.title,
    required this.category,
    required this.traits,
    required this.isDefault,
    required this.isCustom,
    required this.isDeleted,
    required this.isEnabled,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PersonaDataModel.fromJson(Map<String, dynamic> json) {
    return PersonaDataModel(
      id: json['_id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      traits: (json['traits'] as List)
          .map(
            (trait) => TraitDataModel.fromJson(trait as Map<String, dynamic>),
          )
          .toList(),
      isDefault: json['isDefault'] as bool,
      isCustom: json['isCustom'] as bool,
      isDeleted: json['isDeleted'] as bool,
      isEnabled: json['isEnabled'] as bool,
      deletedAt: json['deletedAt'] != null
          ? DateTime.parse(json['deletedAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    category,
    traits,
    isDefault,
    isCustom,
    isDeleted,
    isEnabled,
    deletedAt,
    createdAt,
    updatedAt,
  ];
}

class TraitDataModel extends Equatable {
  final String id;
  final String trait;
  final int value;

  const TraitDataModel({
    required this.id,
    required this.trait,
    required this.value,
  });

  factory TraitDataModel.fromJson(Map<String, dynamic> json) {
    return TraitDataModel(
      id: json['_id'] as String,
      trait: json['trait'] as String,
      value: json['value'] as int,
    );
  }

  @override
  List<Object?> get props => [id, trait, value];
}

class CreatePersonaRequestModel extends Equatable {
  final String title;
  final String category;
  final List<TraitRequestModel> traits;

  const CreatePersonaRequestModel({
    required this.title,
    required this.category,
    required this.traits,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'category': category,
      'traits': traits.map((trait) => trait.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [title, category, traits];
}

class TraitRequestModel extends Equatable {
  final String trait;
  final int value;

  const TraitRequestModel({
    required this.trait,
    required this.value,
  });

  Map<String, dynamic> toJson() {
    return {
      'trait': trait,
      'value': value,
    };
  }

  @override
  List<Object?> get props => [trait, value];
}
