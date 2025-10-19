import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/playground_page.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:video_player/video_player.dart';

/// SplashPage is shown when the app launches.
///
/// It plays an intro video with a fade-in/fade-out logo overlay,
/// and once the video finishes, it dispatches [AuthStatusRequested]
/// to the [AuthBloc] to check the user’s authentication status.
class SplashPage extends BasePage {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaygroundPage(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            right: 0,
            child: Column(
              children: [
                _IntroSonaLoading(
                  // When the video ends, trigger authentication check
                  onVideoEnd: () =>
                      context.read<AuthBloc>().add(AuthStatusRequested()),
                ),
                SizedBox(height: MediaQuery.of(context).padding.top),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Private widget responsible for playing the intro video
/// and showing a fade-in/fade-out app name overlay.
///
/// Once the animation completes, it calls [onVideoEnd].
class _IntroSonaLoading extends StatefulWidget {
  const _IntroSonaLoading({required this.onVideoEnd});

  /// Callback executed when the intro video + animation sequence ends.
  final VoidCallback onVideoEnd;

  @override
  State<_IntroSonaLoading> createState() => _IntroSonaLoadingState();
}

class _IntroSonaLoadingState extends State<_IntroSonaLoading>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _animationController;
  late Animation<double> _fade;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    // Initialize the fade animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fade = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Initialize the video player
    _controller = VideoPlayerController.asset(Assets.introSona1)
      ..setLooping(false)
      ..initialize().then((_) async {
        setState(() => _initialized = true);
        await _controller.play();
        await _startAnimation();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  /// Runs the fade-in/fade-out sequence for the overlay logo.
  ///
  /// 1. Wait briefly before showing the logo.
  /// 2. Fade in the logo.
  /// 3. Keep it visible for 2 seconds.
  /// 4. Fade out the logo.
  /// 5. Trigger [widget.onVideoEnd].
  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 700)); // wait before show

    await _animationController.forward(); // fade in
    await Future.delayed(const Duration(seconds: 2)); // keep visible

    await _animationController.reverse(); // fade out
    widget.onVideoEnd();
  }

  @override
  Widget build(BuildContext context) {
    return _initialized
        ? Stack(
            alignment: Alignment.center,
            children: [
              // Background intro video
              AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
              // Overlay app name with fade animation
              FadeTransition(
                opacity: _fade,
                child: const SvgImageWidget(assetName: Assets.appName),
              ),
            ],
          )
        : const Offstage(); // Render nothing until video is initialized
  }
}
