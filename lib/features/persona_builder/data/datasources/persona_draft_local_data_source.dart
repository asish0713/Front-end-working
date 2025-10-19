import 'package:hive/hive.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/data/models/persona_draft_model.dart';

abstract class PersonaDraftLocalDataSource {
  Future<List<PersonaDraftModel>> getAllDrafts();
  Future<PersonaDraftModel?> getDraftById(String id);
  Future<void> saveDraft(PersonaDraftModel draft);
  Future<void> updateDraft(PersonaDraftModel draft);
  Future<void> deleteDraft(String id);
  Future<void> deleteAllDrafts();
}

class PersonaDraftLocalDataSourceImpl implements PersonaDraftLocalDataSource {
  static const String _boxName = PersonaBuilderConstants.personaDraftsBoxName;

  Box<PersonaDraftModel> get _box => Hive.box<PersonaDraftModel>(_boxName);

  @override
  Future<List<PersonaDraftModel>> getAllDrafts() async {
    try {
      final drafts = _box.values.toList()
        // Sort by updatedAt descending (newest first)
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return drafts;
    } catch (e) {
      throw Exception('Failed to get all drafts: $e');
    }
  }

  @override
  Future<PersonaDraftModel?> getDraftById(String id) async {
    try {
      return _box.get(id);
    } catch (e) {
      throw Exception('Failed to get draft by id: $e');
    }
  }

  @override
  Future<void> saveDraft(PersonaDraftModel draft) async {
    try {
      await _box.put(draft.id, draft);
    } catch (e) {
      throw Exception('Failed to save draft: $e');
    }
  }

  @override
  Future<void> updateDraft(PersonaDraftModel draft) async {
    try {
      await _box.put(draft.id, draft);
    } catch (e) {
      throw Exception('Failed to update draft: $e');
    }
  }

  @override
  Future<void> deleteDraft(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw Exception('Failed to delete draft: $e');
    }
  }

  @override
  Future<void> deleteAllDrafts() async {
    try {
      await _box.clear();
    } catch (e) {
      throw Exception('Failed to delete all drafts: $e');
    }
  }
}
