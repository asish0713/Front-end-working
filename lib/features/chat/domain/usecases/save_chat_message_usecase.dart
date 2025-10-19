import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// This use case is responsible for saving a chat message.
class SaveChatMessageUsecase extends BaseUseCase<void, SaveChatMessageParams> {
  /// Creates a [SaveChatMessageUsecase].
  SaveChatMessageUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to save a chat message.
  ///
  /// [params] is the parameters for saving a chat message.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(SaveChatMessageParams params) {
    return repository.cacheChatMessage(params.chatMessage);
  }
}

/// Parameters for the [SaveChatMessageUsecase].
class SaveChatMessageParams extends Equatable {
  /// Creates a new [SaveChatMessageParams] instance.
  const SaveChatMessageParams({required this.chatMessage});

  /// The chat message to save.
  final ChatMessageEntity chatMessage;

  @override
  List<Object?> get props => [chatMessage];
}
