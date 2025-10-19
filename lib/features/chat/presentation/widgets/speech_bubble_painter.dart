import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/dimens.dart';

/// A custom painter that draws a speech bubble shape.
class SpeechBubblePainter extends CustomPainter {
  /// The color of the speech bubble.
  final Color bubbleColor;
  /// The size of the tail of the speech bubble.
  final double tailSize;

  /// Creates a [SpeechBubblePainter].
  SpeechBubblePainter({required this.bubbleColor, this.tailSize = 8.0});

  @override
  void paint(Canvas canvas, Size size) {
    // The paint object used to draw the speech bubble.
    final paint = Paint()..color = bubbleColor;
    // The path object that defines the shape of the speech bubble.
    final path = Path();

    // Main bubble body (rounded rectangle)
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height - tailSize),
        const Radius.circular(Dimens.lg),
      ),
    );

    // Speech bubble tail (triangle)
    path.moveTo(size.width * 0.45, size.height - tailSize);
    path.lineTo(size.width * 0.5, size.height);
    path.lineTo(size.width * 0.55, size.height - tailSize);
    path.close();

    // Draw the path on the canvas.
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // The speech bubble does not need to be repainted unless its properties change.
    return false;
  }
}