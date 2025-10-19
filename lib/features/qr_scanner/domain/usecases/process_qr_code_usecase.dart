import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/domain/entities/qr_scan_result_entity.dart';
import 'package:sona_mobile/features/qr_scanner/domain/repositories/qr_scanner_repository.dart';

/// Use case for processing QR code scan results
/// Handles the business logic for validating and processing scanned QR codes
/// Returns Either&lt;Failure, QRScanResultEntity&gt; for error handling
class ProcessQRCodeUseCase extends BaseUseCase<QRScanResultEntity, String> {
  final QRScannerRepository repository;

  ProcessQRCodeUseCase({required this.repository});

  /// Processes the scanned QR code string
  /// Validates and extracts invitation data from QR code
  @override
  Future<Either<Failure, QRScanResultEntity>> call(String params) async {
    return await repository.processQRCode(params);
  }
}
