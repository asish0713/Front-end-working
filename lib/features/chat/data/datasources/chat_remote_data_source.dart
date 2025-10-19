import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/feedback_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone_persona_response_model.dart';

/// Abstract contract for a remote chat data source.
/// 
/// Provides access to server-side APIs for chat-related operations such as:
/// - Proofreading text
/// - Applying tones and personas
/// - Managing tones (add, delete, fetch list)
/// - Handling conversations
/// - Sending and retrieving feedback
abstract class ChatRemoteDataSource {
  /// Sends a message for proofreading.
  /// 
  /// The API checks grammar and spelling in the provided [message].
  /// Defaults to type `"proofread"` and version `"proofread-v1"`.
  Future<ChatMessageModel> proofread({
    required String message,
    String type = 'proofread',
    String version = 'proofread-v1',
  });

  /// Retrieves available tones and personas.
  /// 
  /// [category] can be `"All"`, `"Personal"`, etc. (defaults to `"All"`).
  Future<TonePersonaResponseModel> getTonePersonaList({
    String category = 'All',
  });

  /// Adds a new custom tone to the server.
  /// 
  /// [title] is the tone’s display name, [value] is its functional label,
  /// and [category] defaults to `"Personal"`.
  Future<ToneModel> addTone({
    required String title,
    required String value,
    String category = 'Personal',
  });

  /// Deletes a tone by its [id] and [type].
  /// 
  /// [type] defaults to `"tone"`, but can be extended to other categories
  /// if the API supports it.
  Future<dynamic> deleteTone({
    required String id,
    String type = 'tone',
  });

  /// Rewrites a [message] applying a [tone] and/or [persona].
  /// 
  /// Supports two modes:
  /// - New rewrite: pass [message], [tone], and/or [persona].
  /// - Continuing conversation: pass [conversationId] or [outputId].
  /// 
  /// Defaults: [type] = `"rewrite"`, [version] = `"v1.0"`.
  Future<ChatMessageModel> toneAndPersona({
    required String message,
    String type = 'rewrite',
    String version = 'v1.0',
    String? tone,
    String? persona,
    String? conversationId,
    String? outputId,
  });

  /// Retrieves a conversation context around a given [promptOutputId].
  /// 
  /// [conversationId] is required to identify the chat.
  /// [flag] determines direction, defaulting to `"back"`.
  Future<ChatMessageModel> getConversation({
    required String conversationId,
    required String promptOutputId,
    String flag = 'back',
  });

  /// Marks a chat output as liked.
  /// 
  /// Typically used for positive feedback.
  Future<void> likeFeedback({required String outputId});

  /// Marks a chat output as disliked, providing extra details.
  /// 
  /// Requires [outputId], a user-written [additionalFeedback] string,
  /// and at least one [reasons] entry (e.g., `"inaccurate"`, `"unclear"`).
  Future<void> dislikeFeedback({
    required String outputId,
    required String additionalFeedback,
    required List<String> reasons,
  });

  /// Retrieves feedback statistics for a given output.
  /// 
  /// The result includes like/dislike counts and breakdown of reasons.
  Future<FeedbackModel> getFeedback({required String outputId});
}

/// Implementation of [ChatRemoteDataSource] using [BaseApiClient].
/// 
/// Handles API requests for chat-related features:
/// - Proofreading
/// - Rewriting messages with tone/persona
/// - Tone management
/// - Conversation context retrieval
/// - Feedback handling
class ChatRemoteDataSourceImpl extends BaseDataSource
    implements ChatRemoteDataSource {
  /// Creates a [ChatRemoteDataSourceImpl] with the given [apiClient].
  ChatRemoteDataSourceImpl({required BaseApiClient apiClient})
      : super(apiClient);

  @override
  Future<ChatMessageModel> proofread({
    required String message,
    String type = 'proofread',
    String version = 'proofread-v1',
  }) async {
    return postData<ChatMessageModel>(
      Endpoints.proofread,
      data: {'type': type, 'version': version, 'message': message},
      fromJson: (json) =>
          ChatMessageModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<ChatMessageModel> toneAndPersona({
    required String message,
    String type = 'rewrite',
    String version = 'v1.0',
    String? tone,
    String? persona,
    String? conversationId,
    String? outputId,
  }) async {
    // Build request payload dynamically, only including non-null fields
    final requestData = <String, dynamic>{
      'type': type,
      'version': version,
      if (outputId == null) 'message': message,
      'tone': tone,
      'persona': persona,
      if (conversationId != null) 'conversationId': conversationId,
      if (outputId != null) 'outputId': outputId,
    };

    return postData<ChatMessageModel>(
      Endpoints.rewrite,
      data: requestData,
      fromJson: (json) =>
          ChatMessageModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<ChatMessageModel> getConversation({
    required String conversationId,
    required String promptOutputId,
    String flag = Flags.back,
  }) async {
    return getData<ChatMessageModel>(
      '${Endpoints.conversations}/$conversationId/nearby/$promptOutputId?flag=$flag',
      fromJson: (json) => ChatMessageModel.fromJson(
        json[ApiKeys.result] as Map<String, dynamic>,
      ),
    );
  }

  @override
  Future<void> likeFeedback({required String outputId}) async {
    return postData<void>('${Endpoints.feedback}/$outputId/like');
  }

  @override
  Future<void> dislikeFeedback({
    required String outputId,
    required String additionalFeedback,
    required List<String> reasons,
  }) {
    final requestData = <String, dynamic>{
      'additionalFeedback': additionalFeedback,
      'reasons': reasons,
      'betterAnswer': '',
    };

    return postData<void>(
      data: requestData,
      '${Endpoints.feedback}/$outputId/dislike',
    );
  }

  @override
  Future<FeedbackModel> getFeedback({required String outputId}) {
    return getData<FeedbackModel>(
      '${Endpoints.feedback}/$outputId/feedback/stats',
      fromJson: (json) =>
          FeedbackModel.fromJson(json[ApiKeys.stats] as Map<String, dynamic>),
    );
  }

  @override
  Future<TonePersonaResponseModel> getTonePersonaList({
    String category = 'All',
  }) {
    return getData<TonePersonaResponseModel>(
      Endpoints.tonePersonaList,
      queryParameters: {
        'category': category,
      },
      fromJson: (json) => TonePersonaResponseModel.fromJson(
        json[ApiKeys.data] as Map<String, dynamic>,
      ),
    );
  }

  @override
  Future<ToneModel> addTone({
    required String title,
    required String value,
    String category = 'Personal',
  }) {
    return postData<ToneModel>(
      Endpoints.addTone,
      data: {
        'category': category,
        'title': title,
        'value': value,
      },
      fromJson: (json) => ToneModel.fromJson(
        json[ApiKeys.data] as Map<String, dynamic>,
      ),
    );
  }

  @override
  Future<void> deleteTone({required String id, String type = 'tone'}) {
    return deleteData<dynamic>('${Endpoints.deleteTone}/$type/$id');
  }
}
