import 'package:hive/hive.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';

abstract class DashboardLocalDataSource {
  Future<List<DashboardToneModel>> getCachedTones();
  Future<List<DashboardPersonaModel>> getCachedPersonas();
  Future<void> cacheTones(List<DashboardToneModel> tones);
  Future<void> cachePersonas(List<DashboardPersonaModel> personas);
  Future<void> updateTone(DashboardToneModel tone);
  Future<void> updatePersona(DashboardPersonaModel persona);
  Future<void> deleteTone(String toneId);
  Future<void> deletePersona(String personaId);
  Future<void> clearCache();

  // Categories cache methods
  Future<void> cacheCategories(List<String> categories);
  Future<List<String>> getCachedCategories();

  // Persona categories cache methods
  Future<void> cachePersonaCategories(List<String> categories);
  Future<List<String>> getCachedPersonaCategories();

  // Tone categories cache methods
  Future<void> cacheToneCategories(List<String> categories);
  Future<List<String>> getCachedToneCategories();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final Box<DashboardToneModel> toneBox;
  final Box<DashboardPersonaModel> personaBox;
  final Box<List<String>> categoriesBox;

  DashboardLocalDataSourceImpl({
    required this.toneBox,
    required this.personaBox,
    required this.categoriesBox,
  });

  @override
  Future<List<DashboardToneModel>> getCachedTones() async {
    return toneBox.values.toList();
  }

  @override
  Future<List<DashboardPersonaModel>> getCachedPersonas() async {
    return personaBox.values.toList();
  }

  @override
  Future<void> cacheTones(List<DashboardToneModel> tones) async {
    await toneBox.clear();
    await toneBox.addAll(tones);
  }

  @override
  Future<void> cachePersonas(List<DashboardPersonaModel> personas) async {
    await personaBox.clear();
    await personaBox.addAll(personas);
  }

  @override
  Future<void> updateTone(DashboardToneModel tone) async {
    // Find and update the specific tone by ID
    final existingIndex = toneBox.values.toList().indexWhere(
      (t) => t.id == tone.id,
    );
    if (existingIndex != -1) {
      await toneBox.putAt(existingIndex, tone);
    }
  }

  @override
  Future<void> updatePersona(DashboardPersonaModel persona) async {
    // Find and update the specific persona by ID
    final existingIndex = personaBox.values.toList().indexWhere(
      (p) => p.id == persona.id,
    );
    if (existingIndex != -1) {
      await personaBox.putAt(existingIndex, persona);
    }
  }

  @override
  Future<void> deleteTone(String toneId) async {
    // Find and delete the specific tone by ID
    final existingIndex = toneBox.values.toList().indexWhere(
      (t) => t.id == toneId,
    );
    if (existingIndex != -1) {
      await toneBox.deleteAt(existingIndex);
    }
  }

  @override
  Future<void> deletePersona(String personaId) async {
    // Find and delete the specific persona by ID
    final existingIndex = personaBox.values.toList().indexWhere(
      (p) => p.id == personaId,
    );
    if (existingIndex != -1) {
      await personaBox.deleteAt(existingIndex);
    }
  }

  @override
  Future<void> clearCache() async {
    await toneBox.clear();
    await personaBox.clear();
    await categoriesBox.clear();
  }

  @override
  Future<void> cacheCategories(List<String> categories) async {
    await categoriesBox.put('categories', categories);
  }

  @override
  Future<List<String>> getCachedCategories() async {
    final result = categoriesBox.get('categories') ?? [];

    return result;
  }

  @override
  Future<void> cachePersonaCategories(List<String> categories) async {
    await categoriesBox.put('persona_categories', categories);
  }

  @override
  Future<List<String>> getCachedPersonaCategories() async {
    final result = categoriesBox.get('persona_categories') ?? [];

    return result;
  }

  @override
  Future<void> cacheToneCategories(List<String> categories) async {
    await categoriesBox.put('tone_categories', categories);
  }

  @override
  Future<List<String>> getCachedToneCategories() async {
    return categoriesBox.get('tone_categories') ?? [];
  }
}
