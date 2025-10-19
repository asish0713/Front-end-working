import 'package:hive_flutter/hive_flutter.dart';
import 'package:sona_mobile/core/constants/preferences.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';

/// Abstract class defining the contract for chat-related local data storage.
/// 
/// Provides methods to cache, retrieve, and delete chat-related data such as
/// tones, personas, and chat messages from local storage.
abstract class ChatLocalDataSource {
  /// Retrieves the last cached tones.
  Future<List<ToneModel>> getLastTones();

  /// Retrieves the last cached personas.
  Future<List<PersonaModel>> getLastPersonas();

  /// Retrieves the last cached chat messages.
  Future<List<ChatMessageModel>> getLastMessages();

  /// Retrieves a single cached chat message.
  Future<ChatMessageModel?> getChatMessage();

  /// Caches a list of tones, replacing any existing data.
  Future<void> cacheTones(List<ToneModel> tonesToCache);

  /// Caches a list of personas, replacing any existing data.
  Future<void> cachePersonas(List<PersonaModel> personasToCache);

  /// Clears all cached chat messages.
  Future<void> clearMessages();

  /// Deletes a tone by its [id].
  Future<void> deleteTone(int id);

  /// Deletes a persona by its [id].
  Future<void> deletePersona(int id);

  /// Adds a single tone to the cache.
  Future<void> addTone(ToneModel tone);

  /// Adds a single persona to the cache.
  Future<void> addPersona(PersonaModel persona);

  /// Adds a single chat message to the cache.
  Future<void> addMessage(ChatMessageModel message);

  /// Caches a single chat message with a fixed [Preferences.messageId] key.
  Future<void> cacheChatMessage(ChatMessageModel message);

  /// Deletes the cached chat message stored under [Preferences.messageId].
  Future<void> deleteChatMessage();
}

/// Implementation of [ChatLocalDataSource] using Hive as the local database.
/// 
/// This class interacts directly with Hive boxes for tones, personas, and 
/// chat messages, providing persistence and retrieval functionality.
class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  /// Creates a [ChatLocalDataSourceImpl] with required Hive boxes.
  ChatLocalDataSourceImpl({
    required this.toneBox,
    required this.personaBox,
    required this.messageBox,
  });

  /// Hive box storing [ToneModel] objects.
  final Box<ToneModel> toneBox;

  /// Hive box storing [PersonaModel] objects.
  final Box<PersonaModel> personaBox;

  /// Hive box storing [ChatMessageModel] objects.
  final Box<ChatMessageModel> messageBox;

  @override
  Future<void> cacheTones(List<ToneModel> tonesToCache) async {
    await toneBox.clear();
    await toneBox.addAll(tonesToCache);
  }

  @override
  Future<void> deleteTone(int id) async {
    await toneBox.deleteAt(id);
  }

  @override
  Future<void> deletePersona(int id) async {
    await personaBox.delete(id);
  }

  @override
  Future<void> cachePersonas(List<PersonaModel> personasToCache) async {
    await personaBox.clear();
    await personaBox.addAll(personasToCache);
  }

  @override
  Future<void> clearMessages() async {
    await messageBox.clear();
  }

  @override
  Future<List<ToneModel>> getLastTones() async {
    final tones = toneBox.values.toList();
    return Future.value(tones);
  }

  @override
  Future<List<PersonaModel>> getLastPersonas() {
    final personas = personaBox.values.toList();
    return Future.value(personas);
  }

  @override
  Future<List<ChatMessageModel>> getLastMessages() {
    final messages = messageBox.values.toList();
    return Future.value(messages);
  }

  @override
  Future<void> addPersona(PersonaModel persona) async {
    await personaBox.add(persona);
  }

  @override
  Future<void> addTone(ToneModel tone) async {
    // Note: Using putAt(0, tone) overwrites the first entry only.
    // This assumes only one tone is cached at a time.
    await toneBox.putAt(0, tone);
  }

  @override
  Future<void> addMessage(ChatMessageModel message) async {
    await messageBox.add(message);
  }

  @override
  Future<void> cacheChatMessage(ChatMessageModel message) async {
    return messageBox.put(Preferences.messageId, message);
  }

  @override
  Future<ChatMessageModel?> getChatMessage() async {
    return Future.value(messageBox.get(Preferences.messageId));
  }

  @override
  Future<void> deleteChatMessage() async =>
      messageBox.delete(Preferences.messageId);
}
