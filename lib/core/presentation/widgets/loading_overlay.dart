import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';

/// A reusable loading overlay widget that can be shown over any content
class LoadingOverlay extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final String? loadingMessage;
  final Color? overlayColor;
  final Color? loadingDotsColor;

  const LoadingOverlay({
    super.key,
    required this.child,
    required this.isLoading,
    this.loadingMessage,
    this.overlayColor,
    this.loadingDotsColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: ColoredBox(
              color: overlayColor ?? Colors.black.withValues(alpha: 0.5),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LoadingDots(
                      color: loadingDotsColor ?? AppColors.white,
                      size: 8,
                    ),
                    if (loadingMessage != null) ...[
                      const SizedBox(height: 16),
                      TypographyText.bodyMedium(
                        loadingMessage!,
                        color: AppColors.white,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Global loading overlay manager
class LoadingOverlayManager {
  static final Map<BuildContext, bool> _loadingStates = {};
  static const String _loadingDialogKey = 'loading_overlay_dialog';

  /// Check if loading overlay is currently shown for this context
  static bool isLoadingShown(BuildContext context) {
    return _loadingStates[context] ?? false;
  }

  /// Mark loading as shown for this context
  static void _setLoadingShown(BuildContext context, bool isShown) {
    if (isShown) {
      _loadingStates[context] = true;
    } else {
      _loadingStates.remove(context);
    }
  }

  /// Clean up loading state for disposed contexts
  static void cleanup(BuildContext context) {
    _loadingStates.remove(context);
  }
}

/// Extension to easily show/hide loading overlay using dialogs
extension LoadingOverlayExtension on BuildContext {
  /// Show a loading overlay dialog
  void showLoadingOverlay({String? message}) {
    // Don't show if already showing
    if (LoadingOverlayManager.isLoadingShown(this)) {
      return;
    }

    LoadingOverlayManager._setLoadingShown(this, true);

    showDialog(
      context: this,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.5),
      routeSettings: const RouteSettings(
        name: LoadingOverlayManager._loadingDialogKey,
      ),
      builder: (_) => PopScope(
        canPop: false,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LoadingDots(
                color: AppColors.white,
                size: 8,
              ),
              if (message != null) ...[
                const SizedBox(height: 16),
                TypographyText.bodyMedium(
                  message,
                  color: AppColors.white,
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    ).then((_) {
      // Clean up when dialog is dismissed
      LoadingOverlayManager._setLoadingShown(this, false);
    });
  }

  /// Hide the loading overlay dialog safely
  void hideLoadingOverlay() {
    // Only hide if we know loading overlay is shown
    if (!LoadingOverlayManager.isLoadingShown(this)) {
      return;
    }

    // Find and pop only the loading dialog
    Navigator.of(this).popUntil((route) {
      if (route.settings.name == LoadingOverlayManager._loadingDialogKey) {
        Navigator.of(this).pop();
        return true;
      }
      return route.isFirst;
    });

    LoadingOverlayManager._setLoadingShown(this, false);
  }

  /// Check if loading overlay is currently shown
  bool get isLoadingOverlayShown => LoadingOverlayManager.isLoadingShown(this);
}

/// A widget that shows loading state with optional message
class LoadingWidget extends StatelessWidget {
  final String? message;
  final Color? color;
  final double? size;

  const LoadingWidget({
    super.key,
    this.message,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LoadingDots(
            color: color ?? AppColors.greenColor,
            size: size ?? 8,
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            TypographyText.bodyMedium(
              message!,
              color: color ?? AppColors.textPrimary,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
