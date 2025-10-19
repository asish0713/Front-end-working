import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:uuid/uuid.dart';

part 'chat_message_model.g.dart'; // Generated Hive adapter part file

/// A Hive-compatible model that represents a chat message.
/// 
/// This model extends [ChatMessageEntity] and adds Hive annotations
/// so that messages can be persisted locally.
/// It also provides factory constructors to convert from JSON and
/// from [ChatMessageEntity].
@HiveType(typeId: HiveTypeIds.message)
class ChatMessageModel extends ChatMessageEntity {
  /// Creates a [ChatMessageModel] with the given properties.
  /// 
  /// - [uuid]: Unique identifier of the message.
  /// - [message]: The text output of the chat.
  /// - [conversationId]: ID of the conversation this message belongs to.
  /// - [outputId]: ID of the generated output.
  /// - [hasPrevious]: Whether there is a previous message in the conversation.
  /// - [hasNext]: Whether there is a next message in the conversation.
  /// - [isFirst]: Whether this is the first message in the conversation.
  /// - [isLast]: Whether this is the last message in the conversation.
  /// - [isLike]: Whether this message has been liked.
  /// - [isDisLike]: Whether this message has been disliked.
  /// - [input]: The input text provided by the user (optional).
  const ChatMessageModel({
    required this.uuid,
    required this.message,
    required this.conversationId,
    required this.outputId,
    required this.hasPrevious,
    required this.hasNext,
    required this.isFirst,
    required this.isLast,
    this.isLike = false,
    this.isDisLike = false,
    this.input,
  }) : super(
          uuid: uuid,
          message: message,
          conversationId: conversationId,
          outputId: outputId,
          hasPrevious: hasPrevious,
          hasNext: hasNext,
          isFirst: isFirst,
          isLast: isLast,
          isLike: isLike,
          isDisLike: isDisLike,
          input: input,
        );

  /// Creates a [ChatMessageModel] instance from a JSON map.
  /// 
  /// Expects a `conversation` object inside the map with fields:
  /// - `output` (String): The chat response.
  /// - `conversationId` (String): The conversation identifier.
  /// - `outputId` (String): The output identifier.
  /// - `likesCount` (int): Number of likes.
  /// - `dislikesCount` (int): Number of dislikes.
  /// 
  /// The parent map is also expected to contain:
  /// - `hasPrevious`, `hasNext`, `isFirst`, `isLast` (bool or string).
  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    final conversation = json['conversation'] as Map<String, dynamic>;

    return ChatMessageModel(
      uuid: const Uuid().v4(),
      message: conversation['output']?.toString() ?? '',
      conversationId: conversation['conversationId']?.toString() ?? '',
      outputId: conversation['outputId']?.toString() ?? '',
      hasPrevious: json['hasPrevious']?.toString() == 'true',
      hasNext: json['hasNext']?.toString() == 'true',
      isFirst: json['isFirst']?.toString() == 'true',
      isLast: json['isLast']?.toString() == 'true',
      isLike: (conversation['likesCount'] ?? 0) as num > 0,
      isDisLike: (conversation['dislikesCount'] ?? 0) as num > 0,
    );
  }

  /// Creates a [ChatMessageModel] from a [ChatMessageEntity].
  /// 
  /// Useful when converting domain entities to persistence models.
  factory ChatMessageModel.fromEntity(ChatMessageEntity entity) {
    return ChatMessageModel(
      uuid: entity.uuid,
      message: entity.message,
      conversationId: entity.conversationId,
      outputId: entity.outputId,
      hasPrevious: entity.hasPrevious,
      hasNext: entity.hasNext,
      isFirst: entity.isFirst,
      isLast: entity.isLast,
      isLike: entity.isLike,
      isDisLike: entity.isDisLike,
      input: entity.input,
    );
  }

  /// Unique identifier of the message.
  @HiveField(0)
  @override
  final String uuid;

  /// The input text provided by the user (optional).
  @HiveField(1)
  @override
  final String? input;

  /// The text message or response from the assistant.
  @HiveField(2)
  @override
  final String message;

  /// The ID of the conversation this message belongs to.
  @HiveField(3)
  @override
  final String conversationId;

  /// The ID of the output message (generated response).
  @HiveField(4)
  @override
  final String outputId;

  /// Indicates whether there is a previous message in the conversation.
  @HiveField(5)
  @override
  final bool hasPrevious;

  /// Indicates whether there is a next message in the conversation.
  @HiveField(6)
  @override
  final bool hasNext;

  /// Whether this message is the first in the conversation.
  @HiveField(7)
  @override
  final bool isFirst;

  /// Whether this message is the last in the conversation.
  @HiveField(8)
  @override
  final bool isLast;

  /// Whether this message has been liked by the user.
  @HiveField(9)
  @override
  final bool isLike;

  /// Whether this message has been disliked by the user.
  @HiveField(10)
  @override
  final bool isDisLike;

  /// Converts this [ChatMessageModel] into a plain [ChatMessageEntity].
  /// 
  /// Useful when passing data from the persistence layer back to the domain layer.
  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      uuid: uuid,
      message: message,
      conversationId: conversationId,
      outputId: outputId,
      hasPrevious: hasPrevious,
      hasNext: hasNext,
      isFirst: isFirst,
      isLast: isLast,
      isLike: isLike,
      isDisLike: isDisLike,
      input: input,
    );
  }
}
