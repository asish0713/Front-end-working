import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetDeactivatedPersonasUseCase
    implements BaseUseCase<List<PersonaEntity>, NoParams> {
  const GetDeactivatedPersonasUseCase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<PersonaEntity>>> call(NoParams params) async {
    // Get deactivated personas from API
    final deactivatedResult = await repository.getDeactivatedPersonas();

    if (deactivatedResult.isLeft()) {
      return deactivatedResult;
    }

    final deactivatedPersonas = deactivatedResult.getOrElse(() => []);

    // Get local personas to check for locally deactivated items
    final localResult = await repository.getLocalPersonas();

    if (localResult.isLeft()) {
      // If local personas fail to load, return original deactivated list
      return Right(deactivatedPersonas);
    }

    final localPersonas = localResult.getOrElse(() => []);

    // Create a map for faster lookup of API deactivated personas
    final deactivatedPersonasMap = <String, PersonaEntity>{};
    for (final persona in deactivatedPersonas) {
      deactivatedPersonasMap[persona.id] = persona;
    }

    // Start with API deactivated personas, but filter out locally enabled ones
    final filteredApiPersonas = deactivatedPersonas.where((deactivatedPersona) {
      final localPersona = localPersonas.firstWhere(
        (local) => local.id == deactivatedPersona.id,
        orElse: () => deactivatedPersona,
      );

      // If local persona exists and is enabled, exclude from deactivated list
      // This prevents showing personas that were just activated locally
      return !localPersona.isEnabled;
    }).toList();

    // Find local personas that are disabled but not in API deactivated list
    // This handles the case where user quickly deactivated on dashboard
    // but the API call hasn't completed yet
    final locallyDeactivatedPersonas = localPersonas.where((localPersona) {
      return !localPersona.isEnabled &&
          !localPersona.isDeleted &&
          !deactivatedPersonasMap.containsKey(localPersona.id);
    }).toList();

    // Combine both lists: filtered API personas + locally deactivated personas
    final finalPersonas = [
      ...filteredApiPersonas,
      ...locallyDeactivatedPersonas,
    ];

    return Right(finalPersonas);
  }
}
