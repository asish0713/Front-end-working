import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:sona_mobile/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/feedback_model.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone_persona_response_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// Implementation of [ChatRepository].
///
/// Handles both local (cache) and remote (API) operations related to chat,
/// tones, personas, messages, and feedback.  
/// Provides a safe wrapper using [BaseRepository] utilities to handle
/// failures consistently.
class ChatRepositoryImpl extends BaseRepository implements ChatRepository {
  /// The remote data source for chat operations (API calls).
  final ChatRemoteDataSource remoteDataSource;

  /// The local data source for chat operations (cache/Hive).
  final ChatLocalDataSource localDataSource;

  /// Creates a [ChatRepositoryImpl] with remote, local, and network info.
  ChatRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);

  /// Retrieves the last saved tones from the local data source.
  @override
  Future<Either<Failure, List<ToneEntity>>> getTones() async {
    return safeLocalCall(() async {
      return localDataSource.getLastTones();
    });
  }

  /// Retrieves the last saved chat messages from the local data source.
  @override
  Future<Either<Failure, List<ChatMessageEntity>>> getMessages() async {
    return safeLocalCall(() async {
      return localDataSource.getLastMessages();
    });
  }

  /// Retrieves the last saved personas from the local data source.
  @override
  Future<Either<Failure, List<PersonaEntity>>> getPersonas() async {
    return safeLocalCall(() async {
      return localDataSource.getLastPersonas();
    });
  }

  /// Stores a list of [ToneModel]s in the local cache.
  @override
  Future<Either<Failure, void>> addTones(List<ToneModel> tones) async {
    return safeLocalCall(() async {
      await localDataSource.cacheTones(tones);
    });
  }

  /// Stores a list of [PersonaModel]s in the local cache.
  @override
  Future<Either<Failure, void>> addPersonas(List<PersonaModel> personas) async {
    return safeLocalCall(() async {
      await localDataSource.cachePersonas(personas);
    });
  }

  /// Deletes a persona from the local cache by [id].
  @override
  Future<Either<Failure, void>> deletePersona(int id) async {
    return safeLocalCall(() async {
      await localDataSource.deletePersona(id);
    });
  }

  /// Deletes a tone from the remote source by [id].
  @override
  Future<Either<Failure, void>> deleteTone(String id) async {
    return safeNetworkCall(() async {
      await remoteDataSource.deleteTone(id: id);
    });
  }

  /// Adds a single [PersonaModel] to the local cache.
  @override
  Future<Either<Failure, void>> addPersona(PersonaModel persona) async {
    return safeLocalCall(() async {
      await localDataSource.addPersona(persona);
    });
  }

  /// Adds a tone to the remote source and returns the created [ToneModel].
  @override
  Future<Either<Failure, ToneModel>> addTone(ToneModel tone) async {
    return safeNetworkCall(() async {
      return remoteDataSource.addTone(
        title: tone.title,
        value: tone.value,
      );
    });
  }

  /// Clears all chat messages from the local cache.
  @override
  Future<Either<Failure, void>> clearMessages() async {
    return safeLocalCall(() async {
      await localDataSource.clearMessages();
    });
  }

  /// Sends a message to be rewritten or adapted with a given [tone] and [persona].
  ///
  /// - [type] defaults to `'rewrite'`.
  /// - [version] defaults to `'v1.0'`.
  /// - [tone] and [persona] default to `'Neutral'`.
  /// - Optionally pass [conversationId] and [outputId].
  ///
  /// Returns the transformed [ChatMessageEntity].
  @override
  Future<Either<Failure, ChatMessageEntity>> toneAndPersona({
    required String message,
    String type = 'rewrite',
    String version = 'v1.0',
    String? tone = 'Neutral',
    String? persona = 'Neutral',
    String? conversationId,
    String? outputId,
  }) async {
    return safeNetworkCall(() async {
      return remoteDataSource.toneAndPersona(
        type: type,
        version: version,
        message: message,
        tone: tone,
        persona: persona,
        conversationId: conversationId,
        outputId: outputId,
      );
    });
  }

  /// Proofreads a given [message] using the remote service.
  ///
  /// - [type] defaults to `'proofread'`.
  /// - [version] defaults to `'proofread-v1'`.
  @override
  Future<Either<Failure, ChatMessageEntity>> proofread({
    String type = 'proofread',
    String version = 'proofread-v1',
    required String message,
  }) async {
    return safeNetworkCall(() async {
      return remoteDataSource.proofread(
        type: type,
        version: version,
        message: message,
      );
    });
  }

  /// Fetches a conversation from the remote source.
  ///
  /// Requires [conversationId] and [promptOutputId].  
  /// [flag] defaults to [Flags.back].
  @override
  Future<Either<Failure, ChatMessageEntity>> getConversation({
    required String conversationId,
    required String promptOutputId,
    String flag = Flags.back,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.getConversation(
        conversationId: conversationId,
        promptOutputId: promptOutputId,
        flag: flag,
      );
    });
  }

  /// Caches a single [ChatMessageEntity] locally.
  @override
  Future<Either<Failure, void>> cacheChatMessage(ChatMessageEntity message) {
    return safeLocalCall(() async {
      await localDataSource.cacheChatMessage(
        ChatMessageModel.fromEntity(message),
      );
    });
  }

  /// Retrieves the most recently cached [ChatMessageEntity], if any.
  @override
  Future<Either<Failure, ChatMessageEntity?>> getChatMessage() {
    return safeLocalCall(() async {
      return localDataSource.getChatMessage();
    });
  }

  /// Deletes the most recently cached [ChatMessageEntity].
  @override
  Future<Either<Failure, void>> deleteChatMessage() {
    return safeLocalCall(() async {
      await localDataSource.deleteChatMessage();
    });
  }

  /// Sends a "like" feedback for a chat output by [outputId].
  @override
  Future<Either<Failure, void>> likeFeedback({required String outputId}) {
    return safeNetworkCall(() async {
      return remoteDataSource.likeFeedback(outputId: outputId);
    });
  }

  /// Sends a "dislike" feedback for a chat output.
  ///
  /// - [outputId]: the identifier of the output.
  /// - [additionalFeedback]: extra notes provided by the user.
  /// - [reasons]: list of predefined reasons for disliking.
  @override
  Future<Either<Failure, void>> dislikeFeedback({
    required String outputId,
    required String additionalFeedback,
    required List<String> reasons,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.dislikeFeedback(
        outputId: outputId,
        additionalFeedback: additionalFeedback,
        reasons: reasons,
      );
    });
  }

  /// Retrieves feedback information for a given [outputId].
  @override
  Future<Either<Failure, FeedbackModel>> getFeedback({
    required String outputId,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.getFeedback(outputId: outputId);
    });
  }

  /// Fetches available tones and personas from the remote source.
  @override
  Future<Either<Failure, TonePersonaResponseModel>> getTonesPersonas() {
    return safeNetworkCall(() async {
      return remoteDataSource.getTonePersonaList();
    });
  }
}
