part of 'chat_bloc.dart';

/// Represents the state of the chat feature.
class ChatState extends BaseState {
  /// Creates a [ChatState].
  const ChatState({
    this.tones = const [],
    this.personas = const [],
    this.messages = const [],
    this.message,
    this.isLoading = false,
    this.isRegenerated = false,
    this.errorMessage,
  });

  /// Indicates if the chat is currently loading.
  final bool isLoading;

  /// Indicates if the chat message has been regenerated.
  final bool isRegenerated;

  /// The current chat message.
  final ChatMessageEntity? message;

  /// An error message, if any.
  final String? errorMessage;

  /// The list of available tones.
  final List<ToneEntity> tones;

  /// The list of available personas.
  final List<PersonaEntity> personas;

  /// The list of chat messages.
  final List<ChatMessageEntity> messages;

  @override
  List<Object?> get props => [
    tones,
    personas,
    messages,
    message,
    isLoading,
    isRegenerated,
    errorMessage,
  ];

  /// The index of the current message in the messages list.
  int get currentIndex =>
      messages.indexWhere((msg) => msg.uuid == message?.uuid);

  /// Creates a copy of this [ChatState] with the given modifications.
  ChatState copyWith({
    List<ToneEntity>? tones,
    List<PersonaEntity>? personas,
    List<ChatMessageEntity>? messages,
    ChatMessageEntity? message,
    bool? isLoading,
    bool? isRegenerated,
    String? errorMessage,
  }) {
    return ChatState(
      tones: tones ?? this.tones,
      personas: personas ?? this.personas,
      messages: messages ?? this.messages,
      message: message ?? this.message,
      isLoading: isLoading ?? this.isLoading,
      isRegenerated: isRegenerated ?? this.isRegenerated,
      errorMessage: errorMessage,
    );
  }

  /// Returns a new [ChatState] with the current message removed.
  ChatState removeMessage() {
    return ChatState(
      tones: tones,
      personas: personas,
    );
  }

  /// Returns a new [ChatState] with the tone with the given [uuid] deleted.
  ChatState deleteTone({required String uuid}) {
    final updatedList = [...tones]..removeWhere((item) => item.uuid == uuid);
    return copyWith(tones: updatedList, isRegenerated: false);
  }

  /// The next message in the conversation, or null if there isn't one.
  ChatMessageEntity? get nextMessage {
    ChatMessageEntity? nextElement;

    if (currentIndex != -1 && currentIndex + 1 < messages.length) {
      nextElement = messages[currentIndex + 1];
    }

    return nextElement;
  }

  /// The previous message in the conversation, or null if there isn't one.
  ChatMessageEntity? get previousMessage {
    ChatMessageEntity? previousElement;

    if (currentIndex > 0) {
      previousElement = messages[currentIndex - 1];
    }

    return previousElement;
  }

  /// Returns a new [ChatState] with the persona at the given [index] deleted.
  ChatState deletePersona({required int index}) {
    final updatedList = [...personas]..removeAt(index);
    return copyWith(personas: updatedList);
  }

  /// Returns a new [ChatState] with the given [tone] added.
  ChatState addTone({required ToneEntity tone}) {
    final updatedList = [...tones, tone];
    return copyWith(tones: updatedList, isRegenerated: false);
  }

  /// Returns a new [ChatState] with the given [persona] added.
  ChatState addPersona({required PersonaEntity persona}) {
    final updatedList = [...personas, persona];
    return copyWith(personas: updatedList);
  }
}
