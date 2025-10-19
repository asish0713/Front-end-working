import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for clearing all messages.
class ClearMessagesUseCase extends BaseUseCase<void, NoParams> {
  /// Creates a [ClearMessagesUseCase].
  ClearMessagesUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to clear all messages.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.clearMessages();
  }
}
