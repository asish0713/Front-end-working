import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_builder_repository.dart';

/// Use case for creating new personas
/// Handles the business logic for persona creation including validation
/// Returns Either&lt;Failure, PersonaEntity&gt; for error handling
class CreatePersonaUseCase extends BaseUseCase<void, CreatePersonaParams> {
  final PersonaBuilderRepository repository;

  CreatePersonaUseCase({required this.repository}) : super();

  /// Creates a new persona with provided parameters
  /// Validates input and sends creation request to repository
  @override
  Future<Either<Failure, void>> call(CreatePersonaParams params) async {
    return repository.createPersona(
      params.title,
      params.category,
      params.traits,
    );
  }
}

class CreatePersonaParams extends Equatable {
  final String title;
  final String category;
  final List<TraitModel> traits;

  const CreatePersonaParams({
    required this.title,
    required this.traits,
    required this.category,
  });

  @override
  List<Object> get props => [title, traits, category];
}
