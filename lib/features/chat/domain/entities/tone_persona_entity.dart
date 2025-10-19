import 'package:equatable/equatable.dart';

/// Represents a base entity for tones and personas.
class TonePersonalEntity extends Equatable {
  /// Creates a [TonePersonalEntity].
  const TonePersonalEntity({
    required this.id,
    required this.uuid,
    required this.title,
    required this.value,
    this.category = 'Personal',
    this.isDeleted = false,
  });

  /// The unique identifier for the tone or persona.
  final int id;

  /// The UUID for the tone or persona.
  final String uuid;

  /// The title of the tone or persona.
  final String title;

  /// The value associated with the tone or persona.
  final String value;

  /// The category of the tone or persona.
  final String category;

  /// Indicates if the tone or persona is marked as deleted.
  final bool isDeleted;

  @override
  List<Object?> get props => [id, uuid, title, value, category, isDeleted];
}
