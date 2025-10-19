import 'package:hive/hive.dart';
import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/constants/boxes.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:sona_mobile/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';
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
import 'package:sona_mobile/features/chat/presentation/bloc/chat_bloc.dart';

/// Initializes dependency injection for the **Chat feature**.
///
/// This sets up:
/// - Hive storage for tones, personas, and chat messages
/// - Local and remote data sources
/// - Chat repository
/// - Use cases (messaging, personas, tones, feedback, proofreading)
/// - ChatBloc
Future<void> initChatInjection() async {
  await _registerHiveBoxes();
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

/// Registers Hive boxes for chat-related models.
///
/// - [ToneModel] box stores available tones (pre-seeded with mock data).
/// - [PersonaModel] box stores user personas (pre-seeded with mock data).
/// - [ChatMessageModel] box stores chat messages.
Future<void> _registerHiveBoxes() async {
  await BaseInjection.registerHiveBoxWithDefaults<ToneModel>(
    boxName: Boxes.toneBox,
    defaultData: () => Mocks.tones,
  );

  await BaseInjection.registerHiveBoxWithDefaults<PersonaModel>(
    boxName: Boxes.personaBox,
    defaultData: () => Mocks.personas,
  );

  await BaseInjection.registerHiveBoxWithDefaults<ChatMessageModel>(
    boxName: Boxes.messageBox,
    defaultData: () => <ChatMessageModel>[],
  );
}

/// Registers the chat data sources.
///
/// - [ChatRemoteDataSource]: Handles server-side chat operations.
/// - [ChatLocalDataSource]: Manages local caching in Hive.
void _registerDataSources() {
  BaseInjection.registerSingleton<ChatRemoteDataSource>(
    () =>
        ChatRemoteDataSourceImpl(apiClient: BaseInjection.get<BaseApiClient>()),
  );

  BaseInjection.registerSingleton<ChatLocalDataSource>(
    () => ChatLocalDataSourceImpl(
      toneBox: BaseInjection.get<Box<ToneModel>>(),
      personaBox: BaseInjection.get<Box<PersonaModel>>(),
      messageBox: BaseInjection.get<Box<ChatMessageModel>>(),
    ),
  );
}

/// Registers the [ChatRepository], which acts as the main abstraction layer
/// between data sources and domain use cases.
void _registerRepository() {
  BaseInjection.registerSingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: BaseInjection.get<ChatRemoteDataSource>(),
      localDataSource: BaseInjection.get<ChatLocalDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

/// Registers all chat-related use cases.
///
/// Includes functionality for:
/// - Managing tones and personas
/// - Sending, saving, deleting chat messages
/// - Retrieving conversations and feedback
/// - Proofreading and applying tone/persona context
void _registerUseCases() {
  BaseInjection.registerSingleton<GetTonesPersonasUsecase>(
    () => GetTonesPersonasUsecase(
      repository: BaseInjection.get<ChatRepository>(),
    ),
  );
  BaseInjection.registerSingleton<GetTonesUseCase>(
    () => GetTonesUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<GetPersonasUseCase>(
    () => GetPersonasUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<GetMessagesUseCase>(
    () => GetMessagesUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<ClearMessagesUseCase>(
    () => ClearMessagesUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<ToneAndPersonaUseCase>(
    () =>
        ToneAndPersonaUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<ProofreadUseCase>(
    () => ProofreadUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<DeletePersonaUseCase>(
    () => DeletePersonaUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<DeleteToneUseCase>(
    () => DeleteToneUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<AddPersonaUseCase>(
    () => AddPersonaUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<AddToneUseCase>(
    () => AddToneUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<AddTonesUseCase>(
    () => AddTonesUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<AddPersonasUseCase>(
    () => AddPersonasUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<SaveChatMessageUsecase>(
    () =>
        SaveChatMessageUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<GetChatMessageUsecase>(
    () =>
        GetChatMessageUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<DeleteChatMessageUsecase>(
    () => DeleteChatMessageUsecase(
      repository: BaseInjection.get<ChatRepository>(),
    ),
  );
  BaseInjection.registerSingleton<GetConversationUsecase>(
    () =>
        GetConversationUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<GetFeedbackUsecase>(
    () => GetFeedbackUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<LikeFeedbackUsecase>(
    () => LikeFeedbackUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
  BaseInjection.registerSingleton<DislikeFeedbackUsecase>(
    () =>
        DislikeFeedbackUsecase(repository: BaseInjection.get<ChatRepository>()),
  );
}

/// Registers the [ChatBloc], which orchestrates all chat-related states
/// and events by consuming the above use cases.
void _registerBloc() {
  BaseInjection.registerFactory<ChatBloc>(
    () => ChatBloc(
      getTonesPersonasUsecase: BaseInjection.get<GetTonesPersonasUsecase>(),
      getTonesUseCase: BaseInjection.get<GetTonesUseCase>(),
      getPersonasUseCase: BaseInjection.get<GetPersonasUseCase>(),
      getMessagesUseCase: BaseInjection.get<GetMessagesUseCase>(),
      clearMessagesUseCase: BaseInjection.get<ClearMessagesUseCase>(),
      toneAndPersonaUseCase: BaseInjection.get<ToneAndPersonaUseCase>(),
      proofreadUseCase: BaseInjection.get<ProofreadUseCase>(),
      deletePersonaUsecase: BaseInjection.get<DeletePersonaUseCase>(),
      deleteToneUsecase: BaseInjection.get<DeleteToneUseCase>(),
      addPersonaUsecase: BaseInjection.get<AddPersonaUseCase>(),
      addToneUsecase: BaseInjection.get<AddToneUseCase>(),
      addTonesUseCase: BaseInjection.get<AddTonesUseCase>(),
      addPersonasUseCase: BaseInjection.get<AddPersonasUseCase>(),
      saveChatMessageUsecase: BaseInjection.get<SaveChatMessageUsecase>(),
      getChatMessageUsecase: BaseInjection.get<GetChatMessageUsecase>(),
      deleteChatMessageUsecase: BaseInjection.get<DeleteChatMessageUsecase>(),
      getConversationUsecase: BaseInjection.get<GetConversationUsecase>(),
      getFeedbackUsecase: BaseInjection.get<GetFeedbackUsecase>(),
      likeFeedbackUsecase: BaseInjection.get<LikeFeedbackUsecase>(),
      dislikeFeedbackUsecase: BaseInjection.get<DislikeFeedbackUsecase>(),
    ),
  );
}

/// Provides convenient static getters for retrieving chat-related
/// dependencies directly from [BaseInjection].
///
/// Example:
/// ```dart
/// final chatBloc = ChatInjection.getChatBloc();
/// final tonesUseCase = ChatInjection.getGetTonesUseCase();
/// ```
class ChatInjection {
  static ChatBloc getChatBloc() => BaseInjection.get<ChatBloc>();
  static ChatRepository getChatRepository() =>
      BaseInjection.get<ChatRepository>();
  static GetTonesUseCase getGetTonesUseCase() =>
      BaseInjection.get<GetTonesUseCase>();
  static GetPersonasUseCase getGetPersonasUseCase() =>
      BaseInjection.get<GetPersonasUseCase>();
  static GetMessagesUseCase getGetMessagesUseCase() =>
      BaseInjection.get<GetMessagesUseCase>();
  static ClearMessagesUseCase getClearMessagesUseCase() =>
      BaseInjection.get<ClearMessagesUseCase>();
  static ToneAndPersonaUseCase getToneAndPersonaUseCase() =>
      BaseInjection.get<ToneAndPersonaUseCase>();
  static ProofreadUseCase getProofreadUseCase() =>
      BaseInjection.get<ProofreadUseCase>();
  static DeletePersonaUseCase getDeletePersonaUsecase() =>
      BaseInjection.get<DeletePersonaUseCase>();
  static DeleteToneUseCase getDeleteToneUsecase() =>
      BaseInjection.get<DeleteToneUseCase>();
  static AddPersonaUseCase getAddPersonaUsecase() =>
      BaseInjection.get<AddPersonaUseCase>();
  static AddToneUseCase getAddToneUsecase() =>
      BaseInjection.get<AddToneUseCase>();
  static AddTonesUseCase getAddTonesUseCase() =>
      BaseInjection.get<AddTonesUseCase>();
  static AddPersonasUseCase getAddPersonasUseCase() =>
      BaseInjection.get<AddPersonasUseCase>();
}
