import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/text_field_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';

/// A data class to hold information about a feedback option.
class FeedbackOption {
  /// Creates a [FeedbackOption].
  FeedbackOption({
    required this.title,
    required this.value,
    this.selected = false,
  });

  /// The title of the feedback option, displayed to the user.
  final String title;

  /// The value of the feedback option, used for internal processing.
  final String value;

  /// Whether the feedback option is selected or not.
  bool selected;

  FeedbackOption copyWith({bool? selected}) {
    return FeedbackOption(
      title: title,
      value: value,
      selected: selected ?? this.selected,
    );
  }
}

/// A utility class to show a feedback bottom sheet.
class FeedbackBottomSheet {
  /// Shows the feedback bottom sheet.
  ///
  /// The [context] is the build context from which to show the bottom sheet.
  /// The [onSubmit] callback is triggered when the user submits their feedback.
  static Future<void> show(
    BuildContext context, {
    required Function(String, List<String>) onSubmit,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimens.borderRadius),
        ),
      ),
      builder: (context) {
        // Using DraggableScrollableSheet to create a sheet that can be dragged and scrolled.
        return DraggableScrollableSheet(
          initialChildSize: 0.925,
          maxChildSize: 0.925,
          expand: false,
          builder: (context, scrollController) {
            return _FeedbackContent(onSubmit: onSubmit);
          },
        );
      },
    );
  }
}

/// The content of the feedback bottom sheet.
class _FeedbackContent extends StatefulWidget {
  /// Creates a [_FeedbackContent].
  const _FeedbackContent({required this.onSubmit});

  /// The callback function to be executed when the feedback is submitted.
  final Function(String, List<String>) onSubmit;

  @override
  State<_FeedbackContent> createState() => _FeedbackContentState();
}

/// The state for [_FeedbackContent].
class _FeedbackContentState extends State<_FeedbackContent> {
  // Controller for the text field to get the additional feedback.
  final textController = TextEditingController(text: '');
  // A global key for the text field.
  final GlobalKey textFieldKey = GlobalKey();

  // The index of the selected feedback option.
  int? selectedIndex;
  // The width of the text field.
  double textFieldWidth = 0;
  // A boolean to track if the user is typing in the text field.
  bool isTyping = false;

  List<FeedbackOption> feedbackOptions = <FeedbackOption>[];

  // A getter to get the list of selected feedback options.
  List<FeedbackOption> get selectedOptions =>
      feedbackOptions.where((e) => e.selected).toList();

  // A getter to check if the continue button should be enabled.
  bool get isContinue => isTyping || selectedOptions.isNotEmpty;

  @override
  void initState() {
    feedbackOptions = Mocks.feedbackOptions
        .map((e) => e.copyWith(selected: false))
        .toList();
    super.initState();
  }

  /// Called when the text in the text field changes.
  void onTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isTyping) {
      setState(() {
        isTyping = shouldBeTyping;
      });
    }
  }

  /// Called when the user submits the feedback.
  void onSubmit(String additionalFeedback, List<String> reasons) {
    // Hide the keyboard.
    DeviceUtils.hideKeyboard(context);
    // Close the bottom sheet.
    context.pop();
    // Call the onSubmit callback from the widget.
    widget.onSubmit.call(additionalFeedback, reasons);
  }

  @override
  Widget build(BuildContext context) {
    // A gesture detector to hide the keyboard when tapping outside the text field.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.hideKeyboard(),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: Dimens.lineHeight42.h,
            left: Dimens.padding.w,
            right: Dimens.padding.w,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // The header section of the bottom sheet.
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TypographyText.heading3(
                    context.language.helpImproveTitle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: Dimens.xxss.h),
                  TypographyText.bodySmall(
                    context.language.helpImproveSubTitle,
                    textAlign: TextAlign.center,
                    color: AppColors.greyColor,
                  ),

                  SizedBox(height: Dimens.lineHeight35.h),

                  // The text field for additional feedback.
                  LayoutBuilder(
                    builder: (context, constraints) {
                      textFieldWidth = constraints.maxWidth; // capture width
                      return TextFieldWidget(
                        key: textFieldKey,
                        controller: textController,
                        onChanged: onTextChanged,
                        textAlign: TextAlign.center,
                        hintText: context.language.helpImproveHintText,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: Dimens.horizontalPadding15.w,
                          vertical: Dimens.verticalPadding.h,
                        ),
                        maxLines: 5,
                        maxLength: null,
                        height: null,
                        hintStyle: AppTypography.bodyMedium,
                        boxShadow: const [],
                      );
                    },
                  ),
                ],
              ),

              SizedBox(height: Dimens.lineHeight35.h),
              // A divider to separate the sections.
              const Divider(
                height: 0,
                color: AppColors.borderColor,
                thickness: 0,
              ),
              SizedBox(height: Dimens.lineHeight35.h),

              // The list of feedback options.
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: feedbackOptions.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: Dimens.lineHeight10.h),
                  itemBuilder: (context, index) {
                    final feedback = feedbackOptions[index];
                    final isSelected = feedback.selected;
                    // A button for each feedback option.
                    return AppButton(
                      title: feedback.title,
                      backgroundColor: isSelected
                          ? AppColors.greenColor
                          : AppColors.textInverse,
                      textColor: isSelected
                          ? AppColors.textInverse
                          : AppColors.textPrimary,
                      borderColor: isSelected ? null : AppColors.borderColor,
                      onPressed: () {
                        setState(() {
                          feedbackOptions[index].selected =
                              !feedbackOptions[index].selected;
                        });
                      },
                    );
                  },
                ),
              ),

              // The submit button.
              AppButton(
                title: context.language.submit,
                onPressed: isContinue
                    ? () {
                        onSubmit(
                          textController.text.trim(),
                          selectedOptions.isNotEmpty
                              ? selectedOptions.map((e) => e.value).toList()
                              : [],
                        );
                      }
                    : null,
                backgroundColor: isContinue
                    ? AppColors.textPrimary
                    : AppColors.buttonGreyColor,
                textColor: isContinue
                    ? AppColors.textInverse
                    : AppColors.textGreyColor,
              ),
              SizedBox(height: Dimens.xxss.h),
            ],
          ),
        ),
      ),
    );
  }
}
