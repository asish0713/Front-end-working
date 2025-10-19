import 'package:sona_mobile/features/chat/domain/entities/tone_persona_entity.dart';

/// Represents a persona entity, extending [TonePersonalEntity].
class PersonaEntity extends TonePersonalEntity {
  /// Creates a [PersonaEntity].
  const PersonaEntity({
    required super.id,
    required super.uuid,
    required super.title,
    required super.value,
    super.category,
    super.isDeleted,
  });
}