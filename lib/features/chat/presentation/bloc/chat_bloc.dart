import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/domain/usecases/add_persona_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/add_personas_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/add_tone_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/add_tones_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/clear_messages_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/delete_chat_message_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/delete_persona_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/delete_tone_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/dislike_feedback_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_chat_message_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_conversation_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_feedback_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_messages_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_personas_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_tones_personas_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/get_tones_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/like_feedback_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/proofread_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/save_chat_message_usecase.dart';
import 'package:sona_mobile/features/chat/domain/usecases/tone_persona_usecase.dart';
import 'package:uuid/uuid.dart';

part 'chat_event.dart';
part 'chat_state.dart';

/// BLoC for managing chat-related states and events.
class ChatBloc extends BaseBloc<ChatEvent, ChatState> {
  /// Creates a [ChatBloc].
  ChatBloc({
    required this.getTonesPersonasUsecase,
    required this.getTonesUseCase,
    required this.getPersonasUseCase,
    required this.getMessagesUseCase,
    required this.clearMessagesUseCase,
    required this.toneAndPersonaUseCase,
    required this.proofreadUseCase,
    required this.deletePersonaUsecase,
    required this.deleteToneUsecase,
    required this.addPersonaUsecase,
    required this.addToneUsecase,
    required this.addTonesUseCase,
    required this.addPersonasUseCase,
    required this.saveChatMessageUsecase,
    required this.getChatMessageUsecase,
    required this.deleteChatMessageUsecase,
    required this.getConversationUsecase,
    required this.getFeedbackUsecase,
    required this.likeFeedbackUsecase,
    required this.dislikeFeedbackUsecase,
  }) : super(const ChatState()) {
    on<FetchTonesAndPersonasEvent>(_onFetchTonesAndPersonas);
    on<FetchChatMessagesEvent>(_onFetchChatMessages);
    on<ClearChatMessagesEvent>(_onClearChatMessages);
    on<RefreshTonesAndPersonasEvent>(_onRefreshTonesAndPersonas);
    on<ToneAndPersonaEvent>(_onToneAndPersona);
    on<ProofreadEvent>(_onProofread);
    on<DeletePersonaEvent>(_onDeletePersona);
    on<DeleteToneEvent>(_onDeleteTone);
    on<AddToneEvent>(_onAddTone);
    on<AddPersonaEvent>(_onAddPersona);
    on<AddNextMessageEvent>(_onAddNextMessgae);
    on<AddPreviousMessageEvent>(_onAddPreviousMessage);
    on<SaveChatMessageEvent>(_onSaveChatMessage);
    on<GetChatMessageEvent>(_onGetChatMessage);
    on<DeleteChatMessageEvent>(_onDeleteChatMessage);
    on<LikeFeedbackEvent>(_onLikeFeedback);
    on<DisLikeFeedbackEvent>(_onDisLikeFeedback);
    on<GetFeedbackEvent>(_onGetFeedback);
  }

  /// Usecase for getting tones and personas.
  final GetTonesPersonasUsecase getTonesPersonasUsecase;

  /// Usecase for getting tones.
  final GetTonesUseCase getTonesUseCase;

  /// Usecase for getting personas.
  final GetPersonasUseCase getPersonasUseCase;

  /// Usecase for getting messages.
  final GetMessagesUseCase getMessagesUseCase;

  /// Usecase for clearing messages.
  final ClearMessagesUseCase clearMessagesUseCase;

  /// Usecase for applying tone and persona.
  final ToneAndPersonaUseCase toneAndPersonaUseCase;

  /// Usecase for proofreading.
  final ProofreadUseCase proofreadUseCase;

  /// Usecase for deleting a persona.
  final DeletePersonaUseCase deletePersonaUsecase;

  /// Usecase for deleting a tone.
  final DeleteToneUseCase deleteToneUsecase;

  /// Usecase for adding a persona.
  final AddPersonaUseCase addPersonaUsecase;

  /// Usecase for adding a tone.
  final AddToneUseCase addToneUsecase;

  /// Usecase for adding multiple tones.
  final AddTonesUseCase addTonesUseCase;

  /// Usecase for adding multiple personas.
  final AddPersonasUseCase addPersonasUseCase;

  /// Usecase for saving a chat message.
  final SaveChatMessageUsecase saveChatMessageUsecase;

  /// Usecase for getting a chat message.
  final GetChatMessageUsecase getChatMessageUsecase;

  /// Usecase for deleting a chat message.
  final DeleteChatMessageUsecase deleteChatMessageUsecase;

  /// Usecase for getting a conversation.
  final GetConversationUsecase getConversationUsecase;

  /// Usecase for getting feedback.
  final GetFeedbackUsecase getFeedbackUsecase;

  /// Usecase for liking feedback.
  final LikeFeedbackUsecase likeFeedbackUsecase;

  /// Usecase for disliking feedback.
  final DislikeFeedbackUsecase dislikeFeedbackUsecase;

  Future<void> _onFetchTonesAndPersonas(
    FetchTonesAndPersonasEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(
      state.copyWith(isRegenerated: true),
    );

    final result = await getTonesPersonasUsecase(NoParams());

    result.fold(
      (failure) {
        emit(
          state.copyWith(errorMessage: failure.message),
        );
      },
      (tonePersonaData) {
        final tones = tonePersonaData.tones;
        final personas = tonePersonaData.personas.length > 8
            ? tonePersonaData.personas.take(8).toList()
            : tonePersonaData.personas;

        emit(
          state.copyWith(
            tones: tones,
            personas: personas,
            isRegenerated: false,
          ),
        );

        // Load message from cache
        safeAdd(const GetChatMessageEvent());

        // Sync tones and personas to native platform
        _syncTonesAndPersonasToNative(tones, personas);
      },
    );
  }

  Future<void> _onFetchChatMessages(
    FetchChatMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    final messageId =
        await BaseInjection.get<SharedPreferencesHelper>().messageId;

    if (messageId != null) {
      final result = await getMessagesUseCase(NoParams());

      result.fold(
        (_) {},
        (messages) {
          ChatMessageEntity? chatMessage;

          final currentIndex = messages.indexWhere(
            (msg) => msg.uuid == messageId,
          );
          if (currentIndex != -1) {
            chatMessage = messages[currentIndex];
          }
          emit(
            state.copyWith(messages: messages, message: chatMessage),
          );
        },
      );
    }
  }

  Future<void> _onGetChatMessage(
    GetChatMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await getChatMessageUsecase(NoParams());

    result.fold((_) {}, (chatMessage) {
      emit(state.copyWith(message: chatMessage));
    });
  }

  Future<void> _onLikeFeedback(
    LikeFeedbackEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await likeFeedbackUsecase(
      LikeFeedbackParams(outputId: event.outputId),
    );

    result.fold((_) {}, (__) {});
  }

  Future<void> _onDisLikeFeedback(
    DisLikeFeedbackEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await dislikeFeedbackUsecase(
      DislikeFeedbackUsecaseParams(
        outputId: event.outputId,
        additionalFeedback: event.additionalFeedback,
        reasons: event.reasons,
      ),
    );

    result.fold((_) {}, (__) {});
  }

  Future<void> _onGetFeedback(
    GetFeedbackEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await getFeedbackUsecase(
      GetFeedbackParams(outputId: event.outputId),
    );

    result.fold((_) {}, (feedback) {
      if (state.message != null) {
        final newChatMessage = state.message!.copyWith(
          isLike: feedback.isLike,
          isDisLike: feedback.isDisLike,
        );
        emit(state.copyWith(message: newChatMessage));
        // Save chat message to cache
        safeAdd(SaveChatMessageEvent(chatMessage: newChatMessage));
      }
    });
  }

  Future<void> _onSaveChatMessage(
    SaveChatMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await saveChatMessageUsecase(
      SaveChatMessageParams(chatMessage: event.chatMessage),
    );

    result.fold((failure) => {}, (chatMessage) => {});
  }

  Future<void> _onClearChatMessages(
    ClearChatMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await clearMessagesUseCase(NoParams());
    result.fold((failure) {}, (_) {
      emit(state.removeMessage());
    });
  }

  Future<void> _onDeleteChatMessage(
    DeleteChatMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await deleteChatMessageUsecase(NoParams());
    result.fold((failure) {}, (_) {
      emit(state.removeMessage());
    });
  }

  Future<void> _onRefreshTonesAndPersonas(
    RefreshTonesAndPersonasEvent event,
    Emitter<ChatState> emit,
  ) async {
    await BaseInjection.get<SharedPreferencesHelper>().saveMessageId('');
    await Future.wait([
      addTonesUseCase(AddTonesParams(tones: Mocks.tones)),
      addPersonasUseCase(AddPersonasParams(personas: Mocks.personas)),
    ]);

    safeAdd(FetchTonesAndPersonasEvent());
  }

  Future<void> _onToneAndPersona(
    ToneAndPersonaEvent event,
    Emitter<ChatState> emit,
  ) async {
    _clearError(emit, isRegenerated: event.isRegenerated);

    final result = await toneAndPersonaUseCase(
      ToneAndPersonaParams(
        message: event.message,
        tone: event.tone,
        persona: event.persona,
        conversationId: event.conversationId,
        outputId: event.outputId,
      ),
    );

    result.fold(
      (failure) => _onError(failure.message, emit),
      (chatMessage) => _onSuccessLoadChatMessage(
        event.input,
        chatMessage,
        emit,
        isRegenerated: event.isRegenerated,
      ),
    );
  }

  Future<void> _onProofread(
    ProofreadEvent event,
    Emitter<ChatState> emit,
  ) async {
    _clearError(emit, isRegenerated: true);

    final result = await proofreadUseCase(
      ProofreadParams(message: event.message),
    );

    result.fold(
      (failure) => _onError(failure.message, emit),
      (chatMessage) => _onSuccessLoadChatMessage(
        event.message,
        chatMessage,
        emit,
        isProofread: true,
      ),
    );
  }

  void _clearError(Emitter<ChatState> emit, {bool isRegenerated = false}) {
    emit(
      state.copyWith(isLoading: true, isRegenerated: isRegenerated),
    );
  }

  void _onError(String? errorMessage, Emitter<ChatState> emit) {
    emit(
      state.copyWith(
        errorMessage: errorMessage,
        isLoading: false,
        isRegenerated: false,
      ),
    );
  }

  void _onSuccessLoadChatMessage(
    String input,
    ChatMessageEntity chatMessage,
    Emitter<ChatState> emit, {
    bool isRegenerated = false,
    bool isProofread = false,
    String? errorMessage,
  }) {
    if (chatMessage.message.isNotEmpty) {
      final newChatMessage = chatMessage.copyWith(input: input);

      emit(
        state.copyWith(
          message: newChatMessage,
          isLoading: false,
          isRegenerated: false,
          errorMessage:
              errorMessage ??
              (isRegenerated
                  ? Strings.regenerated
                  : isProofread
                  ? Strings.proofread
                  : null),
        ),
      );

      // Save chat message to cache
      safeAdd(SaveChatMessageEvent(chatMessage: newChatMessage));

      // Load chat list message from cache
      safeAdd(FetchChatMessagesEvent());
      BaseInjection.get<SharedPreferencesHelper>().saveMessageId(
        chatMessage.uuid,
      );
    }
  }

  Future<void> _onDeletePersona(
    DeletePersonaEvent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await deletePersonaUsecase(
      DeletePersonaParams(id: event.id),
    );

    result.fold((failure) {}, (_) {
      final updatedPersonas = state.deletePersona(index: event.id).personas;
      emit(state.deletePersona(index: event.id));
      // Sync updated personas to native platform
      _syncPersonasToNative(updatedPersonas);
    });
  }

  Future<void> _onDeleteTone(
    DeleteToneEvent event,
    Emitter<ChatState> emit,
  ) async {
    debugPrint('Deleting tone with ID: ${event.id}');

    emit(state.copyWith(isRegenerated: true));

    final result = await deleteToneUsecase(DeleteToneParams(id: event.id));

    result.fold((failure) {}, (_) {
      final updatedTones = state.deleteTone(uuid: event.id).tones;
      emit(state.deleteTone(uuid: event.id));
      // Sync updated tones to native platform
      _syncTonesToNative(updatedTones);
    });
  }

  Future<void> _onAddPersona(
    AddPersonaEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      final persona = state.personas.last;
      final newPersona = PersonaModel(
        id: persona.id + 1,
        uuid: const Uuid().v4(),
        value: event.value,
        title: event.value,
      );

      final result = await addPersonaUsecase(
        AddPersonaParams(persona: newPersona),
      );

      result.fold((failure) {}, (_) {
        emit(state.addPersona(persona: newPersona));
        // Sync updated personas to native platform
        _syncPersonasToNative([...state.personas, newPersona]);
      });
    } catch (e) {
      debugPrint('Error adding custom persona: $e');
    }
  }

  Future<void> _onAddTone(AddToneEvent event, Emitter<ChatState> emit) async {
    try {
      emit(state.copyWith(isRegenerated: true));

      final tone = state.tones.last;
      final newTone = ToneModel(
        id: tone.id + 1,
        uuid: const Uuid().v4(),
        value: event.value,
        title: event.value,
      );

      final result = await addToneUsecase(AddToneParams(tone: newTone));

      result.fold(
        (failure) {
          emit(
            state.copyWith(errorMessage: failure.message),
          );
        },
        (data) {
          emit(state.addTone(tone: data));
          // Sync updated tones to native platform
          _syncTonesToNative([...state.tones, newTone]);
        },
      );
    } catch (e) {
      debugPrint('Error adding custom tone: $e');
    }
  }

  Future<void> _onAddNextMessgae(
    AddNextMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(isRegenerated: true));

    final result = await getConversationUsecase(
      GetConversationParams(
        conversationId: event.conversationId,
        promptOutputId: event.promptOutputId,
        flag: Flags.forward,
      ),
    );

    result.fold(
      (failure) => _onError(failure.message, emit),
      (chatMessage) => _onSuccessLoadChatMessage(
        event.message,
        chatMessage,
        emit,
        errorMessage: Strings.reverted,
      ),
    );
  }

  Future<void> _onAddPreviousMessage(
    AddPreviousMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(isRegenerated: true));

    final result = await getConversationUsecase(
      GetConversationParams(
        conversationId: event.conversationId,
        promptOutputId: event.promptOutputId,
        flag: Flags.back,
      ),
    );

    result.fold(
      (failure) => _onError(failure.message, emit),
      (chatMessage) => _onSuccessLoadChatMessage(
        event.message,
        chatMessage,
        emit,
        errorMessage: Strings.reverted,
      ),
    );
  }

  // Helper methods for syncing to native platform

  /// Sync tones to native platform
  /// Note: Sync functionality removed - no longer needed without customs keyboard
  void _syncTonesToNative(List<ToneEntity> tones) {
    // No-op: Custom keyboard sync functionality has been removed
  }

  /// Sync personas to native platform
  /// Note: Sync functionality removed - no longer needed without custom keyboard
  void _syncPersonasToNative(List<PersonaEntity> personas) {
    // No-op: Custom keyboard sync functionality has been removed
  }

  /// Sync both tones and personas to native platform
  /// Note: Sync functionality removed - no longer needed without custom keyboard
  void _syncTonesAndPersonasToNative(
    List<ToneEntity> tones,
    List<PersonaEntity> personas,
  ) {
    // No-op: Custom keyboard sync functionality has been removed
  }
}
