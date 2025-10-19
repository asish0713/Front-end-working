import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone_persona_response_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/feedback_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';

/// Abstract class for chat repository.
abstract class ChatRepository {
  /// Applies a specified tone and persona to a chat message.
  Future<Either<Failure, ChatMessageEntity>> toneAndPersona({
    required String message,
    String type = 'rewrite',
    String version = 'v1.0',
    String? tone = 'Neutral',
    String? persona = 'Neutral',
    String? conversationId,
    String? outputId,
  });

  /// Proofreads a given message.
  Future<Either<Failure, ChatMessageEntity>> proofread({
    required String message,
    String type = 'proofread',
    String version = 'proofread-v1',
  });

  /// Retrieves a conversation based on provided IDs and flag.
  Future<Either<Failure, ChatMessageEntity>> getConversation({
    required String conversationId,
    required String promptOutputId,
    String flag = Flags.back,
  });

  /// Likes a feedback for a given output ID.
  Future<Either<Failure, void>> likeFeedback({
    required String outputId,
  });

  /// Dislikes a feedback for a given output ID with additional feedback and reason.
  Future<Either<Failure, void>> dislikeFeedback({
    required String outputId,
    required String additionalFeedback,
    required List<String> reasons,
  });

  /// Retrieves feedback for a given output ID.
  Future<Either<Failure, FeedbackEntity>> getFeedback({
    required String outputId,
  });

  /// Retrieves a list of available tones.
  Future<Either<Failure, List<ToneEntity>>> getTones();

  /// Retrieves a combination of tones and personas.
  Future<Either<Failure, TonePersonaResponseModel>> getTonesPersonas();

  /// Retrieves a list of chat messages.
  Future<Either<Failure, List<ChatMessageEntity>>> getMessages();

  /// Retrieves a single chat message.
  Future<Either<Failure, ChatMessageEntity?>> getChatMessage();

  /// Clears all chat messages.
  Future<Either<Failure, void>> clearMessages();

  /// Adds a list of tones.
  Future<Either<Failure, void>> addTones(List<ToneModel> tones);

  /// Retrieves a list of personas.
  Future<Either<Failure, List<PersonaEntity>>> getPersonas();

  /// Adds a list of personas.
  Future<Either<Failure, void>> addPersonas(List<PersonaModel> personas);

  /// Deletes a tone by its ID.
  Future<Either<Failure, void>> deleteTone(String id);

  /// Deletes a persona by its ID.
  Future<Either<Failure, void>> deletePersona(int id);

  /// Adds a single tone.
  Future<Either<Failure, ToneEntity>> addTone(ToneModel tone);

  /// Adds a single persona.
  Future<Either<Failure, void>> addPersona(PersonaModel persona);

  /// Caches a chat message.
  Future<Either<Failure, void>> cacheChatMessage(ChatMessageEntity message);

  /// Deletes a chat message.
  Future<Either<Failure, void>> deleteChatMessage();
}
