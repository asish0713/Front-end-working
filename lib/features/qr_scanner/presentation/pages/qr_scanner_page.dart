import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/loading_overlay.dart';

import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_bloc.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_event.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/bloc/qr_scanner_state.dart';

import 'package:sona_mobile/gen/assets.gen.dart';

class QRScannerPage extends BasePage {
  const QRScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BaseInjection.get<QRScannerBloc>()
        ..add(const QRScannerInitializeRequested()),
      child: BlocListener<QRScannerBloc, QRScannerState>(
        listener: (context, state) {
          // Handle loading overlay
          if (state.isProcessingCode) {
            if (!context.isLoadingOverlayShown) {
              context.showLoadingOverlay();
            }
          } else {
            if (context.isLoadingOverlayShown) {
              context.hideLoadingOverlay();
            }
          }

          // Handle errors
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }

          // Handle successful scan
          if (state.scannedCode != null) {
            print(state.scannedCode);
            goBack(context, result: state.scannedCode);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: BlocBuilder<QRScannerBloc, QRScannerState>(
            builder: (context, state) {
              if (!state.isInitialized) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }

              return Stack(
                children: [
                  // Camera view
                  if (state.scannerController != null)
                    MobileScanner(
                      controller: state.scannerController!,
                      onDetectError: (obj, e) => context
                          .read<QRScannerBloc>()
                          .add(QRScannerErrorOccurred(e.toString())),
                      onDetect: (capture) => context.read<QRScannerBloc>().add(
                            QRScannerCodeDetected(capture),
                          ),
                    ),

                  // Overlay with scanning frame
                  _buildOverlay(),

                  // App bar
                  _buildAppBar(context, state),

                  // Bottom content
                  //_buildBottomContent(context),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, QRScannerState state) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Close button
            GestureDetector(
              onTap: () => context.pop(),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),

            // Title
            Assets.images.chat.sona.svg(
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),

            // Flash button
            GestureDetector(
              onTap: () => context.read<QRScannerBloc>().add(
                    const QRScannerToggleFlashRequested(),
                  ),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  state.isFlashOn ? Icons.flash_on : Icons.flash_off,
                  color: state.isFlashOn ? Colors.yellow : Colors.white,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverlay() {
    return Container(
      decoration: const ShapeDecoration(
        color: Colors.transparent,
        shape: QRScannerOverlayShape(
          borderColor: AppColors.greenColor,
          borderRadius: 1,
          borderLength: 20,
          borderWidth: 3,
          cutOutSize: 280,
        ),
      ),
    );
  }

  // Removed unused _buildBottomContent method
}

// Custom overlay shape for QR scanner
class QRScannerOverlayShape extends ShapeBorder {
  const QRScannerOverlayShape({
    this.borderColor = Colors.white,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 80),
    this.borderRadius = 0,
    this.borderLength = 40,
    this.cutOutSize = 250,
  });

  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutSize;

  @override
  EdgeInsetsGeometry get dimensions => const EdgeInsets.all(10);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path getLeftTopPath(Rect rect) {
      return Path()
        ..moveTo(rect.left, rect.bottom)
        ..lineTo(rect.left, rect.top + borderRadius)
        ..quadraticBezierTo(
          rect.left,
          rect.top,
          rect.left + borderRadius,
          rect.top,
        )
        ..lineTo(rect.right, rect.top);
    }

    return getLeftTopPath(rect)
      ..lineTo(rect.right, rect.bottom)
      ..lineTo(rect.left, rect.bottom)
      ..lineTo(rect.left, rect.top);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final width = rect.width;
    final height = rect.height;
    final borderOffset = borderWidth / 2;
    final mCutOutWidth = cutOutSize;
    final mCutOutHeight = cutOutSize;

    final mCutOutRect = Rect.fromLTWH(
      rect.left + width / 2 - mCutOutWidth / 2 + borderOffset,
      rect.top + height / 2 - mCutOutHeight / 2 + borderOffset,
      mCutOutWidth - borderOffset * 2,
      mCutOutHeight - borderOffset * 2,
    );

    final backgroundPaint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;

    final backgroundPath = Path()
      ..addRect(rect)
      ..addRRect(
        RRect.fromRectAndRadius(mCutOutRect, Radius.circular(borderRadius)),
      )
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(backgroundPath, backgroundPaint);

    // Draw corner borders
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    final path = Path();

    // Top-left corner
    path.moveTo(
      mCutOutRect.left - borderOffset,
      mCutOutRect.top + borderLength,
    );
    path.lineTo(
      mCutOutRect.left - borderOffset,
      mCutOutRect.top + borderRadius,
    );
    path.quadraticBezierTo(
      mCutOutRect.left - borderOffset,
      mCutOutRect.top - borderOffset,
      mCutOutRect.left + borderRadius,
      mCutOutRect.top - borderOffset,
    );
    path.lineTo(
      mCutOutRect.left + borderLength,
      mCutOutRect.top - borderOffset,
    );

    // Top-right corner
    path.moveTo(
      mCutOutRect.right - borderLength,
      mCutOutRect.top - borderOffset,
    );
    path.lineTo(
      mCutOutRect.right - borderRadius,
      mCutOutRect.top - borderOffset,
    );
    path.quadraticBezierTo(
      mCutOutRect.right + borderOffset,
      mCutOutRect.top - borderOffset,
      mCutOutRect.right + borderOffset,
      mCutOutRect.top + borderRadius,
    );
    path.lineTo(
      mCutOutRect.right + borderOffset,
      mCutOutRect.top + borderLength,
    );

    // Bottom-right corner
    path.moveTo(
      mCutOutRect.right + borderOffset,
      mCutOutRect.bottom - borderLength,
    );
    path.lineTo(
      mCutOutRect.right + borderOffset,
      mCutOutRect.bottom - borderRadius,
    );
    path.quadraticBezierTo(
      mCutOutRect.right + borderOffset,
      mCutOutRect.bottom + borderOffset,
      mCutOutRect.right - borderRadius,
      mCutOutRect.bottom + borderOffset,
    );
    path.lineTo(
      mCutOutRect.right - borderLength,
      mCutOutRect.bottom + borderOffset,
    );

    // Bottom-left corner
    path.moveTo(
      mCutOutRect.left + borderLength,
      mCutOutRect.bottom + borderOffset,
    );
    path.lineTo(
      mCutOutRect.left + borderRadius,
      mCutOutRect.bottom + borderOffset,
    );
    path.quadraticBezierTo(
      mCutOutRect.left - borderOffset,
      mCutOutRect.bottom + borderOffset,
      mCutOutRect.left - borderOffset,
      mCutOutRect.bottom - borderRadius,
    );
    path.lineTo(
      mCutOutRect.left - borderOffset,
      mCutOutRect.bottom - borderLength,
    );

    canvas.drawPath(path, borderPaint);
  }

  @override
  ShapeBorder scale(double t) {
    return QRScannerOverlayShape(
      borderColor: borderColor,
      borderWidth: borderWidth,
      overlayColor: overlayColor,
    );
  }
}
