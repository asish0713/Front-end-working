import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_deleted_personas_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/restore_persona_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_state.dart';

class DeletedPersonasBloc
    extends BaseBloc<DeletedPersonasEvent, DeletedPersonasState> {
  final GetDeletedPersonasUseCase getDeletedPersonasUseCase;
  final RestorePersonaUseCase restorePersonaUseCase;

  DeletedPersonasBloc({
    required this.getDeletedPersonasUseCase,
    required this.restorePersonaUseCase,
  }) : super(const DeletedPersonasInitial()) {
    on<LoadDeletedPersonasEvent>(_onLoadDeletedPersonas);
    on<RefreshDeletedPersonasEvent>(_onRefreshDeletedPersonas);
    on<RestorePersonaEvent>(_onRestorePersona);
  }

  Future<void> _onLoadDeletedPersonas(
    LoadDeletedPersonasEvent event,
    Emitter<DeletedPersonasState> emit,
  ) async {
    emit(
      DeletedPersonasLoading(
        personas: state.personas,
        restoringPersonaIds: state.restoringPersonaIds,
      ),
    );

    final result = await getDeletedPersonasUseCase(NoParams());

    result.fold(
      (failure) => emit(
        DeletedPersonasError(
          message: failure.message,
          personas: state.personas,
          restoringPersonaIds: state.restoringPersonaIds,
        ),
      ),
      (personas) => emit(
        DeletedPersonasLoaded(
          personas: personas,
          restoringPersonaIds: state.restoringPersonaIds,
        ),
      ),
    );
  }

  Future<void> _onRefreshDeletedPersonas(
    RefreshDeletedPersonasEvent event,
    Emitter<DeletedPersonasState> emit,
  ) async {
    final result = await getDeletedPersonasUseCase(NoParams());

    result.fold(
      (failure) => emit(
        DeletedPersonasError(
          message: failure.message,
          personas: state.personas,
          restoringPersonaIds: state.restoringPersonaIds,
        ),
      ),
      (personas) => emit(
        DeletedPersonasLoaded(
          personas: personas,
          restoringPersonaIds: state.restoringPersonaIds,
        ),
      ),
    );
  }

  Future<void> _onRestorePersona(
    RestorePersonaEvent event,
    Emitter<DeletedPersonasState> emit,
  ) async {
    // Add persona to restoring set
    final updatedRestoringIds = Set<String>.from(state.restoringPersonaIds)
      ..add(event.personaId);

    emit(
      DeletedPersonasRestoring(
        personas: state.personas,
        restoringPersonaIds: updatedRestoringIds,
      ),
    );

    final result = await restorePersonaUseCase(
      RestorePersonaParams(personaId: event.personaId),
    );

    await result.fold(
      (failure) async {
        // Remove from restoring set on error
        final errorRestoringIds = Set<String>.from(state.restoringPersonaIds)
          ..remove(event.personaId);

        emit(
          DeletedPersonasError(
            message: failure.message,
            personas: state.personas,
            restoringPersonaIds: errorRestoringIds,
          ),
        );
      },
      (_) async {
        // First emit success state without removing persona to trigger animation
        final successRestoringIds = Set<String>.from(state.restoringPersonaIds)
          ..remove(event.personaId);

        emit(
          DeletedPersonasLoaded(
            personas: state.personas,
            message: 'Persona restored successfully',
            restoringPersonaIds: successRestoringIds,
          ),
        );

        final updatedPersonas = state.personas
            .where((persona) => persona.id != event.personaId)
            .toList();

        emit(
          DeletedPersonasLoaded(
            personas: updatedPersonas,
            restoringPersonaIds: successRestoringIds,
          ),
        );
      },
    );
  }
}
