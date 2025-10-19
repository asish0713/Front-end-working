import 'package:sona_mobile/core/data/base/base_data_source.dart';

abstract class QRScannerRemoteDataSource {
  /// Validate invitation code with server
  Future<bool> validateInvitationCode(String invitationCode);
}

class QRScannerRemoteDataSourceImpl extends BaseDataSource
    implements QRScannerRemoteDataSource {
  QRScannerRemoteDataSourceImpl(super.apiClient);

  @override
  Future<bool> validateInvitationCode(String invitationCode) async {
    // TODO: Replace with actual API endpoint when available
    // For now, simulate validation logic

    // Basic validation: invitation code should be non-empty and alphanumeric
    if (invitationCode.isEmpty) {
      return false;
    }

    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 500));

    // For demo purposes, consider codes with length >= 6 as valid
    return invitationCode.length >= 6;

    // When API is available, use:
    // return await getData<bool>(
    //   '/invitation/validate',
    //   queryParameters: {'code': invitationCode},
    //   fromJson: (json) => json['isValid'] as bool,
    // );
  }
}
