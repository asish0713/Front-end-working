import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/text_field_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Widget for editing personality traits during onboarding.
/// Allows user to search and select a trait, then add it.
class PersonalityTraitsEditWidget extends BasePage {
  const PersonalityTraitsEditWidget({
    required this.traitList,
    required this.onPersonalityTraits,
    this.mockList = const [],
    super.key,
  });

  /// List of already selected traits.
  final List<TraitModel> traitList;

  /// Optional mock trait list for testing.
  final List<TraitModel> mockList;

  /// Callback when a trait is added.
  final ValueChanged<TraitModel> onPersonalityTraits;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _PersonalityTraitsEditWidget(
      traitList: traitList,
      mockList: mockList,
      onPersonalityTraits: onPersonalityTraits,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _PersonalityTraitsEditWidget extends StatefulWidget {
  const _PersonalityTraitsEditWidget({
    required this.traitList,
    required this.onPersonalityTraits,
    this.mockList = const [],
  });
  final List<TraitModel> traitList;
  final List<TraitModel> mockList;
  final ValueChanged<TraitModel> onPersonalityTraits;

  @override
  State<_PersonalityTraitsEditWidget> createState() =>
      _PersonalityTraitsEditWidgetState();
}

/// State class for [_PersonalityTraitsEditWidget].
class _PersonalityTraitsEditWidgetState
    extends State<_PersonalityTraitsEditWidget> {
  /// Controller for the trait search text field.
  final textController = TextEditingController(text: '');

  /// Focus node for the search field.
  final focusNode = FocusNode();

  /// Whether the search field has focus.
  bool hasFocus = false;

  /// Current search query.
  String query = '';

  /// Currently selected trait.
  TraitModel? selectedTrait;

  /// All available traits (from mock or default).
  List<TraitModel> allTraits = [];

  /// Whether a trait is selected and can be added.
  bool get isContinue => selectedTrait != null;

  @override
  void initState() {
    // Listen for text and focus changes.
    textController.addListener(() => onTextChanged(textController.text));
    focusNode.addListener(onFocusChange);
    // Use mock list if provided, otherwise default.
    allTraits = List<TraitModel>.from(
      widget.mockList.isNotEmpty ? widget.mockList : Mocks.defaultTraitList,
    );
    super.initState();
  }

  @override
  void dispose() {
    // Remove listeners and dispose focus node.
    textController.removeListener(() => onTextChanged(textController.text));
    focusNode
      ..removeListener(onFocusChange)
      ..dispose();
    super.dispose();
  }

  /// Handles the add trait button press.
  void onContinue() {
    if (!isContinue) return;

    context.hideKeyboard();
    widget.onPersonalityTraits.call(selectedTrait!);
  }

  /// Handles changes in the search field.
  void onTextChanged(String text) {
    final queryText = text.trim();
    // Get available traits (excluding already selected ones)
    final availableTraits = _getAvailableTraits();
    final trait = availableTraits
        .where((t) => t.left.toLowerCase() == queryText.toLowerCase())
        .firstOrNull;

    setState(() {
      query = queryText;
      selectedTrait = trait;
    });
  }

  /// Handles focus changes for the search field.
  void onFocusChange() {
    setState(() {
      hasFocus = focusNode.hasFocus;
    });
  }

  /// Returns traits that haven't been selected yet.
  List<TraitModel> _getAvailableTraits() {
    final excludedKeys = widget.traitList.map((e) => e.keyLeft).toSet();
    return allTraits.where((t) => !excludedKeys.contains(t.keyLeft)).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Dismiss keyboard when tapping outside.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: SafeArea(child: _buildBody()),
      onTap: () => context.hideKeyboard(),
    );
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    final availableTraits = _getAvailableTraits();
    // Filter traits by query.
    final filtered = availableTraits
        .where(
          (t) =>
              query.isNotEmpty &&
              t.left.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Center(
          child: Container(
            padding: const EdgeInsets.only(
              left: Dimens.padding,
              right: Dimens.padding,
            ).w,
            margin: EdgeInsets.only(bottom: Dimens.lineHeight65.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Search field for traits.
                TextFieldWidget(
                  textAlign: TextAlign.center,
                  controller: textController,
                  focusNode: focusNode,
                  onChanged: onTextChanged,
                  hintStyle: AppTypography.bodyMedium.copyWith(
                    color: AppColors.grey,
                  ),
                  hintText: context.language.personalityTraitHintText,
                  boxShadow: const [],
                  cursorColor: AppColors.textPrimary,
                  style: AppTypography.traitHighlight,
                ),
                SizedBox(height: Dimens.lineHeight15.h),
                // Show autocomplete list if focused, otherwise hint text.
                if (hasFocus)
                  Container(
                    constraints: BoxConstraints(
                      maxHeight: Dimens.autoCompleteHeight.h,
                    ),
                    margin: EdgeInsets.only(top: Dimens.xxxs.h),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final trait = filtered[index];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedTrait = trait;
                              textController.text = trait.left;
                              query = trait.left;
                              textController.selection =
                                  TextSelection.fromPosition(
                                    TextPosition(
                                      offset: textController.text.length,
                                    ), // move cursor to end
                                  );
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: Dimens.xxss.h,
                            ),
                            child: Center(
                              child: _highlightedText(trait.left, query),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                else
                  TypographyText.bodySmall(
                    context.language.personalityTraitText,
                    textAlign: TextAlign.center,
                    color: AppColors.greyColor,
                  ),
              ],
            ),
          ),
        ),
        // Add trait button at the bottom.
        Positioned(
          bottom: 0,
          child: _buildButtons(context),
        ),
      ],
    );
  }

  /// Highlights the query text in the trait name.
  Widget _highlightedText(String text, String query) {
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();

    final spans = <TextSpan>[];
    var start = 0;

    while (true) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        // Add the rest
        spans.add(
          TextSpan(
            text: text.substring(start),
            style: AppTypography.traitHighlight.copyWith(
              color: const Color(0xFF808080),
            ),
          ),
        );
        break;
      }

      // Add normal text before match
      if (index > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, index),
            style: AppTypography.traitHighlight.copyWith(
              color: const Color(0xFF808080),
            ),
          ),
        );
      }

      // Add bold match
      spans.add(
        TextSpan(
          text: text.substring(index, index + query.length),
          style: AppTypography.traitHighlight,
        ),
      );

      start = index + query.length;
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(children: spans),
    );
  }

  /// Builds the add trait button.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        AppButton(
          title: context.language.personalityTraitAdd,
          onPressed: onContinue,
          backgroundColor: isContinue
              ? AppColors.textPrimary
              : AppColors.buttonGreyColor,
          textColor: isContinue
              ? AppColors.textInverse
              : AppColors.textGreyColor,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
