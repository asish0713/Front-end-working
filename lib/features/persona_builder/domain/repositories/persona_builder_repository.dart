import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_builder_entity.dart';

/// Repository interface for PersonaBuilder operations
abstract class PersonaBuilderRepository {
  /// Create a new persona with traits
  Future<Either<Failure, void>> createPersona(
    String title,
    String category,
    List<TraitModel> traits,
  );

  /// Get available categories for persona
  Future<Either<Failure, List<String>>> getAvailableCategories();

  /// Get default traits for persona builder
  Future<Either<Failure, List<TraitModel>>> getDefaultTraits();

  /// Validate persona data
  Future<Either<Failure, bool>> validatePersona(PersonaBuilderEntity persona);
}
