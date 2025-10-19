import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';

/// Widget for displaying a list of onboarding questions.
/// Shows each question in a paged view, allows answering yes/no,
/// and provides progress indicators and continue callback.
class QuestionListWidget extends BasePage {
  const QuestionListWidget({
    required this.textLink,
    required this.onContinue,
    this.questionList = const [],
    this.flex = 2,
    super.key,
  });

  /// Text to highlight in the question header.
  final String textLink;

  /// List of questions to display.
  final List<String> questionList;

  /// Callback when all questions are answered.
  final ValueChanged<List<bool>> onContinue;

  /// Flex value for layout.
  final int flex;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _QuestionListWidget(
      textLink: textLink,
      onContinue: onContinue,
      questionList: questionList,
      flex: flex,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _QuestionListWidget extends StatefulWidget {
  const _QuestionListWidget({
    required this.textLink,
    required this.onContinue,
    required this.questionList,
    required this.flex,
  });
  final String textLink;
  final List<String> questionList;
  final ValueChanged<List<bool>> onContinue;
  final int flex;

  @override
  State<_QuestionListWidget> createState() => _QuestionListWidgetState();
}

/// State class for [_QuestionListWidget].
class _QuestionListWidgetState extends State<_QuestionListWidget> {
  /// Controller for paging through questions.
  final pageController = PageController();

  /// Stores answers for each question.
  final List<bool> answers = [];

  /// Current page index.
  int currentPage = 0;

  /// Handles continue button press for each question.
  void onContinue(bool answer) {
    // Add answer to list.
    answers.add(answer);

    // If last question, trigger callback.
    if (currentPage == widget.questionList.length - 1) {
      widget.onContinue(answers);
      return;
    }

    // Move to next question.
    setState(() => currentPage++);
    pageController.animateToPage(
      currentPage,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut, // smooth swipe animation
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: Dimens.lineHeight34.h),
          child: _buildContent(context),
        ),

        // Question pager and progress dots.
        Expanded(
          child: Column(
            children: [
              Expanded(
                flex: context.isUnfolded ? 6 : widget.flex,
                child: PageView.builder(
                  controller: pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.questionList.length,
                  itemBuilder: (context, index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.only(
                        left: Dimens.padding.w,
                        right: Dimens.padding.w,
                        top: Dimens.questionHeaderHeight.h,
                      ),
                      child: TypographyText.bodyLargeX(
                        '“${widget.questionList[index]}”',
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
              // Progress indicator dots.
              Flexible(
                child: Align(
                  alignment: const Alignment(-1.1, -1.1),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      widget.questionList.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: Dimens.xxs,
                          vertical: Dimens.xs,
                        ),
                        width: Dimens.dotWidth.w,
                        height: Dimens.dotWidth.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentPage == index
                              ? AppColors.greenColor
                              : const Color(0xFFD3D3D3),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Yes/No buttons.
        _buildButtons(context),
      ],
    );
  }

  /// Builds the question header content.
  Widget _buildContent(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TypographyText.heading3(
          L10n.of(context)!.isThis,
          textAlign: TextAlign.center,
        ),
        TypographyText.linkTextRegular(
          widget.textLink,
          textAlign: TextAlign.center,
          decorationColor: AppColors.textPrimary,
        ),
        TypographyText.heading3('?', textAlign: TextAlign.center),
      ],
    );
  }

  /// Builds the yes/no answer buttons.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Dimens.md.h),
        AppButton(
          title: L10n.of(context)!.yes,
          onPressed: () => onContinue(true),
        ),
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.no,
          onPressed: () => onContinue(false),
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
