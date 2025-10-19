import 'package:equatable/equatable.dart';

/// Represents a chat message entity.
class ChatMessageEntity extends Equatable {
  /// Creates a [ChatMessageEntity].
  const ChatMessageEntity({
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
  });

  /// Unique identifier for the message.
  final String uuid;

  /// The content of the message.
  final String message;

  /// The ID of the conversation this message belongs to.
  final String conversationId;

  /// The ID of the output associated with this message.
  final String outputId;

  /// Indicates if there is a previous message in the conversation.
  final bool hasPrevious;

  /// Indicates if there is a next message in the conversation.
  final bool hasNext;

  /// Indicates if this is the first message in the conversation.
  final bool isFirst;

  /// Indicates if this is the last message in the conversation.
  final bool isLast;

  /// Indicates if the message has been liked.
  final bool isLike;

  /// Indicates if the message has been disliked.
  final bool isDisLike;

  /// The input that generated this message, if any.
  final String? input;

  /// Creates a copy of this [ChatMessageEntity] with the given modifications.
  ChatMessageEntity copyWith({
    String? uuid,
    String? message,
    String? conversationId,
    String? outputId,
    bool? hasPrevious,
    bool? hasNext,
    bool? isFirst,
    bool? isLast,
    bool? isLike,
    bool? isDisLike,
    String? input,
  }) {
    return ChatMessageEntity(
      uuid: uuid ?? this.uuid,
      message: message ?? this.message,
      conversationId: conversationId ?? this.conversationId,
      outputId: outputId ?? this.outputId,
      hasPrevious: hasPrevious ?? this.hasPrevious,
      hasNext: hasNext ?? this.hasNext,
      isFirst: isFirst ?? this.isFirst,
      isLast: isLast ?? this.isLast,
      isLike: isLike ?? this.isLike,
      isDisLike: isDisLike ?? this.isDisLike,
      input: input ?? this.input,
    );
  }

  @override
  String toString() {
    return 'ChatMessageEntity(uuid: $uuid, conversationId: $conversationId, outputId: $outputId, hasPrevious: $hasPrevious, hasNext: $hasNext, isFirst: $isFirst, isLast: $isLast, isLike: $isLike, isDisLike: $isDisLike)';
  }

  @override
  List<Object?> get props => [
    uuid,
    message,
    conversationId,
    outputId,
    hasPrevious,
    hasNext,
    isFirst,
    isLast,
    isLike,
    isDisLike,
    input,
  ];
}
