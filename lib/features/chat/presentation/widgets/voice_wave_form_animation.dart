import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';

/// A stateful widget to create the simulated voice waveform animation.
class VoiceWaveFormAnimation extends StatefulWidget {
  /// Creates a [VoiceWaveFormAnimation].
  const VoiceWaveFormAnimation({super.key});

  @override
  State<VoiceWaveFormAnimation> createState() => VoiceWaveFormAnimationState();
}

/// The state for [VoiceWaveFormAnimation].
/// This class creates an animation of a voice waveform using a series of bars
/// that change in height.
class VoiceWaveFormAnimationState extends State<VoiceWaveFormAnimation>
    with SingleTickerProviderStateMixin {
  // The animation controller for the waveform animation.
  late AnimationController controller;
  // A random number generator to add some variation to the waveform.
  final Random random = Random();
  // The number of bars in the waveform.
  final int barCount = 40;

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller.
    controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1000,
      ), // Slower duration for a smoother wave
    )..repeat(); // The animation loops continuously
  }

  @override
  void dispose() {
    // Dispose the animation controller when the widget is disposed.
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // An animated builder to rebuild the widget when the animation controller's value changes.
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // A row of bars to create the waveform.
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(barCount, (index) {
            // Calculate a moving sine wave for a smooth base animation.
            final sineWave = sin((controller.value * 2 * pi) + (index * 0.4));

            // Add some randomness for a more organic, less uniform feel.
            final randomFactor =
                random.nextDouble() * 0.4 + 0.8; // Varies between 0.8 and 1.2

            // Map the sine wave from its -1 to 1 range to a 0 to 1 range for height calculation.
            final normalizedHeight = (sineWave + 1) / 2;

            // Define the maximum possible height for the bars.
            const maxHeight = 28.0;

            // Calculate the base height from the sine wave and add the random factor.
            final height = normalizedHeight * maxHeight * randomFactor;

            // Make the middle bars taller and the edge bars shorter for a more focused look.
            final distanceToCenter = (index - barCount / 4).abs();
            final scale = 1 - (distanceToCenter / (barCount / 2));
            final finalHeight = height * scale;

            // Use a faded color for bars further from the center to enhance the focus effect.
            final isFaded = index < barCount * 0 || index > barCount * 0.7;

            // A container for each bar in the waveform.
            return Container(
              width: 2.5,
              height: max(
                2.5,
                finalHeight,
              ), // Ensure a minimum height for the bars
              decoration: BoxDecoration(
                color: isFaded ? const Color(0xFFD3D3D3) : AppColors.textPrimary,
                borderRadius: BorderRadius.circular(Dimens.lg),
              ),
            );
          }),
        );
      },
    );
  }
}