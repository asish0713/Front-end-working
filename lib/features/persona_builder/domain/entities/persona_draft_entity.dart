import 'package:equatable/equatable.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Domain entity representing a persona draft
/// Contains draft data for persona creation including title, category, and traits
/// Used in domain layer for business logic and state management
class PersonaDraftEntity extends Equatable {
  final String id;
  final String? title;
  final String? category;
  final List<TraitModel> traits;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PersonaDraftEntity({
    required this.id,
    this.title,
    this.category,
    required this.traits,
    required this.createdAt,
    required this.updatedAt,
  });

  PersonaDraftEntity copyWith({
    String? id,
    String? title,
    String? category,
    List<TraitModel>? traits,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonaDraftEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      traits: traits ?? this.traits,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    category,
    traits,
    createdAt,
    updatedAt,
  ];
}
