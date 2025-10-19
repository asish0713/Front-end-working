import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// A widget that displays an SVG image from the asset bundle.
///
/// [SvgImageWidget] wraps [SvgPicture.asset] and allows configuring
/// the width, height, fit, and optional color tint for the SVG.
class SvgImageWidget extends StatelessWidget {
  /// The asset path of the SVG image.
  final String assetName;

  /// The width of the SVG. If null, the widget sizes to its parent's constraints.
  final double? width;

  /// The height of the SVG. If null, the widget sizes to its parent's constraints.
  final double? height;

  /// How the SVG should be inscribed into the space allocated during layout.
  ///
  /// Defaults to [BoxFit.contain].
  final BoxFit fit;

  /// Optional color to tint the SVG.
  ///
  /// If provided, it uses a [ColorFilter] with [BlendMode.srcIn].
  final Color? color;

  /// Creates an [SvgImageWidget] with the given parameters.
  ///
  /// The [assetName] parameter is required.
  const SvgImageWidget({
    super.key,
    required this.assetName,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetName,
      width: width,
      height: height,
      fit: fit,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}
