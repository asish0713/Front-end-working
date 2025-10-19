import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/qr_scanner/domain/usecases/process_qr_code_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/domain/usecases/validate_invitation_code_usecase.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_event.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_state.dart';

class QRScannerBloc extends BaseBloc<QRScannerEvent, QRScannerState> {
  final ProcessQRCodeUseCase processQRCodeUseCase;
  final ValidateInvitationCodeUseCase validateInvitationCodeUseCase;

  MobileScannerController? _scannerController;

  QRScannerBloc({
    required this.processQRCodeUseCase,
    required this.validateInvitationCodeUseCase,
  }) : super(const QRScannerState()) {
    on<QRScannerInitializeRequested>(_onInitializeRequested);
    on<QRScannerStartRequested>(_onStartRequested);
    on<QRScannerStopRequested>(_onStopRequested);
    on<QRScannerResumeRequested>(_onResumeRequested);
    on<QRScannerToggleFlashRequested>(_onToggleFlashRequested);
    on<QRScannerCodeDetected>(_onCodeDetected);
    on<QRScannerProcessCodeRequested>(_onProcessCodeRequested);
    on<QRScannerShowManualInputRequested>(_onShowManualInputRequested);
    on<QRScannerProcessManualInputRequested>(_onProcessManualInputRequested);
    on<QRScannerErrorOccurred>(_onErrorOccurred);
    on<QRScannerDisposeRequested>(_onDisposeRequested);
  }

  Future<void> _onInitializeRequested(
    QRScannerInitializeRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      _scannerController = MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        facing: CameraFacing.back,
        torchEnabled: false,
      );

      emit(
        state.copyWith(
          isInitialized: true,
          isLoading: false,
          scannerController: _scannerController,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to initialize scanner: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onStartRequested(
    QRScannerStartRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    if (_scannerController != null) {
      emit(state.copyWith(isScanning: true));
    }
  }

  Future<void> _onStopRequested(
    QRScannerStopRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(state.copyWith(isScanning: false));
  }

  Future<void> _onResumeRequested(
    QRScannerResumeRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(
      state.copyWith(
        isScanning: true,
        scannedCode: null,
        error: null,
      ),
    );
  }

  Future<void> _onToggleFlashRequested(
    QRScannerToggleFlashRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    try {
      if (_scannerController != null) {
        await _scannerController!.toggleTorch();
        emit(state.copyWith(isFlashOn: !state.isFlashOn));
      }
    } catch (e) {
      emit(state.copyWith(error: 'Failed to toggle flash: ${e.toString()}'));
    }
  }

  Future<void> _onCodeDetected(
    QRScannerCodeDetected event,
    Emitter<QRScannerState> emit,
  ) async {
    final barcodes = event.capture.barcodes;
    for (final barcode in barcodes) {
      final code = barcode.rawValue;
      if (code != null && code.isNotEmpty) {
        // Stop scanning and process the code
        emit(state.copyWith(isScanning: false));

        // Vibrate on successful scan
        HapticFeedback.mediumImpact();
        emit(
          state.copyWith(
            isProcessingCode: false,
            scannedCode: code,
          ),
        );

        break;
      }
    }
  }

  Future<void> _onProcessCodeRequested(
    QRScannerProcessCodeRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(state.copyWith(isProcessingCode: true));

    final result = await processQRCodeUseCase(event.code);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isProcessingCode: false,
            error: failure.message,
          ),
        );
      },
      (scanResult) {
        emit(
          state.copyWith(
            isProcessingCode: false,
            scannedCode: scanResult.isValid ? scanResult.code : null,
            error: scanResult.isValid ? null : scanResult.errorMessage,
          ),
        );
      },
    );
  }

  Future<void> _onShowManualInputRequested(
    QRScannerShowManualInputRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(state.copyWith(showManualInput: true));
  }

  Future<void> _onProcessManualInputRequested(
    QRScannerProcessManualInputRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(
      state.copyWith(
        showManualInput: false,
        isProcessingCode: true,
      ),
    );

    final result = await validateInvitationCodeUseCase(event.input);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isProcessingCode: false,
            error: failure.message,
          ),
        );
      },
      (isValid) {
        emit(
          state.copyWith(
            isProcessingCode: false,
            scannedCode: isValid ? event.input : null,
            error: isValid ? null : 'Invalid invitation code',
          ),
        );
      },
    );
  }

  Future<void> _onErrorOccurred(
    QRScannerErrorOccurred event,
    Emitter<QRScannerState> emit,
  ) async {
    emit(state.copyWith(error: event.error));
  }

  Future<void> _onDisposeRequested(
    QRScannerDisposeRequested event,
    Emitter<QRScannerState> emit,
  ) async {
    await _scannerController?.dispose();
    _scannerController = null;
    emit(const QRScannerState());
  }

  @override
  Future<void> close() {
    _scannerController?.dispose();
    return super.close();
  }
}
