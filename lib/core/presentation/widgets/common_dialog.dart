import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Extension on [BuildContext] to show a common customizable dialog.
///
/// This dialog supports:
/// - Optional title and description.
/// - Optional close icon.
/// - Customizable cancel and confirm buttons.
/// - Callbacks for cancel and confirm actions.
/// - Optional dismissibility.
extension CommonDialogExtension on BuildContext {
  /// Displays a common dialog.
  ///
  /// [title] and [description] are required strings for the dialog content.
  /// [iconCloseWidget] can override the default close icon.
  /// [buttonCancel] and [buttonConfirm] override the default localized button labels.
  /// [isDismissible] controls if tapping outside the dialog dismisses it.
  /// [isConfirm] controls if the confirm button is shown.
  /// [isClose] controls if the close icon is shown at the top.
  /// [onCancel] and [onConfirm] are callbacks for the respective buttons.
  Future<void> showCommonDialog({
    required String title,
    required String description,
    Widget? iconCloseWidget,
    String? buttonCancel,
    String? buttonConfirm,
    bool isDismissible = true,
    bool isConfirm = true,
    bool isClose = false,
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    return showGeneralDialog(
      context: this,
      barrierDismissible: isDismissible,
      barrierLabel: MaterialLocalizations.of(this).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (
        BuildContext buildContext,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
      ) {
        return Center(
          child: Container(
            width: MediaQuery.of(this).size.width - 10,
            height: MediaQuery.of(this).size.height - 80,
            padding: EdgeInsets.all(Dimens.lg.w),
            color: Colors.transparent,
            child: Stack(
              children: [
                // Optional close icon at top-right
                if (isClose)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: SizedBox(
                      width: Dimens.iconWidth.w,
                      height: Dimens.iconHeight.w,
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: Dimens.xl.w,
                      ),
                    ),
                  ),

                // Detect taps outside dialog to dismiss
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: isDismissible ? pop : null,
                ),

                // Main dialog content
                Center(
                  child: Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Dimens.lg.w),
                    ),
                    insetPadding: EdgeInsets.all(Dimens.lg.w),
                    child: Container(
                      padding: EdgeInsets.only(
                        top: Dimens.lg.w,
                        left: Dimens.lg.w,
                        right: Dimens.lg.w,
                        bottom: Dimens.xxs.w,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(Dimens.lg),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Optional circular icon at the top
                          Container(
                            width: Dimens.iconWidth.w,
                            height: Dimens.iconHeight.w,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.confirmButonColor,
                            ),
                            child: Align(
                              child: iconCloseWidget ??
                                  const Icon(
                                    Icons.close,
                                    color: Colors.black,
                                  ),
                            ),
                          ),
                          SizedBox(height: Dimens.sm.w),

                          // Title text
                          TypographyText.bodyMedium(
                            title,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: Dimens.xxs.w),

                          // Description text
                          TypographyText.bodySmall(
                            description,
                            color: AppColors.grey,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: Dimens.xl),

                          // Cancel button
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: Dimens.sm.w,
                            ),
                            width: double.infinity,
                            child: AppButton(
                              title: buttonCancel ?? L10n.of(this)!.cancel,
                              onPressed: () {
                                onCancel?.call();
                                pop();
                              },
                            ),
                          ),
                          SizedBox(height: Dimens.sm.w),

                          // Optional confirm button
                          if (isConfirm)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimens.sm.w,
                              ),
                              width: double.infinity,
                              child: AppButton(
                                title:
                                    buttonConfirm ?? L10n.of(this)!.confirm,
                                backgroundColor: AppColors.confirmButonColor,
                                textStyle: AppTypography.buttonText.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                                onPressed: () {
                                  onConfirm?.call();
                                  pop();
                                },
                              ),
                            ),
                          SizedBox(height: Dimens.lg.w),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      transitionBuilder:
          (dialogContext, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
