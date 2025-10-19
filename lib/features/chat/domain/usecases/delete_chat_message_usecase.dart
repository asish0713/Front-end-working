import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for deleting a chat message.
class DeleteChatMessageUsecase extends BaseUseCase<void, NoParams> {
  /// Creates a [DeleteChatMessageUsecase].
  DeleteChatMessageUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to delete a chat message.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.deleteChatMessage();
  }
}
