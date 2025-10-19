import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_persona_entity.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/chip_button_widget.dart';

/// A widget that displays a list of chips, which can be selected and deleted.
/// This widget is used for displaying tones and personas.
class ChipListWidget extends BasePage {
  /// Creates a [ChipListWidget].
  const ChipListWidget({
    required this.choices,
    super.key,
    this.onSelected,
    this.onDeleted,
    this.selectedIndex,
    this.isTone = true,
  });

  /// The function to call when a chip is selected.
  final Function(int)? onSelected;

  /// The function to call when a chip is deleted.
  final Function(int)? onDeleted;

  /// The list of items to display as chips.
  final List<TonePersonalEntity> choices;

  /// The index of the currently selected chip.
  final int? selectedIndex;

  /// A boolean to indicate if the list is for tones or personas.
  final bool isTone;

  @override
  Widget build(BuildContext context) {
    // Ensures that only one slidable is open at a time.
    return SlidableAutoCloseBehavior(
      child: ListView.separated(
        shrinkWrap: true,
        // Disables scrolling for the list, as it's expected to be in a scrollable parent.
        physics: const NeverScrollableScrollPhysics(),
        itemCount: choices.length,
        itemBuilder: (context, index) =>
            renderItem(context, choices[index], index),
        separatorBuilder: (_, _) => SizedBox(height: Dimens.lineHeight10.h),
      ),
    );
  }

  /// Renders a single item in the list.
  Widget renderItem(BuildContext context, TonePersonalEntity item, int index) {
    // The main chip button widget.
    final Widget chipButtonWidget = ChipButtonWidget(
      title: item.title,
      isSelected: selectedIndex == index,
      onPressed: () => onSelected?.call(index),
    );

    // Special handling for custom tones or personas.
    if (item.value == Strings.customToneKey || !isTone) {
      // If it's the first item, add a header.
      if (index == 0) {
        return Column(
          children: [
            renderHeader(context),
            const SizedBox(height: Dimens.lineHeight10),
            chipButtonWidget,
          ],
        );
      }

      return chipButtonWidget;
    }

    // For other items, wrap them in an animated and slidable widget.
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: 1,
        child: Slidable(
          key: ValueKey(item.uuid),
          // The action pane is only shown if a delete handler is provided.
          endActionPane: onDeleted != null ? renderActionPane(index) : null,
          child: chipButtonWidget,
        ),
      ),
    );
  }

  /// Renders the action pane for the slidable, which contains the delete button.
  ActionPane renderActionPane(int index) {
    return ActionPane(
      motion: const DrawerMotion(),
      extentRatio: 0.3,
      children: [
        Expanded(
          child: SizedBox.expand(
            child: Container(
              width: Dimens.chipButtonHeight.w,
              height: Dimens.chipButtonHeight.w,
              margin: EdgeInsets.only(left: Dimens.xxss.w),
              child: Row(
                children: [
                  // The delete button.
                  CustomSlidableAction(
                    onPressed: (_) => onDeleted?.call(index),
                    padding: EdgeInsets.zero,
                    borderRadius: BorderRadius.circular(Dimens.borderRadius17),
                    backgroundColor: AppColors.textPrimary,
                    child: const Center(child: SvgImageWidget(assetName: Assets.delete)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Renders the header for the list, which shows the count of items.
  Widget renderHeader(BuildContext context) {
    return Container(
      width: Dimens.chipButtonWidth.w,
      height: Dimens.xxl,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F2F1),
        borderRadius: BorderRadius.circular(Dimens.borderRadius17),
      ),
      child: TextButton(
        style: TextButton.styleFrom(foregroundColor: AppColors.textPrimary),
        onPressed: null,
        child: Row(
          children: [
            Expanded(
              child: TypographyText(
                // The text depends on whether it's a tone or persona list.
                isTone
                    ? context.language.toneCount(choices.length - 1)
                    : context.language.personaCount(choices.length),
                style: AppTypography.bodySmallMedium,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
