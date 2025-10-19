import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for toggling persona enabled/disabled status
/// Handles the business logic for enabling or disabling personas
/// Returns Either&lt;Failure, PersonaEntity&gt; for error handling
class TogglePersonaUseCase
    extends BaseUseCase<PersonaEntity, TogglePersonaParams> {
  final DashboardRepository repository;

  TogglePersonaUseCase(this.repository) : super();

  /// Toggles the enabled status of a persona
  /// Updates both local cache and remote server
  @override
  Future<Either<Failure, PersonaEntity>> call(
    TogglePersonaParams params,
  ) async {
    return await repository.togglePersona(params.personaId, params.isEnabled);
  }
}

/// Parameters for TogglePersonaUseCase
/// Contains persona ID and the desired enabled status
class TogglePersonaParams extends Equatable {
  final String personaId;
  final bool isEnabled;

  const TogglePersonaParams({required this.personaId, required this.isEnabled});

  @override
  List<Object?> get props => [personaId, isEnabled];
}
