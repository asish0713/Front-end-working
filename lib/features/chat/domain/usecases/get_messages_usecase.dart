import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting a list of chat messages.
class GetMessagesUseCase
    extends BaseUseCase<List<ChatMessageEntity>, NoParams> {
  /// Creates a [GetMessagesUseCase].
  GetMessagesUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get a list of chat messages.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or a [List] of [ChatMessageEntity].
  @override
  Future<Either<Failure, List<ChatMessageEntity>>> call(NoParams params) {
    return repository.getMessages();
  }
}
