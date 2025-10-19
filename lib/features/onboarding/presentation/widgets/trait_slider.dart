import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/swipeable_item_widget.dart';

/// Model representing a personality trait with left/right values and descriptions.
class TraitModel {
  TraitModel({
    required this.left,
    required this.keyLeft,
    required this.right,
    required this.keyRight,
    required this.leftDescription,
    required this.rightDescription,
    required this.value,
    this.otherValue,
  });

  /// Converts JSON to TraitModel.
  factory TraitModel.fromJson(Map<String, dynamic> json) => TraitModel(
    left: json['left'] as String,
    keyLeft: json['keyLeft'] as String,
    right: json['right'] as String,
    keyRight: json['keyRight'] as String,
    leftDescription: json['leftDescription'] as String,
    rightDescription: json['rightDescription'] as String,
    value: (json['value'] as num).toDouble(),
    otherValue: (json['otherValue'] as num?)?.toDouble(),
  );

  /// Name and key for left trait.
  final String left;
  final String keyLeft;

  /// Name and key for right trait.
  final String right;
  final String keyRight;

  /// Description for left and right traits.
  final String leftDescription;
  final String rightDescription;

  /// Current slider value (0..1).
  double value;

  /// Optional secondary value for comparison.
  double? otherValue;

  /// Computed values for left/right (used in mapping).
  int valueLeft = 0;
  int valueRight = 0;

  /// Returns a copy with updated fields.
  TraitModel copyWith({
    String? left,
    String? keyLeft,
    String? right,
    String? keyRight,
    String? leftDescription,
    String? rightDescription,
    double? value,
    double? otherValue,
  }) {
    return TraitModel(
      left: left ?? this.left,
      keyLeft: keyLeft ?? this.keyLeft,
      right: right ?? this.right,
      keyRight: keyRight ?? this.keyRight,
      leftDescription: leftDescription ?? this.leftDescription,
      rightDescription: rightDescription ?? this.rightDescription,
      value: value ?? this.value,
      otherValue: otherValue ?? this.otherValue,
    );
  }

  /// Converts TraitModel to JSON.
  Map<String, dynamic> toJson() => {
    'type': 'TraitModel',
    'left': left,
    'keyLeft': keyLeft,
    'right': right,
    'keyRight': keyRight,
    'leftDescription': leftDescription,
    'rightDescription': rightDescription,
    'value': value,
    'otherValue': otherValue,
    'valueLeft': valueLeft,
    'valueRight': valueRight,
  };

  @override
  String toString() {
    return 'TraitModel(left: $left, right: $right, value: $value, otherValue: $otherValue, valueLeft: $valueLeft, valueRight: $valueRight)';
  }
}

/// Widget for displaying a trait slider with left/right labels and descriptions.
/// Supports swipe-to-delete and tooltip for descriptions.
class TraitSlider extends BasePage {
  const TraitSlider({
    required this.trait,
    required this.onChanged,
    this.enableSwipeToDelete = false,
    this.onDelete,
    super.key,
  });

  /// Trait to display.
  final TraitModel trait;

  /// Callback when slider value changes.
  final ValueChanged<double>? onChanged;

  /// Enables swipe-to-delete.
  final bool enableSwipeToDelete;

  /// Callback when trait is deleted.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return _TraitSlider(
      trait: trait,
      onChanged: onChanged,
      enableSwipeToDelete: enableSwipeToDelete,
      onDelete: onDelete,
    );
  }
}

/// Internal stateful widget for handling slider UI and logic.
class _TraitSlider extends StatefulWidget {
  const _TraitSlider({
    required this.trait,
    required this.onChanged,
    this.enableSwipeToDelete = false,
    this.onDelete,
  });
  final TraitModel trait;
  final ValueChanged<double>? onChanged;
  final bool enableSwipeToDelete;
  final VoidCallback? onDelete;

  @override
  State<_TraitSlider> createState() => _TraitSliderState();
}

/// State class for [_TraitSlider].
/// Manages slider value, tooltip, and swipe-to-delete.
class _TraitSliderState extends State<_TraitSlider> {
  OverlayEntry? _overlayEntry;
  late double _value;
  double? _otherValue;

  /// Slider steps for division dots.
  final List<double> steps = [0, 0.25, 0.5, 0.75, 1]; // 4 divisions = 5 points

  @override
  void initState() {
    _value = widget.trait.value; // start with given value
    _otherValue = widget.trait.otherValue;
    super.initState();
  }

  @override
  void dispose() {
    removeTooltip();
    super.dispose();
  }

  /// Handles slider value change.
  void onChanged(double newValue) {
    setState(() {
      _value = newValue; // update UI
    });

    widget.onChanged?.call(_value);
  }

  /// Removes the tooltip overlay.
  void removeTooltip() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  /// Shows delete confirmation dialog.
  void _showDeleteConfirmation(BuildContext context) {
    final traitName = '${widget.trait.left} - ${widget.trait.right}';
    context.showCommonDialog(
      title: L10n.of(context)!.titleDeleteTraitDialog,
      description: L10n.of(context)!.contentDeleteTraitDialog(traitName),
      iconCloseWidget: const Icon(Icons.delete_outline, color: Colors.red),
      buttonCancel: L10n.of(context)!.cancel,
      buttonConfirm: L10n.of(context)!.delete,
      onCancel: () {
        // Dialog will be closed automatically by CommonDialogExtension
      },
      onConfirm: () {
        widget.onDelete?.call();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimens.padding),
      child: Column(
        children: [
          // Labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildActionText(
                widget.trait.left,
                widget.trait.leftDescription,
                true,
              ),
              buildActionText(
                widget.trait.right,
                widget.trait.rightDescription,
                false,
              ),
            ],
          ),

          const SizedBox(height: Dimens.xs),

          // Slider with custom track and division dots.
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final trackWidth = constraints.maxWidth;
              return Stack(
                alignment: Alignment.center,
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackShape: const CustomTrackShape(
                        activeHeight: 1, // bold left side
                        inactiveHeight: 1, // thin right side
                      ),
                      activeTrackColor: AppColors.borderColor,
                      inactiveTrackColor: AppColors.borderColor,
                      thumbColor: AppColors.greenColor,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: Dimens.xs,
                        elevation: 0,
                      ),
                      overlayShape: SliderComponentShape.noOverlay,
                      tickMarkShape: const RoundSliderTickMarkShape(
                        tickMarkRadius: 2,
                      ), // bigger dots
                      activeTickMarkColor: AppColors.textPrimary,
                      inactiveTickMarkColor: AppColors.textPrimary,
                    ),
                    child: IgnorePointer(
                      ignoring: _otherValue != null,
                      child: Slider(
                        value: _value,
                        onChanged: onChanged,
                      ),
                    ),
                  ),
                  if (_otherValue != null)
                    Positioned(
                      left: (_otherValue! * trackWidth) - 6,
                      child: dot(AppColors.orangeColor),
                    ),

                  // Dots overlay for slider divisions.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: steps.map((d) {
                      final isVisible = (_value - d).abs() < 0.02;

                      return Container(
                        width: (Dimens.xxs / 2).w,
                        height: (Dimens.xxs / 2).w,
                        decoration: BoxDecoration(
                          color: isVisible
                              ? AppColors.transparent
                              : AppColors.textPrimary,
                          shape: BoxShape.circle,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              );
            },
          ),

          // Slider
          const SizedBox(height: Dimens.lineHeight17),
        ],
      ),
    );

    // Wrap with SwipeableItemWidget if swipe-to-delete is enabled
    if (widget.enableSwipeToDelete) {
      return SwipeableItemWidget(
        onDelete: () => _showDeleteConfirmation(context),
        ratio: 0.14,
        iconSize: 18,
        child: content,
      );
    }

    return content;
  }

  /// Builds a colored dot for slider overlays.
  Widget dot(Color color) {
    return Container(
      width: Dimens.md,
      height: Dimens.md,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  /// Builds the trait label with tooltip for description.
  Widget buildActionText(String title, String description, bool isLeft) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPressStart: (details) =>
          showTooltip(context, title, description, isLeft: isLeft),
      onLongPressEnd: (details) => removeTooltip(),
      child: TypographyText.bodySmall(
        title,
        fontWeight: FontWeight.w600,
        textAlign: TextAlign.center,
      ),
    );
  }

  /// Shows a tooltip overlay with trait description.
  void showTooltip(
    BuildContext context,
    String title,
    String description, {
    bool isLeft = true,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    // Cancel any existing timer + remove old overlay
    removeTooltip();

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: removeTooltip,
                child: const SizedBox.expand(),
              ),
            ),
            Positioned(
              top: offset.dy + size.height - Dimens.xxl.w,
              left: isLeft ? Dimens.padding.w : Dimens.tooltipWidth.w,
              right: isLeft ? Dimens.tooltipWidth.w : Dimens.padding.w,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimens.horizontalPadding15,
                    vertical: Dimens.verticalPadding,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.textInverse,
                    borderRadius: BorderRadius.circular(Dimens.borderRadius17),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 10,
                        color: Color(0x26000000),
                      ),
                    ],
                  ),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$title ',
                          style: AppTypography.bodySmallMedium,
                        ),
                        TextSpan(
                          text: description,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.greyColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    overlay.insert(_overlayEntry!);
  }
}

/// Custom slider track shape for trait slider.
/// Draws bold left and thin right sides for visual emphasis.
class CustomTrackShape extends SliderTrackShape {
  const CustomTrackShape({
    this.activeHeight = 6,
    this.inactiveHeight = 2,
  });

  final double activeHeight;
  final double inactiveHeight;

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    Offset? secondaryOffset,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    bool isDiscrete = false,
    bool isEnabled = false,
    required TextDirection textDirection,
  }) {
    final activePaint = Paint()..color = sliderTheme.activeTrackColor!;
    final inactivePaint = Paint()..color = sliderTheme.inactiveTrackColor!;

    final trackLeft = offset.dx;
    final trackRight = trackLeft + parentBox.size.width;

    // Active side (left of thumb)
    final activeRect = Rect.fromLTRB(
      trackLeft,
      (parentBox.size.height - activeHeight) / 2,
      thumbCenter.dx,
      (parentBox.size.height + activeHeight) / 2,
    );
    context.canvas.drawRect(activeRect, activePaint);

    // Inactive side (right of thumb)
    final inactiveRect = Rect.fromLTRB(
      thumbCenter.dx,
      (parentBox.size.height - inactiveHeight) / 2,
      trackRight,
      (parentBox.size.height + inactiveHeight) / 2,
    );
    context.canvas.drawRect(inactiveRect, inactivePaint);
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 2.0;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
