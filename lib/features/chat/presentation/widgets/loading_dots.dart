import 'package:flutter/material.dart';

/// A widget that displays a loading animation with three dots.
class LoadingDots extends StatefulWidget {
  /// The color of the dots.
  final Color color;
  /// The size of each dot.
  final double size;
  /// Creates a [LoadingDots] widget.
  const LoadingDots({super.key, required this.color, this.size = 6});

  @override
  State<LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<LoadingDots>
    with SingleTickerProviderStateMixin {
  // The animation controller for the dots animation.
  late AnimationController _controller;
  // The animation for the first dot.
  late Animation<double> _animation1;
  // The animation for the second dot.
  late Animation<double> _animation2;
  // The animation for the third dot.
  late Animation<double> _animation3;

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller.
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();
    // Initialize the animation for the first dot.
    _animation1 = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );
    // Initialize the animation for the second dot.
    _animation2 = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeIn),
      ),
    );
    // Initialize the animation for the third dot.
    _animation3 = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    // Dispose the animation controller when the widget is disposed.
    _controller.dispose();
    super.dispose();
  }

  /// Builds a single dot with a scale animation.
  Widget _dot(Animation<double> animation) {
    return ScaleTransition(
      scale: animation,
      child: Container(
        width: widget.size,
        height: widget.size,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Arrange the three dots in a row.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [_dot(_animation1), _dot(_animation2), _dot(_animation3)],
    );
  }
}