import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_item_entity.dart';

/// Domain entity representing a Tone that extends DashboardItemEntity
/// Contains tone-specific information like title, description, category, and status
/// Used in domain layer for business logic and UI state management
class ToneEntity extends DashboardItemEntity {
  const ToneEntity({
    required super.id,
    required super.title,
    required super.value,
    required super.category,
    required super.isDefault,
    required super.isDeleted,
    required super.isEnabled,
    super.deletedAt,
    required super.createdAt,
    required super.updatedAt,
  });
}
