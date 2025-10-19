import 'package:sona_mobile/features/qr_scanner/domain/entities/qr_scan_result_entity.dart';

/// Data model for QR scan result that extends QRScanResultEntity
/// Handles JSON serialization/deserialization for QR code scan results
/// Used in data layer to convert between API responses and domain entities
class QRScanResultModel extends QRScanResultEntity {
  const QRScanResultModel({
    required super.code,
    required super.isValid,
    super.invitationCode,
    super.errorMessage,
    required super.scannedAt,
  });

  /// Creates QRScanResultModel from domain entity
  /// Converts domain entity to data model for persistence or API calls
  factory QRScanResultModel.fromEntity(QRScanResultEntity entity) {
    return QRScanResultModel(
      code: entity.code,
      isValid: entity.isValid,
      invitationCode: entity.invitationCode,
      errorMessage: entity.errorMessage,
      scannedAt: entity.scannedAt,
    );
  }

  /// Creates QRScanResultModel from JSON response
  /// Handles null safety and default values for API data
  factory QRScanResultModel.fromJson(Map<String, dynamic> json) {
    return QRScanResultModel(
      code: json['code'] as String,
      isValid: json['isValid'] as bool,
      invitationCode: json['invitationCode'] as String?,
      errorMessage: json['errorMessage'] as String?,
      scannedAt: DateTime.parse(json['scannedAt'] as String),
    );
  }

  /// Converts QRScanResultModel to JSON for API requests
  /// Serializes all fields including DateTime objects
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'isValid': isValid,
      'invitationCode': invitationCode,
      'errorMessage': errorMessage,
      'scannedAt': scannedAt.toIso8601String(),
    };
  }

  /// Converts QRScanResultModel to domain QRScanResultEntity
  /// Maps data model to domain entity for business logic layer
  QRScanResultEntity toEntity() {
    return QRScanResultEntity(
      code: code,
      isValid: isValid,
      invitationCode: invitationCode,
      errorMessage: errorMessage,
      scannedAt: scannedAt,
    );
  }
}
