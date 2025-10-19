import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class QRScannerEvent extends BaseEvent {
  const QRScannerEvent();

  @override
  List<Object?> get props => [];
}

/// Event to initialize the QR scanner
class QRScannerInitializeRequested extends QRScannerEvent {
  const QRScannerInitializeRequested();
}

/// Event to start scanning
class QRScannerStartRequested extends QRScannerEvent {
  const QRScannerStartRequested();
}

/// Event to stop scanning
class QRScannerStopRequested extends QRScannerEvent {
  const QRScannerStopRequested();
}

/// Event to resume scanning
class QRScannerResumeRequested extends QRScannerEvent {
  const QRScannerResumeRequested();
}

/// Event to toggle flash
class QRScannerToggleFlashRequested extends QRScannerEvent {
  const QRScannerToggleFlashRequested();
}

/// Event when QR code is detected
class QRScannerCodeDetected extends QRScannerEvent {
  final BarcodeCapture capture;

  const QRScannerCodeDetected(this.capture);

  @override
  List<Object?> get props => [capture];
}

/// Event to process scanned code
class QRScannerProcessCodeRequested extends QRScannerEvent {
  final String code;

  const QRScannerProcessCodeRequested(this.code);

  @override
  List<Object?> get props => [code];
}

/// Event to show manual input dialog
class QRScannerShowManualInputRequested extends QRScannerEvent {
  const QRScannerShowManualInputRequested();
}

/// Event to process manual input
class QRScannerProcessManualInputRequested extends QRScannerEvent {
  final String input;

  const QRScannerProcessManualInputRequested(this.input);

  @override
  List<Object?> get props => [input];
}

/// Event to handle scanner error
class QRScannerErrorOccurred extends QRScannerEvent {
  final String error;

  const QRScannerErrorOccurred(this.error);

  @override
  List<Object?> get props => [error];
}

/// Event to dispose scanner
class QRScannerDisposeRequested extends QRScannerEvent {
  const QRScannerDisposeRequested();
}
