part of 'chat_bloc.dart';

/// Base class for all chat-related events.
abstract class ChatEvent extends BaseEvent {
  const ChatEvent();
}

/// Event to fetch tones and personas.
class FetchTonesAndPersonasEvent extends ChatEvent {}

/// Event to fetch chat messages.
class FetchChatMessagesEvent extends ChatEvent {}

/// Event to clear chat messages.
class ClearChatMessagesEvent extends ChatEvent {}

/// Event to refresh tones and personas.
class RefreshTonesAndPersonasEvent extends ChatEvent {}

/// Event to apply tone and persona to a message.
class ToneAndPersonaEvent extends ChatEvent {
  /// Creates a [ToneAndPersonaEvent].
  const ToneAndPersonaEvent({
    required this.message,
    required this.input,
    this.tone,
    this.persona,
    this.conversationId,
    this.outputId,
    this.isRegenerated = false,
  });

  /// The message to apply tone and persona to.
  final String message;

  /// The input message.
  final String input;

  /// The tone to apply.
  final String? tone;

  /// The persona to apply.
  final String? persona;

  /// The ID of the conversation.
  final String? conversationId;

  /// The ID of the output.
  final String? outputId;

  /// Indicates if the message is regenerated.
  final bool isRegenerated;

  @override
  List<Object?> get props => [input, message, tone, persona, conversationId];
}

/// Event to proofread a message.
class ProofreadEvent extends ChatEvent {
  /// Creates a [ProofreadEvent].
  const ProofreadEvent({required this.message});

  /// The message to proofread.
  final String message;

  @override
  List<Object> get props => [message];
}

/// Event to delete a persona.
class DeletePersonaEvent extends ChatEvent {
  /// Creates a [DeletePersonaEvent].
  const DeletePersonaEvent({required this.id});

  /// The ID of the persona to delete.
  final int id;

  @override
  List<Object> get props => [id];
}

/// Event to delete a tone.
class DeleteToneEvent extends ChatEvent {
  /// Creates a [DeleteToneEvent].
  const DeleteToneEvent({required this.id});

  /// The ID of the tone to delete.
  final String id;

  @override
  List<Object> get props => [id];
}

/// Event to add a tone.
class AddToneEvent extends ChatEvent {
  /// Creates an [AddToneEvent].
  const AddToneEvent({required this.value});

  /// The value of the tone to add.
  final String value;

  @override
  List<Object> get props => [value];
}

/// Event to add a persona.
class AddPersonaEvent extends ChatEvent {
  /// Creates an [AddPersonaEvent].
  const AddPersonaEvent({required this.value});

  /// The value of the persona to add.
  final String value;

  @override
  List<Object> get props => [value];
}

/// Event to add the next message in a conversation.
class AddNextMessageEvent extends ChatEvent {
  /// Creates an [AddNextMessageEvent].
  const AddNextMessageEvent({
    required this.message,
    required this.conversationId,
    required this.promptOutputId,
  });

  /// The message content.
  final String message;

  /// The ID of the conversation.
  final String conversationId;

  /// The ID of the prompt output.
  final String promptOutputId;

  @override
  List<Object> get props => [conversationId, promptOutputId];
}

/// Event to add the previous message in a conversation.
class AddPreviousMessageEvent extends ChatEvent {
  /// Creates an [AddPreviousMessageEvent].
  const AddPreviousMessageEvent({
    required this.message,
    required this.conversationId,
    required this.promptOutputId,
  });

  /// The message content.
  final String message;

  /// The ID of the conversation.
  final String conversationId;

  /// The ID of the prompt output.
  final String promptOutputId;

  @override
  List<Object> get props => [conversationId, promptOutputId];
}

/// Event to save a chat message.
class SaveChatMessageEvent extends ChatEvent {
  /// Creates a [SaveChatMessageEvent].
  const SaveChatMessageEvent({required this.chatMessage});

  /// The chat message to save.
  final ChatMessageEntity chatMessage;

  @override
  List<Object> get props => [chatMessage];
}

/// Event to get a chat message.
class GetChatMessageEvent extends ChatEvent {
  /// Creates a [GetChatMessageEvent].
  const GetChatMessageEvent();
}

/// Event to delete a chat message.
class DeleteChatMessageEvent extends ChatEvent {
  /// Creates a [DeleteChatMessageEvent].
  const DeleteChatMessageEvent();
}

/// Event to like feedback.
class LikeFeedbackEvent extends ChatEvent {
  /// Creates a [LikeFeedbackEvent].
  const LikeFeedbackEvent({required this.outputId});

  /// The ID of the output to like.
  final String outputId;

  @override
  List<Object> get props => [outputId];
}

/// Event to dislike feedback.
class DisLikeFeedbackEvent extends ChatEvent {
  /// Creates a [DisLikeFeedbackEvent].
  const DisLikeFeedbackEvent({
    required this.outputId,
    required this.additionalFeedback,
    required this.reasons,
  });

  /// The ID of the output to dislike.
  final String outputId;

  /// Additional feedback from the user.
  final String additionalFeedback;

  /// The reason for disliking.
  final List<String> reasons;

  @override
  List<Object> get props => [outputId, additionalFeedback, reasons];
}

/// Event to get feedback.
class GetFeedbackEvent extends ChatEvent {
  /// Creates a [GetFeedbackEvent].
  const GetFeedbackEvent({required this.outputId});

  /// The ID of the output to get feedback for.
  final String outputId;

  @override
  List<Object> get props => [outputId];
}
