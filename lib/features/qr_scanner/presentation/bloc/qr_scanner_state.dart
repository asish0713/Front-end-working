import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';

/// State class for QR scanner functionality
/// Contains scanner status, camera state, and scan results
/// Used in QRScannerBloc for state management
class QRScannerState extends BaseState {
  final bool isInitialized;
  final bool isScanning;
  final bool isFlashOn;
  final bool isLoading;
  final String? scannedCode;
  final String? error;
  final MobileScannerController? scannerController;
  final bool showManualInput;
  final bool isProcessingCode;

  const QRScannerState({
    this.isInitialized = false,
    this.isScanning = false,
    this.isFlashOn = false,
    this.isLoading = false,
    this.scannedCode,
    this.error,
    this.scannerController,
    this.showManualInput = false,
    this.isProcessingCode = false,
  });

  QRScannerState copyWith({
    bool? isInitialized,
    bool? isScanning,
    bool? isFlashOn,
    bool? isLoading,
    String? scannedCode,
    String? error,
    MobileScannerController? scannerController,
    bool? showManualInput,
    bool? isProcessingCode,
  }) {
    return QRScannerState(
      isInitialized: isInitialized ?? this.isInitialized,
      isScanning: isScanning ?? this.isScanning,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      isLoading: isLoading ?? this.isLoading,
      scannedCode: scannedCode ?? this.scannedCode,
      error: error ?? this.error,
      scannerController: scannerController ?? this.scannerController,
      showManualInput: showManualInput ?? this.showManualInput,
      isProcessingCode: isProcessingCode ?? this.isProcessingCode,
    );
  }

  QRScannerState clearError() {
    return copyWith(error: null);
  }

  QRScannerState clearScannedCode() {
    return copyWith(scannedCode: null);
  }

  @override
  List<Object?> get props => [
    isInitialized,
    isScanning,
    isFlashOn,
    isLoading,
    scannedCode,
    error,
    scannerController,
    showManualInput,
    isProcessingCode,
  ];
}
