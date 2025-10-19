import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

class DeleteAllDraftsUseCase extends BaseUseCase<void, NoParams> {
  final PersonaDraftRepository repository;

  DeleteAllDraftsUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.deleteAllDrafts();
  }
}
