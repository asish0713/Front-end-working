import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for deleting a tone.
class DeleteToneUseCase extends BaseUseCase<void, DeleteToneParams> {
  /// Creates a [DeleteToneUseCase].
  DeleteToneUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to delete a tone.
  ///
  /// [params] is the parameters for deleting a tone.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(DeleteToneParams params) {
    return repository.deleteTone(params.id);
  }
}

/// Parameters for the [DeleteToneUseCase].
class DeleteToneParams extends Equatable {
  /// Creates a new [DeleteToneParams] instance.
  const DeleteToneParams({required this.id});

  /// The id of the tone to delete.
  final String id;

  @override
  List<Object?> get props => [id];
}
