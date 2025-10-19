import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';

/// Repository interface for persona draft operations
/// Defines contract for saving, loading, and managing persona drafts
/// Implemented by data layer to provide concrete functionality
abstract class PersonaDraftRepository {
  Future<Either<Failure, List<PersonaDraftEntity>>> getAllDrafts();
  Future<Either<Failure, PersonaDraftEntity?>> getDraftById(String id);
  Future<Either<Failure, void>> saveDraft(PersonaDraftEntity draft);
  Future<Either<Failure, void>> updateDraft(PersonaDraftEntity draft);
  Future<Either<Failure, void>> deleteDraft(String id);
  Future<Either<Failure, void>> deleteAllDrafts();
}
