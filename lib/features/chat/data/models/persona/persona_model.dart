import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';

part 'persona_model.g.dart'; // Generated Hive adapter part file

/// A Hive-compatible model representing a persona.
///
/// This model extends [PersonaEntity] and provides Hive annotations
/// for persistence. It also includes utilities for converting
/// from and to JSON.
@HiveType(typeId: HiveTypeIds.persona)
class PersonaModel extends PersonaEntity {
  /// Creates a [PersonaModel] with the given properties.
  ///
  /// - [id]: Numeric identifier (may come from backend).
  /// - [uuid]: Unique identifier string.
  /// - [title]: Display name of the persona.
  /// - [value]: Value or description of the persona.
  /// - [category]: Category of the persona (default: `"Personal"`).
  /// - [isDeleted]: Whether this persona is marked as deleted (default: `false`).
  const PersonaModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.value,
    this.category = 'Personal',
    this.isDeleted = false,
  }) : super(
          id: id,
          uuid: uuid,
          title: title,
          value: value,
          category: category,
          isDeleted: isDeleted,
        );

  /// Creates a [PersonaModel] instance from a JSON map.
  ///
  /// Expected keys in [json]:
  /// - `id` (int or String): The identifier.
  /// - `uuid` (String): The unique identifier.
  /// - `title` (String): The title of the persona.
  /// - `value` (String): The value/description.
  /// - `category` (String): The persona’s category.
  /// - `isDeleted` (bool or String): Whether the persona is deleted.
  factory PersonaModel.fromJson(Map<String, dynamic> json) {
    return PersonaModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      uuid: json['id'] as String,
      title: json['title']?.toString() ?? '',
      value: json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Personal',
      isDeleted: json['isDeleted']?.toString() == 'true',
    );
  }

  /// Numeric identifier of the persona.
  @HiveField(0)
  @override
  final int id;

  /// Unique identifier string of the persona.
  @HiveField(1)
  @override
  final String uuid;

  /// Title or display name of the persona.
  @HiveField(2)
  @override
  final String title;

  /// Value or description associated with the persona.
  @HiveField(3)
  @override
  final String value;

  /// Category of the persona (e.g., `"Personal"`, `"Work"`).
  @HiveField(4)
  @override
  final String category;

  /// Whether this persona is marked as deleted.
  @HiveField(5)
  @override
  final bool isDeleted;

  /// Converts this [PersonaModel] to a JSON map.
  ///
  /// Useful for persisting or sending to APIs.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
      'value': value,
      'category': category,
      'isDeleted': isDeleted,
    };
  }
}
