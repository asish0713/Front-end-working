import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/qr_scanner/domain/entities/qr_scan_result_entity.dart';

abstract class QRScannerRepository {
  /// Process and validate a scanned QR code
  Future<Either<Failure, QRScanResultEntity>> processQRCode(String code);

  /// Validate invitation code from QR code or manual input
  Future<Either<Failure, bool>> validateInvitationCode(String invitationCode);

  /// Extract invitation code from URL
  String? extractInvitationCodeFromUrl(String url);
}
