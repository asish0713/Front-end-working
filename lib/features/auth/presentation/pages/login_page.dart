import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/login/login_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void _signInWithGoogle(BuildContext context) {
    context.read<LoginBloc>().add(LoginWithGoogleSubmitted());
  }

  void _signInWithApple(BuildContext context) {
    context.read<LoginBloc>().add(LoginWithAppleSubmitted());
  }

  void _signInWithLinkedIn(BuildContext context) {
    // Your LinkedIn logic would go here
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.go(AppRoutes.assessmentOnboarding);
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                _buildHeader(context),
                const Spacer(),
                _buildContent(context),
                const Spacer(),
                _buildLoginButtons(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16.h),
      child: SvgImageWidget(
        assetName: Assets.appName,
        width: 60.w,
        height: 19.765.h,
        color: Colors.white,
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        Text(
          L10n.of(context)!.talkSone,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 32.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          L10n.of(context)!.talkSoneHelp,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.15,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButtons(BuildContext context) {
    final loginBloc = context.watch<LoginBloc>();
    final loginState = loginBloc.state;

    return Column(
      children: [
        AppButton.social(
          title: L10n.of(context)!.linkedin,
          onPressed: () => _signInWithLinkedIn(context),
          icon: const SvgImageWidget(
            assetName: Assets.linkedin,
            color: AppColors.textPrimary,
          ),
          isLoading: loginState is LoginLoading && loginState.isLinkedIn,
        ),
        SizedBox(height: 16.h),
        if (Platform.isIOS) ...[
          AppButton.social(
            title: L10n.of(context)!.apple,
            onPressed: () => _signInWithApple(context),
            icon: const SvgImageWidget(
              assetName: Assets.apple,
              color: AppColors.textPrimary,
            ),
            isLoading: loginState is LoginLoading && loginState.isApple,
          ),
          SizedBox(height: 16.h),
        ],
        AppButton.social(
          title: L10n.of(context)!.google,
          onPressed: () => _signInWithGoogle(context),
          icon: const SvgImageWidget(
            assetName: Assets.google,
            color: AppColors.textPrimary,
          ),
          isLoading: loginState is LoginLoading && loginState.isGoogle,
        ),
        SizedBox(height: 16.h),
        AppButton.social(
          title: "Continue with Email",
          onPressed: () {
            context.go(AppRoutes.emailLogin);
          },
        ),
        SizedBox(height: Dimens.xl.h),
        // This uses RichText for better handling of interactive text later
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: GoogleFonts.inter(color: Colors.white, fontSize: 12.sp),
            children: [
              TextSpan(text: L10n.of(context)!.policyAgree),
              const TextSpan(text: ' '),
              TextSpan(
                text: L10n.of(context)!.terms,
                style: const TextStyle(decoration: TextDecoration.underline),
                // recognizer: TapGestureRecognizer()..onTap = () { /* Handle tap */ },
              ),
              const TextSpan(text: ' and '),
              TextSpan(
                text: L10n.of(context)!.policy,
                style: const TextStyle(decoration: TextDecoration.underline),
                // recognizer: TapGestureRecognizer()..onTap = () { /* Handle tap */ },
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}