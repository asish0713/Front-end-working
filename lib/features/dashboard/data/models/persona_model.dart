import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';

part 'persona_model.g.dart'; // Hive generator part

/// Data model for Dashboard Persona with Hive caching support
/// Handles JSON serialization/deserialization and local storage
/// Used to cache persona data locally and convert between API responses and domain entities
@HiveType(typeId: HiveTypeIds.dashboardPersona)
class DashboardPersonaModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String value;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final bool isDefault;

  @HiveField(5)
  final bool isDeleted;

  @HiveField(6)
  final bool isEnabled;

  @HiveField(7)
  final DateTime? deletedAt;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime updatedAt;

  const DashboardPersonaModel({
    required this.id,
    required this.title,
    required this.value,
    required this.category,
    required this.isDefault,
    required this.isDeleted,
    required this.isEnabled,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DashboardPersonaModel.fromJson(Map<String, dynamic> json) {
    return DashboardPersonaModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      isDefault: json['isDefault'] as bool? ?? false,
      isDeleted: json['isDeleted'] as bool? ?? false,
      isEnabled: json['isEnabled'] as bool? ?? true,
      deletedAt: json['deletedAt'] != null
          ? DateTime.tryParse(json['deletedAt'].toString())
          : null,
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt:
          DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'value': value,
      'category': category,
      'isDefault': isDefault,
      'isDeleted': isDeleted,
      'isEnabled': isEnabled,
      'deletedAt': deletedAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  PersonaEntity toEntity() {
    return PersonaEntity(
      id: id,
      title: title,
      value: value,
      category: category,
      isDefault: isDefault,
      isDeleted: isDeleted,
      isEnabled: isEnabled,
      deletedAt: deletedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
