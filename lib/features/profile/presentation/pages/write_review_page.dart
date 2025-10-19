import 'package:auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_state.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

/// Function to show the write review as a bottom sheet
Future<void> showWriteReviewBottomSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) {
      return BlocProvider(
        create: (context) => BaseInjection.get<ReviewBloc>(),
        child: const WriteReviewBottomSheet(),
      );
    },
  );
}

/// Bottom sheet widget for writing reviews
class WriteReviewBottomSheet extends StatelessWidget {
  const WriteReviewBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Content
          const Expanded(child: _WriteReviewBottomSheetContent()),
        ],
      ),
    );
  }
}

/// Bottom sheet content widget for writing reviews
class _WriteReviewBottomSheetContent extends StatelessWidget
    with ReviewHelperMixin {
  const _WriteReviewBottomSheetContent();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReviewBloc, ReviewState>(
      listener: (context, state) {
        if (state is ReviewSubmitted) {
          showSuccessDialog(context);
        } else if (state is ReviewError) {
          showErrorDialog(context, state.message);
        }
      },
      builder: (context, state) {
        final isSubmitting = state is ReviewSubmitting;
        final formState = state is ReviewFormState
            ? state
            : const ReviewFormState();

        return Column(
          children: [
            // Header with Cancel and Submit buttons
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: TypographyText.bodyMedium(
                      L10n.of(context)!.cancel,
                      color: AppColors.starColor,
                    ),
                  ),
                  TypographyText.heading3(L10n.of(context)!.writeReviewTitle),
                  TextButton(
                    onPressed: formState.isValid && !isSubmitting
                        ? () => context.read<ReviewBloc>().add(
                            const SubmitReviewEvent(),
                          )
                        : null,
                    child: TypographyText.bodyMedium(
                      L10n.of(context)!.submit,
                      fontWeight: FontWeight.w600,
                      color: formState.isValid && !isSubmitting
                          ? AppColors.starColor
                          : AppColors.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            // Scrollable content
            Expanded(
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // App Info Section
                      Row(
                        children: [
                          Assets.images.onboarding.sonaIcon.svg(),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  Strings.appName,
                                  style: AppTypography.buttonTextPrimary,
                                ),
                                TypographyText.bodySmall(
                                  L10n.of(context)!.sonaAppDescription,
                                  color: AppColors.textGreyColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      const Divider(
                        height: 0.75,
                        thickness: 0.5,
                      ),

                      const SizedBox(height: 28),

                      // Rating Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TypographyText.bodySmall(
                            L10n.of(context)!.tapToRate,
                            color: AppColors.textGreyColor,
                            fontSize: 12.sp,
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: List.generate(5, (index) {
                                return GestureDetector(
                                  onTap: () {
                                    context.read<ReviewBloc>().add(
                                      UpdateRatingEvent(index + 1),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Icon(
                                      index < formState.rating
                                          ? Icons.star
                                          : Icons.star_border,
                                      size: 24.sp,
                                      color: AppColors.starColor,
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.inputColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            // Title Field
                            buildTextField(
                              context: context,
                              label: L10n.of(context)!.reviewTitle,
                              placeholder: L10n.of(context)!.optional,
                              initialValue: formState.title,
                              onChanged: (value) =>
                                  context.read<ReviewBloc>().add(
                                    UpdateTitleEvent(value),
                                  ),
                            ),

                            const Divider(
                              height: 0.75,
                              thickness: 0.5,
                            ),

                            // Review Field
                            buildTextField(
                              context: context,
                              label: L10n.of(context)!.reviewComment,
                              placeholder: L10n.of(context)!.optional,
                              initialValue: formState.comment,
                              maxLines: 5,
                              onChanged: (value) =>
                                  context.read<ReviewBloc>().add(
                                    UpdateCommentEvent(value),
                                  ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Nickname
                      BlocBuilder<AuthBloc, AuthState>(
                        bloc: context.read<AuthBloc>(),
                        builder: (context, state) {
                          return Row(
                            children: [
                              TypographyText.bodyMedium(
                                L10n.of(context)!.nickname(
                                  state.profile?.name ??
                                      state.profile?.email ??
                                      '',
                                ),
                                color: AppColors.textGreyColor,
                              ),
                            ],
                          );
                        },
                      ),

                      if (isSubmitting) ...[
                        const SizedBox(height: 32),
                        const Center(
                          child: LoadingDots(
                            color: AppColors.greenColor,
                            size: 8,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Helper methods for review functionality
mixin ReviewHelperMixin {
  Widget buildTextField({
    required BuildContext context,
    required String label,
    required String placeholder,
    required String initialValue,
    required Function(String) onChanged,
    int maxLines = 1,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 70,
          child: TypographyText.bodyMedium(
            label,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: AutoHideKeyboard(
            child: TextFormField(
              initialValue: initialValue,
              maxLines: 1,
              style: AppTypography.bodyMedium,
              decoration: InputDecoration(
                hintText: placeholder,
                hintStyle: const TextStyle(
                  color: AppColors.textSecondaryColor,
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
              onChanged: onChanged,
              textCapitalization: TextCapitalization.words,
            ),
          ),
        ),
      ],
    );
  }

  void showErrorDialog(BuildContext context, String message) {
    context.showCommonDialog(
      title: L10n.of(context)!.reviewError,
      description: message,
      iconCloseWidget: const Icon(
        Icons.error_outline,
        color: Colors.red,
        size: 32,
      ),
      buttonCancel: L10n.of(context)!.ok,
      isConfirm: false,
    );
  }

  void showSuccessDialog(BuildContext context) {
    context.showCommonDialog(
      title: L10n.of(context)!.reviewSubmitted,
      description: L10n.of(context)!.reviewSubmittedMessage,
      iconCloseWidget: const Icon(
        Icons.check_circle_outline,
        color: AppColors.greenColor,
        size: 32,
      ),
      buttonCancel: L10n.of(context)!.ok,
      isConfirm: false,
      onCancel: () {
        context.pop();
      },
    );
  }
}
