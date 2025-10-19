import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';

enum DeactivatedPersonasStatus {
  initial,
  loading,
  loaded,
  error,
  toggling,
}

abstract class DeactivatedPersonasState extends BaseState {
  const DeactivatedPersonasState({
    required this.status,
    this.personas = const [],
    this.message,
    this.togglingPersonaIds = const {},
  });
  final List<PersonaEntity> personas;
  final String? message;
  final DeactivatedPersonasStatus status;
  final Set<String> togglingPersonaIds;

  @override
  List<Object?> get props => [
    personas,
    message,
    status,
    togglingPersonaIds,
  ];
}

class DeactivatedPersonasInitial extends DeactivatedPersonasState {
  const DeactivatedPersonasInitial()
    : super(status: DeactivatedPersonasStatus.initial);
}

class DeactivatedPersonasLoading extends DeactivatedPersonasState {
  const DeactivatedPersonasLoading({
    super.personas,
    super.togglingPersonaIds,
  }) : super(status: DeactivatedPersonasStatus.loading);
}

class DeactivatedPersonasLoaded extends DeactivatedPersonasState {
  const DeactivatedPersonasLoaded({
    required super.personas,
    super.message,
    super.togglingPersonaIds,
  }) : super(status: DeactivatedPersonasStatus.loaded);

  DeactivatedPersonasLoaded copyWith({
    List<PersonaEntity>? personas,
    String? message,
    Set<String>? togglingPersonaIds,
  }) {
    return DeactivatedPersonasLoaded(
      personas: personas ?? this.personas,
      message: message,
      togglingPersonaIds: togglingPersonaIds ?? this.togglingPersonaIds,
    );
  }
}

class DeactivatedPersonasError extends DeactivatedPersonasState {
  const DeactivatedPersonasError({
    required super.message,
    super.personas,
    super.togglingPersonaIds,
  }) : super(status: DeactivatedPersonasStatus.error);
}

class DeactivatedPersonasToggling extends DeactivatedPersonasState {
  const DeactivatedPersonasToggling({
    required super.personas,
    required super.togglingPersonaIds,
    super.message,
  }) : super(status: DeactivatedPersonasStatus.toggling);
}
