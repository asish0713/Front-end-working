import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';

/// A safer loading overlay widget that manages its own state
class SafeLoadingOverlay extends StatefulWidget {
  final Widget child;
  final bool isLoading;
  final String? loadingMessage;
  final Color? overlayColor;
  final Color? loadingDotsColor;

  const SafeLoadingOverlay({
    super.key,
    required this.child,
    required this.isLoading,
    this.loadingMessage,
    this.overlayColor,
    this.loadingDotsColor,
  });

  @override
  State<SafeLoadingOverlay> createState() => _SafeLoadingOverlayState();
}

class _SafeLoadingOverlayState extends State<SafeLoadingOverlay> {
  bool _isDialogShown = false;

  @override
  void didUpdateWidget(SafeLoadingOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Handle loading state changes
    if (widget.isLoading != oldWidget.isLoading) {
      if (widget.isLoading && !_isDialogShown) {
        _showLoadingDialog();
      } else if (!widget.isLoading && _isDialogShown) {
        _hideLoadingDialog();
      }
    }
  }

  void _showLoadingDialog() {
    if (_isDialogShown || !mounted) return;
    
    _isDialogShown = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: widget.overlayColor ?? Colors.black.withValues(alpha: 0.5),
      builder: (_) => PopScope(
        canPop: false,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LoadingDots(
                color: widget.loadingDotsColor ?? AppColors.white,
                size: 8,
              ),
              if (widget.loadingMessage != null) ...[
                const SizedBox(height: 16),
                TypographyText.bodyMedium(
                  widget.loadingMessage!,
                  color: AppColors.white,
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    ).then((_) {
      if (mounted) {
        _isDialogShown = false;
      }
    });
  }

  void _hideLoadingDialog() {
    if (!_isDialogShown || !mounted) return;
    
    Navigator.of(context).pop();
    _isDialogShown = false;
  }

  @override
  void dispose() {
    // Clean up any remaining dialog
    if (_isDialogShown && mounted) {
      Navigator.of(context).pop();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

/// Extension for easier usage
extension SafeLoadingOverlayExtension on Widget {
  /// Wrap widget with safe loading overlay
  Widget withSafeLoadingOverlay({
    required bool isLoading,
    String? loadingMessage,
    Color? overlayColor,
    Color? loadingDotsColor,
  }) {
    return SafeLoadingOverlay(
      isLoading: isLoading,
      loadingMessage: loadingMessage,
      overlayColor: overlayColor,
      loadingDotsColor: loadingDotsColor,
      child: this,
    );
  }
}
