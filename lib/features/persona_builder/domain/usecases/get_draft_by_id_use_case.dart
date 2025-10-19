import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

class GetDraftByIdUseCase extends BaseUseCase<PersonaDraftEntity?, GetDraftByIdParams> {
  final PersonaDraftRepository repository;

  GetDraftByIdUseCase(this.repository);

  @override
  Future<Either<Failure, PersonaDraftEntity?>> call(GetDraftByIdParams params) async {
    return await repository.getDraftById(params.id);
  }
}

class GetDraftByIdParams {
  final String id;

  GetDraftByIdParams({required this.id});
}
