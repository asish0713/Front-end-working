import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

import 'package:sona_mobile/core/usecase/usecase.dart';

import 'package:sona_mobile/features/profile/domain/usecases/get_deactivated_personas_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/toggle_persona_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_state.dart';

class DeactivatedPersonasBloc
    extends BaseBloc<DeactivatedPersonasEvent, DeactivatedPersonasState> {
  DeactivatedPersonasBloc({
    required this.getDeactivatedPersonasUseCase,
    required this.togglePersonaUseCase,
  }) : super(const DeactivatedPersonasInitial()) {
    on<LoadDeactivatedPersonasEvent>(_onLoadDeactivatedPersonas);
    on<RefreshDeactivatedPersonasEvent>(_onRefreshDeactivatedPersonas);
    on<TogglePersonaEvent>(_onTogglePersona);
  }
  final GetDeactivatedPersonasUseCase getDeactivatedPersonasUseCase;
  final TogglePersonaUseCase togglePersonaUseCase;

  Future<void> _onLoadDeactivatedPersonas(
    LoadDeactivatedPersonasEvent event,
    Emitter<DeactivatedPersonasState> emit,
  ) async {
    emit(
      DeactivatedPersonasLoading(
        personas: state.personas,
        togglingPersonaIds: state.togglingPersonaIds,
      ),
    );

    final result = await getDeactivatedPersonasUseCase(NoParams());

    result.fold(
      (failure) => emit(
        DeactivatedPersonasError(
          message: failure.message,
          personas: state.personas,
          togglingPersonaIds: state.togglingPersonaIds,
        ),
      ),
      (personas) => emit(
        DeactivatedPersonasLoaded(
          personas: personas,
          togglingPersonaIds: state.togglingPersonaIds,
        ),
      ),
    );
  }

  Future<void> _onRefreshDeactivatedPersonas(
    RefreshDeactivatedPersonasEvent event,
    Emitter<DeactivatedPersonasState> emit,
  ) async {
    final result = await getDeactivatedPersonasUseCase(NoParams());

    result.fold(
      (failure) => emit(
        DeactivatedPersonasError(
          message: failure.message,
          personas: state.personas,
          togglingPersonaIds: state.togglingPersonaIds,
        ),
      ),
      (personas) => emit(
        DeactivatedPersonasLoaded(
          personas: personas,
          togglingPersonaIds: state.togglingPersonaIds,
        ),
      ),
    );
  }

  Future<void> _onTogglePersona(
    TogglePersonaEvent event,
    Emitter<DeactivatedPersonasState> emit,
  ) async {
    // Add persona to toggling set
    final updatedTogglingIds = Set<String>.from(state.togglingPersonaIds)
      ..add(event.personaId);

    emit(
      DeactivatedPersonasToggling(
        personas: state.personas,
        togglingPersonaIds: updatedTogglingIds,
      ),
    );

    final result = await togglePersonaUseCase(
      TogglePersonaParams(
        personaId: event.personaId,
        isEnabled: event.isEnabled,
      ),
    );

    result.fold(
      (failure) {
        // Remove from toggling set on error
        final errorTogglingIds = Set<String>.from(state.togglingPersonaIds)
          ..remove(event.personaId);

        emit(
          DeactivatedPersonasError(
            message: failure.message,
            personas: state.personas,
            togglingPersonaIds: errorTogglingIds,
          ),
        );
      },
      (_) {
        // Remove the activated persona from the list since it's no longer deactivated
        final updatedPersonas = state.personas
            .where((persona) => persona.id != event.personaId)
            .toList();

        final successTogglingIds = Set<String>.from(state.togglingPersonaIds)
          ..remove(event.personaId);

        emit(
          DeactivatedPersonasLoaded(
            personas: updatedPersonas,
            message:
                'Persona ${event.isEnabled ? 'activated' : 'deactivated'} successfully',
            togglingPersonaIds: successTogglingIds,
          ),
        );
      },
    );
  }
}
