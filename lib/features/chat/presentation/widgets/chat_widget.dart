import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart' hide Assets;
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

/// A reusable widget for displaying a chat interface.
/// This widget provides a scaffold with a customized app bar and body.
class ChatWidget extends StatelessWidget {
  /// Creates a [ChatWidget].
  const ChatWidget({
    required this.body,
    this.leading,
    this.actions = const [],
    super.key,
  });

  /// The main content of the chat screen.
  final Widget body;

  /// An optional leading widget for the app bar (e.g., a menu icon).
  final Widget? leading;

  /// A list of action widgets for the app bar (e.g., buttons).
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    // The main scaffold for the chat screen.
    return Scaffold(
      // The app bar is created by the appBar method.
      appBar: appBar(context),
      backgroundColor: Colors.white,
      // Ensures the UI resizes when the keyboard appears.
      resizeToAvoidBottomInset: true, // Adjusts the body when keyboard is open
      // The body of the scaffold, with padding.
      body: Padding(
        padding: EdgeInsets.only(
          left: Dimens.horizontalPadding20.w,
          right: Dimens.horizontalPadding20.w,
          bottom: Dimens.verticalPadding.w,
          // Top padding is only applied in portrait mode.
          top: DeviceUtils.isPortrait(context) ? Dimens.verticalPadding.w : 0,
        ),
        child: body,
      ),
    );
  }

  /// Creates the [AppBar] for the chat screen.
  AppBar appBar(BuildContext context) {
    return AppBar(
      // The height of the toolbar depends on the device orientation.
      toolbarHeight: DeviceUtils.isPortrait(context)
          ? Dimens.toolbarHeight
          : null,
      // The title is an SVG image.
      title: Assets.images.chat.sona.svg(),
      centerTitle: true,
      backgroundColor: Colors.white,
      leading: leading,
      actions: actions,
      // Removes the shadow when scrolling.
      scrolledUnderElevation: 0,
    );
  }
}
