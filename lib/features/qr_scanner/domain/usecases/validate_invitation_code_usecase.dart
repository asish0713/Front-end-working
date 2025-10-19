import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/domain/repositories/qr_scanner_repository.dart';

/// Use case for validating invitation codes
/// Handles the business logic for checking invitation code validity
/// Returns Either&lt;Failure, bool&gt; for error handling
class ValidateInvitationCodeUseCase extends BaseUseCase<bool, String> {
  final QRScannerRepository repository;

  ValidateInvitationCodeUseCase({required this.repository});

  /// Validates the invitation code against server
  /// Returns true if code is valid and can be used
  @override
  Future<Either<Failure, bool>> call(String params) async {
    return await repository.validateInvitationCode(params);
  }
}
