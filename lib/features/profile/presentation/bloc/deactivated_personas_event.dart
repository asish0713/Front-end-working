import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class DeactivatedPersonasEvent extends BaseEvent {
  const DeactivatedPersonasEvent();

  @override
  List<Object?> get props => [];
}

class LoadDeactivatedPersonasEvent extends DeactivatedPersonasEvent {
  const LoadDeactivatedPersonasEvent();
}

class RefreshDeactivatedPersonasEvent extends DeactivatedPersonasEvent {
  const RefreshDeactivatedPersonasEvent();
}

class TogglePersonaEvent extends DeactivatedPersonasEvent {
  final String personaId;
  final bool isEnabled;

  const TogglePersonaEvent({
    required this.personaId,
    required this.isEnabled,
  });

  @override
  List<Object> get props => [personaId, isEnabled];
}
