import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_builder_repository.dart';

/// Use case for retrieving persona categories
/// Handles the business logic for fetching available persona categories
/// Returns Either&lt;Failure, List&lt;String&gt;&gt; for error handling
class GetPersonaCategoryUseCase extends BaseUseCase<List<String>, NoParams> {
  GetPersonaCategoryUseCase({required this.repository}) : super();
  final PersonaBuilderRepository repository;

  /// Fetches available persona categories from repository
  /// Returns list of category names for persona creation
  @override
  Future<Either<Failure, List<String>>> call(NoParams params) async {
    return repository.getAvailableCategories();
  }
}
