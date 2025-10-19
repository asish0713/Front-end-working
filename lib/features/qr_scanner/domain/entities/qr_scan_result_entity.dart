import 'package:equatable/equatable.dart';

/// Domain entity representing QR code scan result
/// Contains scan data, validation status, and metadata
/// Used in domain layer for business logic and state management
class QRScanResultEntity extends Equatable {
  final String code;
  final bool isValid;
  final String? invitationCode;
  final String? errorMessage;
  final DateTime scannedAt;

  const QRScanResultEntity({
    required this.code,
    required this.isValid,
    this.invitationCode,
    this.errorMessage,
    required this.scannedAt,
  });

  @override
  List<Object?> get props => [
    code,
    isValid,
    invitationCode,
    errorMessage,
    scannedAt,
  ];
}
