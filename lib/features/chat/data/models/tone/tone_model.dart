import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';

part 'tone_model.g.dart'; // Generated Hive adapter part file

/// A Hive-compatible model representing a tone.
///
/// Extends [ToneEntity] for persistence and includes
/// utilities to convert from and to JSON.
@HiveType(typeId: HiveTypeIds.tone)
class ToneModel extends ToneEntity {
  /// Creates a [ToneModel] with the given properties.
  ///
  /// - [id]: Numeric identifier (may come from backend).
  /// - [uuid]: Unique identifier string.
  /// - [title]: Display name of the tone.
  /// - [value]: Actual tone value or description.
  /// - [category]: Category the tone belongs to (default: `"Personal"`).
  /// - [isDeleted]: Whether the tone is marked as deleted (default: `false`).
  const ToneModel({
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

  /// Creates a [ToneModel] instance from a JSON map.
  ///
  /// Expected keys in [json]:
  /// - `id` (int or String): The identifier.
  /// - `uuid` (String): Unique identifier for the tone.
  /// - `title` (String): The tone’s display name.
  /// - `value` (String): The tone’s value or code.
  /// - `category` (String): The category the tone belongs to.
  /// - `isDeleted` (bool or String): Whether the tone is deleted.
  factory ToneModel.fromJson(Map<String, dynamic> json) {
    return ToneModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      uuid: json['id'] as String,
      title: json['title']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Personal',
      isDeleted: json['isDeleted']?.toString() == 'true',
    );
  }

  /// Numeric identifier of the tone.
  @HiveField(0)
  @override
  final int id;

  /// Unique identifier string of the tone.
  @HiveField(1)
  @override
  final String uuid;

  /// Title or display name of the tone.
  @HiveField(2)
  @override
  final String title;

  /// Value or description of the tone.
  @HiveField(3)
  @override
  final String value;

  /// Category this tone belongs to.
  @HiveField(4)
  @override
  final String category;

  /// Whether this tone is marked as deleted.
  @HiveField(5)
  @override
  final bool isDeleted;

  /// Converts this [ToneModel] into a JSON map.
  ///
  /// Useful for persistence or API serialization.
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
