import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

/// Use case for retrieving all persona drafts
/// Handles the business logic for fetching saved persona drafts
/// Returns Either&lt;Failure, List&lt;PersonaDraftEntity&gt;&gt; for error handling
class GetAllDraftsUseCase
    extends BaseUseCase<List<PersonaDraftEntity>, NoParams> {
  final PersonaDraftRepository repository;

  GetAllDraftsUseCase(this.repository);

  /// Retrieves all saved persona drafts from repository
  /// Returns list of draft entities for user review and editing
  @override
  Future<Either<Failure, List<PersonaDraftEntity>>> call(
    NoParams params,
  ) async {
    return await repository.getAllDrafts();
  }
}
