import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

/// Use case for saving persona draft data
/// Handles the business logic for persisting draft persona information
/// Returns Either&lt;Failure, void&gt; for error handling
class SaveDraftUseCase extends BaseUseCase<void, SaveDraftParams> {
  final PersonaDraftRepository repository;

  SaveDraftUseCase(this.repository);

  /// Saves persona draft to local storage
  /// Persists draft data for later completion
  @override
  Future<Either<Failure, void>> call(SaveDraftParams params) async {
    return await repository.saveDraft(params.draft);
  }
}

/// Parameters for SaveDraftUseCase
/// Contains the draft persona entity to be saved
class SaveDraftParams {
  final PersonaDraftEntity draft;

  SaveDraftParams({required this.draft});
}
