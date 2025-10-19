import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_response_entity.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';

/// Data model for Dashboard Response that extends DashboardResponseEntity
/// Handles JSON serialization/deserialization for API communication
/// Used in data layer to convert between API responses and domain entities
class DashboardResponseModel extends DashboardResponseEntity {
  const DashboardResponseModel({required super.message, required super.data});

  /// Creates DashboardResponseModel from JSON API response
  /// Parses nested data structure with tones and personas
  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) {
    return DashboardResponseModel(
      message: json['message']?.toString() ?? '',
      data: DashboardDataModel.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': (data as DashboardDataModel).toJson()};
  }
}

class DashboardDataModel extends DashboardDataEntity {
  const DashboardDataModel({required super.tones, required super.personas});

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) {
    final tonesJson = json['tones'] as List<dynamic>? ?? [];
    final personasJson = json['personas'] as List<dynamic>? ?? [];

    return DashboardDataModel(
      tones: tonesJson
          .map(
            (tone) => DashboardToneModel.fromJson(
              tone as Map<String, dynamic>,
            ).toEntity(),
          )
          .toList(),
      personas: personasJson
          .map(
            (persona) => DashboardPersonaModel.fromJson(
              persona as Map<String, dynamic>,
            ).toEntity(),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tones': tones
          .map((tone) => (tone as DashboardToneModel).toJson())
          .toList(),
      'personas': personas
          .map((persona) => (persona as DashboardPersonaModel).toJson())
          .toList(),
    };
  }
}
