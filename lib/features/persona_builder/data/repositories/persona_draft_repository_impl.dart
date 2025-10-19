import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/persona_builder/data/datasources/persona_draft_local_data_source.dart';
import 'package:sona_mobile/features/persona_builder/data/models/persona_draft_model.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

/// Implementation of PersonaDraftRepository
/// Handles persona draft operations including saving, loading, and deleting drafts
/// Bridges between domain layer and local storage data sources
class PersonaDraftRepositoryImpl extends BaseRepository
    implements PersonaDraftRepository {
  final PersonaDraftLocalDataSource localDataSource;

  PersonaDraftRepositoryImpl({
    required this.localDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);

  @override
  Future<Either<Failure, List<PersonaDraftEntity>>> getAllDrafts() async {
    return safeLocalCall(() async {
      final drafts = await localDataSource.getAllDrafts();
      return drafts.map((draft) => draft.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, PersonaDraftEntity?>> getDraftById(String id) async {
    return safeLocalCall(() async {
      final draft = await localDataSource.getDraftById(id);
      return draft?.toEntity();
    });
  }

  @override
  Future<Either<Failure, void>> saveDraft(PersonaDraftEntity draft) async {
    return safeLocalCall(() async {
      final draftModel = PersonaDraftModel.fromEntity(draft);
      await localDataSource.saveDraft(draftModel);
    });
  }

  @override
  Future<Either<Failure, void>> updateDraft(PersonaDraftEntity draft) async {
    return safeLocalCall(() async {
      final draftModel = PersonaDraftModel.fromEntity(draft);
      await localDataSource.updateDraft(draftModel);
    });
  }

  @override
  Future<Either<Failure, void>> deleteDraft(String id) async {
    return safeLocalCall(() async {
      await localDataSource.deleteDraft(id);
    });
  }

  @override
  Future<Either<Failure, void>> deleteAllDrafts() async {
    return safeLocalCall(() async {
      await localDataSource.deleteAllDrafts();
    });
  }
}
