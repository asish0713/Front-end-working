import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for deleting a persona from the dashboard
/// Handles the business logic for persona deletion
/// Returns Either<Failure, void> for error handling
class DeletePersonaUseCase extends BaseUseCase<void, DeletePersonaParams> {
  final DashboardRepository repository;

  DeletePersonaUseCase({required this.repository}) : super();

  /// Executes the delete persona operation
  /// Implements optimistic update pattern for better UX
  /// Returns success immediately and handles rollback on API failure
  @override
  Future<Either<Failure, void>> call(DeletePersonaParams params) async {
    // 1. Get current cached personas to backup original state
    final cachedResult = await repository.getCachedPersonas();
    if (cachedResult.isLeft()) {
      return cachedResult.fold(
        (failure) => Left(failure),
        (_) => const Right(null),
      );
    }

    final originalPersonas = cachedResult.getOrElse(() => []);

    // Check if persona exists in cache
    final targetPersonaIndex = originalPersonas.indexWhere(
      (persona) => persona.id == params.personaId,
    );

    if (targetPersonaIndex == -1) {
      return const Left(CacheFailure(message: 'Persona not found in cache'));
    }

    final targetPersona = originalPersonas[targetPersonaIndex];

    // 2. Update local cache first (optimistic update)
    try {
      final updatedPersonas = List<PersonaEntity>.from(originalPersonas);
      updatedPersonas[targetPersonaIndex] = PersonaEntity(
        id: targetPersona.id,
        title: targetPersona.title,
        value: targetPersona.value,
        category: targetPersona.category,
        isDefault: targetPersona.isDefault,
        isDeleted: true, // Mark as deleted
        isEnabled: targetPersona.isEnabled,
        deletedAt: DateTime.now(),
        createdAt: targetPersona.createdAt,
        updatedAt: DateTime.now(),
      );

      await repository.cachePersonas(updatedPersonas);

      // 3. Call API to sync with server - use remote-only method
      final apiResult = await repository.deletePersonaRemote(params.personaId);

      if (apiResult.isLeft()) {
        // 4. API failed - revert local changes
        await repository.cachePersonas(originalPersonas);
        return apiResult;
      }

      // 5. API success - local changes are preserved
      return const Right(null);
    } on Exception catch (e) {
      // 6. Local update failed - revert and return error
      await repository.cachePersonas(originalPersonas);
      return Left(
        CacheFailure(message: 'Failed to update local cache: ${e.toString()}'),
      );
    }
  }
}

/// Parameters for DeletePersonaUseCase
/// Contains the persona ID to be deleted
class DeletePersonaParams extends Equatable {
  final String personaId;

  const DeletePersonaParams({required this.personaId});

  @override
  List<Object?> get props => [personaId];
}
