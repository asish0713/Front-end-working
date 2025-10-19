import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for adding multiple personas.
class AddPersonasUseCase extends BaseUseCase<void, AddPersonasParams> {
  /// Creates an [AddPersonasUseCase].
  AddPersonasUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to add multiple personas.
  ///
  /// [params] is the parameters for adding multiple personas.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(AddPersonasParams params) {
    return repository.addPersonas(params.personas);
  }
}

/// Parameters for the [AddPersonasUseCase].
class AddPersonasParams extends Equatable {
  /// Creates a new [AddPersonasParams] instance.
  const AddPersonasParams({required this.personas});

  /// The list of personas to add.
  final List<PersonaModel> personas;

  @override
  List<Object?> get props => [personas];
}
