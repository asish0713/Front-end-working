import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetDeletedPersonasUseCase
    implements BaseUseCase<List<PersonaEntity>, NoParams> {
  const GetDeletedPersonasUseCase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<PersonaEntity>>> call(NoParams params) async {
    // Get deleted personas from API
    final deletedResult = await repository.getDeletedPersonas();

    if (deletedResult.isLeft()) {
      return deletedResult;
    }

    final deletedPersonas = deletedResult.getOrElse(() => []);

    // Get local personas to check for locally deleted items
    final localResult = await repository.getLocalPersonas();

    if (localResult.isLeft()) {
      // If local personas fail to load, return original deleted list
      return Right(deletedPersonas);
    }

    final localPersonas = localResult.getOrElse(() => []);

    // Create a map for faster lookup of API deleted personas
    final deletedPersonasMap = <String, PersonaEntity>{};
    for (final persona in deletedPersonas) {
      deletedPersonasMap[persona.id] = persona;
    }

    // Start with API deleted personas, but filter out locally restored ones
    final filteredApiPersonas = deletedPersonas.where((deletedPersona) {
      final localPersona = localPersonas.firstWhere(
        (local) => local.id == deletedPersona.id,
        orElse: () => deletedPersona,
      );

      // If local persona exists and is not deleted, exclude from deleted list
      // This prevents showing personas that were just restored locally
      return localPersona.isDeleted;
    }).toList();

    // Find local personas that are deleted but not in API deleted list
    // This handles the case where user quickly deleted on dashboard
    // but the API call hasn't completed yet
    final locallyDeletedPersonas = localPersonas.where((localPersona) {
      return localPersona.isDeleted &&
          !deletedPersonasMap.containsKey(localPersona.id);
    }).toList();

    // Combine both lists: filtered API personas + locally deleted personas
    final finalPersonas = [
      ...filteredApiPersonas,
      ...locallyDeletedPersonas,
    ];

    return Right(finalPersonas);
  }
}
