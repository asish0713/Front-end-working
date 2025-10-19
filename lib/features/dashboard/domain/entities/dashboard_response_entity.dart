import 'package:equatable/equatable.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';

/// Domain entity representing the complete dashboard response
/// Contains both tones and personas data from the API
/// Used in domain layer for business logic and state management
class DashboardResponseEntity extends Equatable {
  final String message;
  final DashboardDataEntity data;

  const DashboardResponseEntity({
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [message, data];
}

/// Domain entity representing dashboard data containing tones and personas
/// Nested entity within DashboardResponseEntity
class DashboardDataEntity extends Equatable {
  final List<ToneEntity> tones;
  final List<PersonaEntity> personas;

  const DashboardDataEntity({
    required this.tones,
    required this.personas,
  });

  @override
  List<Object?> get props => [tones, personas];
}
