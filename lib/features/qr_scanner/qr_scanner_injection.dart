import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/features/qr_scanner/data/datasources/qr_scanner_remote_data_source.dart';
import 'package:sona_mobile/features/qr_scanner/data/repositories/qr_scanner_repository_impl.dart';
import 'package:sona_mobile/features/qr_scanner/domain/repositories/qr_scanner_repository.dart';
import 'package:sona_mobile/features/qr_scanner/domain/usecases/process_qr_code_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/domain/usecases/validate_invitation_code_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_bloc.dart';

/// Dependency injection setup for QR Scanner feature
/// Configures all dependencies including data sources, repositories, use cases, and blocs
/// Follows clean architecture dependency injection pattern
class QRScannerInjection {
  /// Initializes all QR Scanner dependencies
  /// Registers data sources, repositories, use cases, and blocs
  static void init() {
    _registerDataSources();
    _registerRepositories();
    _registerUseCases();
    _registerBlocs();
  }

  static void _registerDataSources() {
    BaseInjection.registerSingleton<QRScannerRemoteDataSource>(
      () => QRScannerRemoteDataSourceImpl(
        BaseInjection.get<BaseApiClient>(),
      ),
    );
  }

  static void _registerRepositories() {
    BaseInjection.registerSingleton<QRScannerRepository>(
      () => QRScannerRepositoryImpl(
        remoteDataSource: BaseInjection.get<QRScannerRemoteDataSource>(),
        networkInfo: BaseInjection.get<NetworkInfo>(),
      ),
    );
  }

  static void _registerUseCases() {
    BaseInjection.registerSingleton<ProcessQRCodeUseCase>(
      () => ProcessQRCodeUseCase(
        repository: BaseInjection.get<QRScannerRepository>(),
      ),
    );

    BaseInjection.registerSingleton<ValidateInvitationCodeUseCase>(
      () => ValidateInvitationCodeUseCase(
        repository: BaseInjection.get<QRScannerRepository>(),
      ),
    );
  }

  static void _registerBlocs() {
    BaseInjection.registerFactory<QRScannerBloc>(
      () => QRScannerBloc(
        processQRCodeUseCase: BaseInjection.get<ProcessQRCodeUseCase>(),
        validateInvitationCodeUseCase:
            BaseInjection.get<ValidateInvitationCodeUseCase>(),
      ),
    );
  }
}
