import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';

enum DeletedPersonasStatus {
  initial,
  loading,
  loaded,
  error,
  restoring,
}

abstract class DeletedPersonasState extends BaseState {
  final List<PersonaEntity> personas;
  final String? message;
  final DeletedPersonasStatus status;
  final Set<String> restoringPersonaIds;

  const DeletedPersonasState({
    this.personas = const [],
    this.message,
    required this.status,
    this.restoringPersonaIds = const {},
  });

  @override
  List<Object?> get props => [
    personas,
    message,
    status,
    restoringPersonaIds,
  ];
}

class DeletedPersonasInitial extends DeletedPersonasState {
  const DeletedPersonasInitial() : super(status: DeletedPersonasStatus.initial);
}

class DeletedPersonasLoading extends DeletedPersonasState {
  const DeletedPersonasLoading({
    super.personas,
    super.restoringPersonaIds,
  }) : super(status: DeletedPersonasStatus.loading);
}

class DeletedPersonasLoaded extends DeletedPersonasState {
  const DeletedPersonasLoaded({
    required super.personas,
    super.message,
    super.restoringPersonaIds,
  }) : super(status: DeletedPersonasStatus.loaded);

  DeletedPersonasLoaded copyWith({
    List<PersonaEntity>? personas,
    String? message,
    Set<String>? restoringPersonaIds,
  }) {
    return DeletedPersonasLoaded(
      personas: personas ?? this.personas,
      message: message,
      restoringPersonaIds: restoringPersonaIds ?? this.restoringPersonaIds,
    );
  }
}

class DeletedPersonasError extends DeletedPersonasState {
  const DeletedPersonasError({
    required super.message,
    super.personas,
    super.restoringPersonaIds,
  }) : super(status: DeletedPersonasStatus.error);
}

class DeletedPersonasRestoring extends DeletedPersonasState {
  const DeletedPersonasRestoring({
    required super.personas,
    required super.restoringPersonaIds,
    super.message,
  }) : super(status: DeletedPersonasStatus.restoring);
}
