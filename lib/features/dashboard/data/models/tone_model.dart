import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';

part 'tone_model.g.dart'; // Hive generator part

/// Data model for Dashboard Tone with Hive caching support
/// Handles JSON serialization/deserialization and local storage
/// Used to cache tone data locally and convert between API responses and domain entities
@HiveType(typeId: HiveTypeIds.dashboardTone)
class DashboardToneModel {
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

  const DashboardToneModel({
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

  /// Creates DashboardToneModel from JSON response
  /// Handles null safety and default values for API data
  factory DashboardToneModel.fromJson(Map<String, dynamic> json) {
    return DashboardToneModel(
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

  /// Converts DashboardToneModel to JSON for API requests
  /// Serializes all fields including DateTime objects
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

  /// Converts DashboardToneModel to domain ToneEntity
  /// Maps data model to domain entity for business logic layer
  ToneEntity toEntity() {
    return ToneEntity(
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
