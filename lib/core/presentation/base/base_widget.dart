import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Base class for common widgets providing reusable UI components.
///
/// Includes loading, error, empty, success, info, skeleton, scrollable, and refreshable widgets.
/// Extend this class to use these helpers across your app.
abstract class BaseWidget extends StatelessWidget {
  /// Creates a [BaseWidget] instance.
  const BaseWidget({super.key});

  /// Builds a loading widget with an optional [message].
  ///
  /// Typically used while waiting for async operations.
  Widget buildLoadingWidget({String? message}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: Dimens.md),
            TypographyText.bodyMedium(
              message,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  /// Builds an error widget with a retry option.
  ///
  /// [message] is displayed to the user.
  /// [onRetry] triggers when the retry button is pressed.
  /// [retryText] customizes the retry button label (default is "Retry").
  Widget buildErrorWidget(
    String message, {
    VoidCallback? onRetry,
    String? retryText,
  }) {
    return _buildCenteredMessage(
      icon: Icons.error_outline,
      iconColor: AppColors.error,
      message: message,
      actionText: onRetry != null ? (retryText ?? 'Retry') : null,
      onAction: onRetry,
    );
  }

  /// Builds an empty state widget.
  ///
  /// [message] describes the empty state.
  /// Optional [icon], [onAction], and [actionText] can be provided.
  Widget buildEmptyWidget({
    required String message,
    IconData? icon,
    VoidCallback? onAction,
    String? actionText,
  }) {
    return _buildCenteredMessage(
      icon: icon ?? Icons.inbox_outlined,
      iconColor: AppColors.buttonColor,
      message: message,
      messageColor: AppColors.buttonColor,
      actionText: actionText,
      onAction: onAction,
    );
  }

  /// Builds a success widget.
  ///
  /// [message] is displayed along with a success icon.
  Widget buildSuccessWidget({
    required String message,
    IconData? icon,
    VoidCallback? onAction,
    String? actionText,
  }) {
    return _buildCenteredMessage(
      icon: icon ?? Icons.check_circle_outline,
      iconColor: Colors.green,
      message: message,
      messageColor: Colors.green,
      actionText: actionText,
      onAction: onAction,
    );
  }

  /// Builds an info widget.
  ///
  /// [message] is displayed along with an info icon.
  Widget buildInfoWidget({
    required String message,
    IconData? icon,
    VoidCallback? onAction,
    String? actionText,
  }) {
    return _buildCenteredMessage(
      icon: icon ?? Icons.info_outline,
      iconColor: Colors.blue,
      message: message,
      messageColor: Colors.blue,
      actionText: actionText,
      onAction: onAction,
    );
  }

  /// Internal helper to build a centered message widget with an optional action button.
  Widget _buildCenteredMessage({
    required IconData icon,
    required Color iconColor,
    required String message,
    Color? messageColor,
    String? actionText,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: Dimens.xxxxll, color: iconColor),
            const SizedBox(height: Dimens.md),
            TypographyText.bodyLarge(
              message,
              textAlign: TextAlign.center,
              color: messageColor,
            ),
            if (onAction != null && actionText != null) ...[
              const SizedBox(height: Dimens.md),
              ElevatedButton(
                onPressed: onAction,
                child: TypographyText.bodyMedium(actionText),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Builds a skeleton loading widget for list placeholders.
  ///
  /// [itemCount] defines how many items to show.
  /// [height] is the height of each skeleton item.
  /// [spacing] is the vertical spacing between items.
  Widget buildSkeletonWidget({
    int itemCount = 3,
    double height = 60,
    double spacing = 8,
  }) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          height: height,
          margin: EdgeInsets.only(bottom: spacing),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(Dimens.borderRadius),
          ),
        );
      },
    );
  }

  /// Builds a refreshable widget wrapping [child].
  ///
  /// [onRefresh] is called when the user performs a pull-to-refresh gesture.
  Widget buildRefreshableWidget({
    required Widget child,
    required VoidCallback onRefresh,
  }) {
    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: child,
    );
  }

  /// Builds a scrollable widget wrapping [child].
  ///
  /// [padding] defines padding around the content.
  /// [physics] defines scroll behavior.
  Widget buildScrollableWidget({
    required Widget child,
    EdgeInsetsGeometry? padding,
    ScrollPhysics? physics,
  }) {
    return SingleChildScrollView(
      padding: padding ?? const EdgeInsets.all(Dimens.lg),
      physics: physics,
      child: child,
    );
  }
}
