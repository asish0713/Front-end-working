import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class DeletedPersonasEvent extends BaseEvent {
  const DeletedPersonasEvent();

  @override
  List<Object?> get props => [];
}

class LoadDeletedPersonasEvent extends DeletedPersonasEvent {
  const LoadDeletedPersonasEvent();
}

class RefreshDeletedPersonasEvent extends DeletedPersonasEvent {
  const RefreshDeletedPersonasEvent();
}

class RestorePersonaEvent extends DeletedPersonasEvent {
  final String personaId;

  const RestorePersonaEvent({required this.personaId});

  @override
  List<Object?> get props => [personaId];
}
