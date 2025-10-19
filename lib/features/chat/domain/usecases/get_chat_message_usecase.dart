import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting a chat message.
class GetChatMessageUsecase extends BaseUseCase<ChatMessageEntity?, NoParams> {
  /// Creates a [GetChatMessageUsecase].
  GetChatMessageUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get a chat message.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [ChatMessageEntity].
  @override
  Future<Either<Failure, ChatMessageEntity?>> call(NoParams params) async {
    return repository.getChatMessage();
  }
}
