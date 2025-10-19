import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for adding a persona.
class AddPersonaUseCase extends BaseUseCase<void, AddPersonaParams> {
  /// Creates an [AddPersonaUseCase].
  AddPersonaUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to add a persona.
  ///
  /// [params] is the parameters for adding a persona.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(AddPersonaParams params) {
    return repository.addPersona(params.persona);
  }
}

/// Parameters for the [AddPersonaUseCase].
class AddPersonaParams extends Equatable {
  /// Creates a new [AddPersonaParams] instance.
  const AddPersonaParams({required this.persona});

  /// The persona to add.
  final PersonaModel persona;

  @override
  List<Object?> get props => [persona];
}
