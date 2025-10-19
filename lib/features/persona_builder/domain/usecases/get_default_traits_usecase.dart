import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_builder_repository.dart';

/// Use case for retrieving default persona traits
/// Handles the business logic for fetching predefined trait suggestions
/// Returns Either&lt;Failure, List&lt;String&gt;&gt; for error handling
class GetDefaultTraitsUseCase extends BaseUseCase<List<TraitModel>, NoParams> {
  final PersonaBuilderRepository repository;

  GetDefaultTraitsUseCase({required this.repository}) : super();

  /// Fetches default traits from repository
  /// Returns predefined trait suggestions for persona building
  @override
  Future<Either<Failure, List<TraitModel>>> call(NoParams params) async {
    return repository.getDefaultTraits();
  }
}
