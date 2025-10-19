import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class RestorePersonaParams {
  final String personaId;

  const RestorePersonaParams({required this.personaId});
}

class RestorePersonaUseCase implements BaseUseCase<void, RestorePersonaParams> {
  final ProfileRepository repository;

  const RestorePersonaUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(RestorePersonaParams params) async {
    return repository.restorePersona(params.personaId);
  }
}
