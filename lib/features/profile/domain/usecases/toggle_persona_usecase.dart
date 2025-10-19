import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class TogglePersonaUseCase
    extends BaseUseCase<PersonaEntity, TogglePersonaParams> {
  final ProfileRepository repository;

  TogglePersonaUseCase({required this.repository}) : super();

  @override
  Future<Either<Failure, PersonaEntity>> call(
    TogglePersonaParams params,
  ) async {
    return await repository.togglePersona(params.personaId, params.isEnabled);
  }
}

class TogglePersonaParams extends Equatable {
  final String personaId;
  final bool isEnabled;

  const TogglePersonaParams({
    required this.personaId,
    required this.isEnabled,
  });

  @override
  List<Object> get props => [personaId, isEnabled];
}
