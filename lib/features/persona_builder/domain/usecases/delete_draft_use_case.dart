import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

/// Use case for deleting persona drafts
/// Handles the business logic for removing saved persona drafts
/// Returns Either&lt;Failure, void&gt; for error handling
class DeleteDraftUseCase extends BaseUseCase<void, DeleteDraftParams> {
  final PersonaDraftRepository repository;

  DeleteDraftUseCase(this.repository);

  /// Deletes a persona draft by ID
  /// Removes the draft from local storage permanently
  @override
  Future<Either<Failure, void>> call(DeleteDraftParams params) async {
    return await repository.deleteDraft(params.id);
  }
}

class DeleteDraftParams {
  final String id;

  DeleteDraftParams({required this.id});
}
