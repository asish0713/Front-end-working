import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/speech_bubble_painter.dart';

/// A widget that displays a chip with a delete button.
/// This widget is used to confirm the deletion of a tone or persona.
class DeleteChipWidget extends StatelessWidget {
  const DeleteChipWidget({
    super.key,
    this.onTapInside,
    this.onTapOutside,
    this.onCancel,
  });

  /// Callback for when a tap is detected inside the tap region.
  final TapRegionCallback? onTapInside;

  /// Callback for when a tap is detected outside the tap region.
  final TapRegionCallback? onTapOutside;

  /// Callback for when the cancel button is tapped.
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: SpeechBubblePainter(bubbleColor: AppColors.buttonColor),
      child: TapRegion(
        onTapInside: onTapInside,
        onTapOutside: onTapOutside,
        child: Material(
          color: Colors.transparent,
          child: Container(
            height: Dimens.iconWidth,
            padding: const EdgeInsets.only(
              left: Dimens.xxs,
              right: Dimens.verticalPadding,
            ),
            child: Row(
              children: [
                // The delete button.
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onCancel,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: Dimens.xs),
                    width: Dimens.iconWidth1,
                    height: Dimens.iconWidth1,
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(width: Dimens.verticalPadding),
                Padding(
                  padding: const EdgeInsets.only(bottom: Dimens.xs),
                  child: TypographyText.buttonText(
                    L10n.of(context)!.delete,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
