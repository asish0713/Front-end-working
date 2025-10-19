import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// This use case applies a specified tone and persona to a chat message.
class ToneAndPersonaUseCase
    extends BaseUseCase<ChatMessageEntity, ToneAndPersonaParams> {
  /// Creates a [ToneAndPersonaUseCase].
  ToneAndPersonaUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to apply a tone and persona to a chat message.
  ///
  /// [params] is the parameters for applying a tone and persona.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [ChatMessageEntity].
  @override
  Future<Either<Failure, ChatMessageEntity>> call(
    ToneAndPersonaParams params,
  ) async {
    return repository.toneAndPersona(
      type: params.type,
      version: params.version,
      message: params.message,
      tone: params.tone ?? 'Neutral',
      persona: params.persona ?? 'Neutral',
      conversationId: params.conversationId,
      outputId: params.outputId,
    );
  }
}

/// Parameters for the [ToneAndPersonaUseCase].
class ToneAndPersonaParams extends Equatable {
  /// Creates a new [ToneAndPersonaParams] instance.
  const ToneAndPersonaParams({
    required this.message,
    this.type = 'rewrite',
    this.version = 'v1.0',
    this.tone,
    this.persona,
    this.conversationId,
    this.outputId,
  });

  /// The type of the operation.
  final String type;

  /// The version of the operation.
  final String version;

  /// The message to apply the tone and persona to.
  final String message;

  /// The tone to apply.
  final String? tone;

  /// The persona to apply.
  final String? persona;

  /// The ID of the conversation.
  final String? conversationId;

  /// The ID of the output.
  final String? outputId;

  @override
  List<Object?> get props => [
    message,
    type,
    version,
    tone,
    persona,
    conversationId,
    outputId,
  ];
}
