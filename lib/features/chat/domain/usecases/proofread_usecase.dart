import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for proofreading a message.
class ProofreadUseCase extends BaseUseCase<ChatMessageEntity, ProofreadParams> {
  /// Creates a [ProofreadUseCase].
  ProofreadUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to proofread a message.
  ///
  /// [params] is the parameters for proofreading a message.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [ChatMessageEntity].
  @override
  Future<Either<Failure, ChatMessageEntity>> call(
    ProofreadParams params,
  ) async {
    return repository.proofread(
      type: params.type,
      version: params.version,
      message: params.message,
    );
  }
}

/// Parameters for the [ProofreadUseCase].
class ProofreadParams extends Equatable {
  /// Creates a new [ProofreadParams] instance.
  const ProofreadParams({
    required this.message,
    this.type = 'proofread',
    this.version = 'proofread-v1',
  });

  /// The message to proofread.
  final String message;

  /// The type of proofread operation.
  final String type;

  /// The version of the proofread operation.
  final String version;

  @override
  List<Object?> get props => [type, version, message];
}
