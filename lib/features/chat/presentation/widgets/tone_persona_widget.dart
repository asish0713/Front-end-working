import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_persona_entity.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';

/// A widget that displays a list of tones or personas as chips.
/// The chips can be selected, and they can also show a loading indicator.
class ToneAndPersonaWidget extends StatefulWidget {
  /// Creates a [ToneAndPersonaWidget].
  const ToneAndPersonaWidget({
    required this.choices,
    super.key,
    this.onSelected,
    this.onLongPress,
    this.selectedIndex,
    this.loadingIndex,
    this.isVisible = true,
    this.height = Dimens.shapeHeight,
    this.fontSize = Dimens.textFontSize,
    this.fontWeight = FontWeight.w500,
    this.padding = Dimens.horizontalPadding15,
  });

  /// The callback that is called when a chip is selected.
  final Function(int, int, String)? onSelected;

  /// The callback that is called when a chip is long-pressed.
  final Function(GlobalKey globalKey, int, int)? onLongPress;

  /// The index of the currently selected chip.
  final int? selectedIndex;

  /// The index of the chip that is currently loading.
  final int? loadingIndex;

  /// The list of choices to display as chips.
  final List<TonePersonalEntity> choices;

  /// Whether the widget is visible.
  final bool isVisible;

  /// The height of the widget.
  final double height;

  /// The font size of the text in the chips.
  final double fontSize;

  /// The font weight of the text in the chips.
  final FontWeight fontWeight;

  /// The horizontal padding of the chips.
  final double padding;

  @override
  State<ToneAndPersonaWidget> createState() => _ToneAndPersonaWidgetState();
}

class _ToneAndPersonaWidgetState extends State<ToneAndPersonaWidget> {
  /// Called when a chip is selected.
  void _onSelected(int index) {
    final choice = widget.choices[index];
    widget.onSelected?.call(index, choice.id, choice.value);
  }

  /// Called when a chip is long-pressed.
  void _onLongPress(GlobalKey globalKey, int index) {
    widget.onLongPress?.call(globalKey, index, widget.choices[index].id);
  }

  @override
  Widget build(BuildContext context) {
    // A horizontal list of chips.
    return SizedBox(
      height: widget.height,
      child: Center(
        child: ListView.separated(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: widget.choices.length,
          itemBuilder: (context, index) {
            // Build a single chip.
            return _buildChip(
              widget.selectedIndex == index,
              widget.loadingIndex == index,
              index,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            // A separator between the chips.
            return SizedBox(width: Dimens.xs.w);
          },
        ),
      ),
    );
  }

  /// Builds a single chip.
  Widget _buildChip(bool isSelected, bool isLoading, int index) {
    // A global key to get the position of the chip.
    final globalKey = GlobalKey();
    // The text color of the chip depends on its state.
    final textColor = !widget.isVisible
        ? Colors.grey.shade400
        : isLoading
        ? Colors
              .transparent // Make text transparent when loading
        : (isSelected ? AppColors.confirmButonColor : AppColors.textColor);
    // The main container for the chip.
    return Container(
      key: ValueKey(widget.choices[index].id),
      child: Material(
        color: isSelected ? AppColors.textColor : AppColors.confirmButonColor,
        borderRadius: BorderRadius.circular(Dimens.lg),
        elevation: 0,
        // A gesture detector to handle taps and long presses.
        child: GestureDetector(
          key: globalKey,
          onLongPress:
              widget.isVisible &&
                  widget.choices[index].value != Strings.customToneKey
              ? () => _onLongPress(globalKey, index)
              : null,

          onTap: () {
            // Do nothing if the chip is already selected, loading, or not visible.
            if (isSelected || isLoading || !widget.isVisible) return;
            // Call the onSelected callback if the widget is visible.
            if (widget.isVisible) {
              _onSelected(index);
            }
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimens.xl),
            ),
            padding: EdgeInsets.symmetric(horizontal: widget.padding.w),
            child: Center(
              // A stack to overlay the loading indicator on top of the text.
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // The text of the chip.
                  TypographyText(
                    widget.choices[index].title,
                    style: AppTypography.buttonText.copyWith(
                      color: textColor,
                      fontSize: Dimens.textFontSize,
                    ),
                  ),
                  // The loading indicator.
                  if (isLoading)
                    LoadingDots(
                      color: isSelected ? Colors.white : AppColors.textColor,
                      size: 6,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
