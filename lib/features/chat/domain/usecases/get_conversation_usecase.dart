import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting a conversation.
class GetConversationUsecase
    extends BaseUseCase<ChatMessageEntity, GetConversationParams> {
  /// Creates a [GetConversationUsecase].
  GetConversationUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get a conversation.
  ///
  /// [params] is the parameters for getting a conversation.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [ChatMessageEntity].
  @override
  Future<Either<Failure, ChatMessageEntity>> call(
    GetConversationParams params,
  ) async {
    return repository.getConversation(
      conversationId: params.conversationId,
      promptOutputId: params.promptOutputId,
      flag: params.flag,
    );
  }
}

/// Parameters for the [GetConversationUsecase].
class GetConversationParams extends Equatable {
  /// Creates a new [GetConversationParams] instance.
  const GetConversationParams({
    required this.conversationId,
    required this.promptOutputId,
    required this.flag,
  });

  /// The flag for the conversation.
  final String flag;

  /// The ID of the prompt output.
  final String promptOutputId;

  /// The ID of the conversation.
  final String conversationId;

  @override
  List<Object?> get props => [conversationId, promptOutputId, flag];
}
