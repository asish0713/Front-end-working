import 'package:sona_mobile/features/chat/domain/entities/tone_persona_entity.dart';

/// Represents a tone entity, extending [TonePersonalEntity].
class ToneEntity extends TonePersonalEntity {
  /// Creates a [ToneEntity].
  const ToneEntity({
    required super.id,
    required super.uuid,
    required super.title,
    required super.value,
    super.category,
    super.isDeleted,
  });
}