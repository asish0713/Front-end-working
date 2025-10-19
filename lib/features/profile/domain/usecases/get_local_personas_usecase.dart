import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetLocalPersonasUseCase
    implements BaseUseCase<List<PersonaEntity>, NoParams> {
  const GetLocalPersonasUseCase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<PersonaEntity>>> call(NoParams params) async {
    return await repository.getLocalPersonas();
  }
}
