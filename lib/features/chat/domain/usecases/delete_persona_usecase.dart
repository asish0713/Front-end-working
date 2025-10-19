import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for deleting a persona.
class DeletePersonaUseCase extends BaseUseCase<void, DeletePersonaParams> {
  /// Creates a [DeletePersonaUseCase].
  DeletePersonaUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to delete a persona.
  ///
  /// [params] is the parameters for deleting a persona.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(DeletePersonaParams params) {
    return repository.deletePersona(params.id);
  }
}

/// Parameters for the [DeletePersonaUseCase].
class DeletePersonaParams extends Equatable {
  /// Creates a new [DeletePersonaParams] instance.
  const DeletePersonaParams({required this.id});

  /// The id of the persona to delete.
  final int id;

  @override
  List<Object?> get props => [id];
}
