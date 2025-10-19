import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/profile/presentation/pages/getting_started_page.dart';
import 'package:video_player/video_player.dart';

/// A page that reviews the "Getting Started" step chosen by the user.
///
/// Displays a short looping video related to the step and provides
/// an action button at the bottom to proceed or navigate accordingly.
class GettingStartedReviewPage extends BasePage {
  /// Creates a [GettingStartedReviewPage].
  ///
  /// [type] determines which onboarding step is being reviewed
  /// and drives the displayed title, video, and action button.
  const GettingStartedReviewPage({
    required this.type,
    super.key,
  });

  /// The specific onboarding step being reviewed.
  final GettingStartedType type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: TypographyText.header(
          type.displayName, // Display name for the step
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: SafeArea(child: _buildButton(context)),
      body: SafeArea(
        child: _GettingStartedReviewBody(type: type),
      ),
    );
  }

  /// Builds the primary bottom button, which triggers navigation
  /// based on the [GettingStartedType].
  Widget _buildButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.lg.w),
      child: AppButton(
        title: type.action, // The action label (e.g., "Continue", "Setup")
        onPressed: () => _navigateGettingStarted(context),
      ),
    );
  }

  /// Handles navigation depending on the [GettingStartedType].
  void _navigateGettingStarted(BuildContext context) {
    switch (type) {
      case GettingStartedType.createMessage:
        context.go(AppRoutes.home);
      case GettingStartedType.setupVoiceAvatar:
        context.pop();
      case GettingStartedType.connectWithOthers:
        context.push(AppRoutes.connectedContacts);
      case GettingStartedType.buildCustomPersona:
        context.push(AppRoutes.personaBuilder);
      case GettingStartedType.manageYourAccount:
        context.push(AppRoutes.profile);
    }
  }
}

/// Private widget responsible for rendering the video preview
/// related to the selected [GettingStartedType].
class _GettingStartedReviewBody extends StatefulWidget {
  const _GettingStartedReviewBody({required this.type});

  /// The onboarding step that determines which video asset to load.
  final GettingStartedType type;

  @override
  State<_GettingStartedReviewBody> createState() =>
      _GettingStartedReviewBodyState();
}

class _GettingStartedReviewBodyState extends State<_GettingStartedReviewBody> {
  late VideoPlayerController _controller;

  /// Flag indicating whether the video has been successfully initialized.
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize video player with the asset from the selected type
    _controller = VideoPlayerController.asset(widget.type.assetName)
      ..setLooping(true) // Ensure video loops continuously
      ..initialize().then((_) async {
        // Once initialized, mark as ready and start playing
        setState(() => _initialized = true);
        await _controller.play();
      });
  }

  @override
  void dispose() {
    // Dispose the controller to free resources
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _initialized
        ? Center(
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller), // Render video
            ),
          )
        : const Offstage(); // Show nothing until video is initialized
  }
}
