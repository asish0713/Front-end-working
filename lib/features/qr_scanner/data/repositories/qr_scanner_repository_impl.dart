import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/qr_scanner/data/datasources/qr_scanner_remote_data_source.dart';
import 'package:sona_mobile/features/qr_scanner/data/models/qr_scan_result_model.dart';
import 'package:sona_mobile/features/qr_scanner/domain/entities/qr_scan_result_entity.dart';
import 'package:sona_mobile/features/qr_scanner/domain/repositories/qr_scanner_repository.dart';

class QRScannerRepositoryImpl extends BaseRepository
    implements QRScannerRepository {
  final QRScannerRemoteDataSource remoteDataSource;

  QRScannerRepositoryImpl({
    required this.remoteDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);

  @override
  Future<Either<Failure, QRScanResultEntity>> processQRCode(String code) async {
    return safeNetworkCall(() async {
      // Extract invitation code from URL if it's a URL
      final invitationCode = extractInvitationCodeFromUrl(code);

      if (invitationCode == null) {
        // If no invitation code found, treat the entire code as invitation code
        final isValid = await remoteDataSource.validateInvitationCode(code);
        return QRScanResultModel(
          code: code,
          isValid: isValid,
          invitationCode: isValid ? code : null,
          errorMessage: isValid ? null : 'Invalid QR code',
          scannedAt: DateTime.now(),
        ).toEntity();
      } else {
        // Validate the extracted invitation code
        final isValid = await remoteDataSource.validateInvitationCode(
          invitationCode,
        );
        return QRScanResultModel(
          code: code,
          isValid: isValid,
          invitationCode: isValid ? invitationCode : null,
          errorMessage: isValid ? null : 'Invalid invitation code',
          scannedAt: DateTime.now(),
        ).toEntity();
      }
    });
  }

  @override
  Future<Either<Failure, bool>> validateInvitationCode(
    String invitationCode,
  ) async {
    return safeNetworkCall(() async {
      return await remoteDataSource.validateInvitationCode(invitationCode);
    });
  }

  @override
  String? extractInvitationCodeFromUrl(String url) {
    try {
      final uri = Uri.parse(url);

      // Extract from path segments (last non-empty segment)
      final segments = uri.pathSegments.where((e) => e.isNotEmpty).toList();
      if (segments.isNotEmpty) {
        return segments.last;
      }

      // Extract from query parameters
      final invitationCode =
          uri.queryParameters['code'] ??
          uri.queryParameters['invitation'] ??
          uri.queryParameters['invite'];

      return invitationCode;
    } catch (e) {
      // If URL parsing fails, return null
      return null;
    }
  }
}
