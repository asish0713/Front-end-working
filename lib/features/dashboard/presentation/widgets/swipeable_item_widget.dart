import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

class SwipeableItemWidget extends StatelessWidget {
  final Widget child;
  final VoidCallback? onDelete;
  final bool isDeleting;
  final String? itemId;
  final double? ratio;
  final double? iconSize;

  static const extentRatio = 0.2;

  const SwipeableItemWidget({
    super.key,
    required this.child,
    this.onDelete,
    this.isDeleting = false,
    this.itemId,
    this.ratio,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isDeleting ? 0.0 : 1.0,
        child: isDeleting
            ? const SizedBox.shrink()
            : Slidable(
                key: ValueKey(itemId ?? child.hashCode),
                endActionPane: ActionPane(
                  motion: const DrawerMotion(),
                  extentRatio: ratio ?? extentRatio,
                  children: [
                    CustomSlidableAction(
                      onPressed: onDelete != null ? (_) => onDelete!() : null,
                      backgroundColor: AppColors.textPrimary,
                      foregroundColor: AppColors.white,
                      icon: Icons.delete_outline,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      iconSize: iconSize,
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      spacing: 4,
                    ),
                  ],
                ),
                child: child,
              ),
      ),
    );
  }
}

/// Signature for [CustomSlidableAction.onPressed].
typedef SlidableActionCallback = void Function(BuildContext context);

const int _kFlex = 1;
const Color _kBackgroundColor = Colors.white;
const bool _kAutoClose = true;

/// Represents a unified slidable action that can show an icon, a label, or both.
class CustomSlidableAction extends StatelessWidget {
  /// Creates a [CustomSlidableAction].
  ///
  /// The [flex], [backgroundColor], [autoClose] arguments must not be null.
  ///
  /// You must set either an [icon], a [label], or a [child].
  ///
  /// The [flex] argument must also be greater than 0.
  const CustomSlidableAction({
    super.key,
    this.flex = _kFlex,
    this.backgroundColor = _kBackgroundColor,
    this.foregroundColor,
    this.autoClose = _kAutoClose,
    this.borderRadius = const BorderRadius.all(Radius.zero),
    this.padding,
    required this.onPressed,
    this.child,
    this.icon,
    this.spacing = 4,
    this.iconSize,
    this.label,
  }) : assert(flex > 0),
       assert(child != null || icon != null || label != null);

  /// {@template slidable.actions.flex}
  /// The flex factor to use for this child.
  ///
  /// The amount of space the child's can occupy in the main axis is
  /// determined by dividing the free space according to the flex factors of the
  /// other [CustomSlidableAction]s.
  /// {@endtemplate}
  final int flex;

  /// {@template slidable.actions.backgroundColor}
  /// The background color of this action.
  ///
  /// Defaults to [Colors.white].
  /// {@endtemplate}
  final Color backgroundColor;

  /// {@template slidable.actions.foregroundColor}
  /// The foreground color of this action.
  ///
  /// Defaults to [Colors.black] if [background]'s brightness is
  /// [Brightness.light], or to [Colors.white] if [background]'s brightness is
  /// [Brightness.dark].
  /// {@endtemplate}
  final Color? foregroundColor;

  /// {@template slidable.actions.autoClose}
  /// Whether the enclosing [Slidable] will be closed after [onPressed]
  /// occurred.
  /// {@endtemplate}
  final bool autoClose;

  /// {@template slidable.actions.onPressed}
  /// Called when the action is tapped or otherwise activated.
  ///
  /// If this callback is null, then the action will be disabled.
  /// {@endtemplate}
  final SlidableActionCallback? onPressed;

  /// {@template slidable.actions.borderRadius}
  /// The borderRadius of this action
  ///
  /// Defaults to [BorderRadius.zero].
  /// {@endtemplate}
  final BorderRadius borderRadius;

  /// {@template slidable.actions.padding}
  /// The padding of the OutlinedButton
  /// {@endtemplate}
  final EdgeInsets? padding;

  /// Custom child widget. If provided, [icon] and [label] are ignored.
  final Widget? child;

  /// An icon to display above the [label].
  final IconData? icon;

  /// The space between [icon] and [label] if both set.
  ///
  /// Defaults to 4.
  final double spacing;

  /// A label to display below the [icon].
  final String? label;

  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final effectiveForegroundColor =
        foregroundColor ??
        (ThemeData.estimateBrightnessForColor(backgroundColor) ==
                Brightness.light
            ? AppColors.textPrimary
            : AppColors.white);

    // Build child widget
    Widget actionChild;
    if (child != null) {
      actionChild = child!;
    } else {
      final children = <Widget>[];

      if (icon != null) {
        children.add(
          SvgImageWidget(
            assetName: Assets.trash,
            width: iconSize,
            height: iconSize,
          ),
        );
      }

      if (label != null) {
        if (children.isNotEmpty) {
          children.add(SizedBox(height: spacing));
        }

        children.add(Text(label!, overflow: TextOverflow.ellipsis));
      }

      actionChild = children.length == 1
          ? children.first
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [...children.map((child) => Flexible(child: child))],
            );
    }

    return Expanded(
      flex: flex,
      child: SizedBox.expand(
        child: Padding(
          padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
          child: OutlinedButton(
            onPressed: () => _handleTap(context),
            style: OutlinedButton.styleFrom(
              padding: padding,
              backgroundColor: backgroundColor,
              disabledForegroundColor: effectiveForegroundColor.withValues(
                alpha: 0.38,
              ),
              iconColor: effectiveForegroundColor,
              foregroundColor: effectiveForegroundColor,
              shape: RoundedRectangleBorder(borderRadius: borderRadius),
              side: BorderSide.none,
            ),
            child: actionChild,
          ),
        ),
      ),
    );
  }

  void _handleTap(BuildContext context) {
    onPressed?.call(context);
    if (autoClose) {
      Slidable.of(context)?.close();
    }
  }
}
