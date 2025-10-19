import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/presentation/widgets/playground_page.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/login/login_bloc.dart';

class EmailLoginPage extends StatefulWidget {
  const EmailLoginPage({super.key});

  @override
  State<EmailLoginPage> createState() => _EmailLoginPageState();
}

class _EmailLoginPageState extends State<EmailLoginPage> {
  bool _isPasswordVisible = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundPage(
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            context.go(AppRoutes.assessmentOnboarding);
          } else if (state is LoginFailure) {
            ToastUtils.showToast(message: state.error);
          }
        },
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                _buildHeader(context),
                const Spacer(),
                _buildContent(context),
                const Spacer(),
                _buildFooter(context),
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
      child: SvgPicture.asset(
        Assets.appName,
        width: 60.w,
        height: 19.765.h,
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final inputBorderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(color: const Color(0xFFCBC9C3).withOpacity(0.3), width: 0.75),
    );

    final hintStyle = GoogleFonts.inter(
      color: const Color(0xFF888888),
      fontSize: 15.sp,
      fontWeight: FontWeight.w400,
    );

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Text(
            "Talk with Sona.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 32.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            "Sona helps your voice adapt, without losing what makes it yours.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.15,
            ),
          ),
          SizedBox(height: 60.h),
          Center(
            child: TextField(
              controller: _emailController,
              textAlign: TextAlign.center,
              textAlignVertical: TextAlignVertical.center,
              style: hintStyle.copyWith(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: hintStyle,
                border: inputBorderStyle,
                enabledBorder: inputBorderStyle,
                focusedBorder: inputBorderStyle,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 14.h,
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Center(
            child: TextField(
              controller: _passwordController,
              textAlign: TextAlign.center,
              textAlignVertical: TextAlignVertical.center,
              obscureText: !_isPasswordVisible,
              style: hintStyle.copyWith(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: hintStyle,
                border: inputBorderStyle,
                enabledBorder: inputBorderStyle,
                focusedBorder: inputBorderStyle,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 14.h,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    _isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: const Color(0xFF888888),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Center(
            child: Text(
              'Forgot password?',
              style: GoogleFonts.inter(
                color: const Color(0xFF888888),
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: const Color(0xFF888888),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          AppButton.social(
            title: "Sign In",
            onPressed: () {
              context.read<LoginBloc>().add(
                LoginWithEmailSubmitted(
                  email: _emailController.text,
                  password: _passwordController.text,
                ),
              );
            },
          ),
          SizedBox(height: 16.h),
          Text(
            "By signing up you accept our Terms & Conditions and Privacy Policy.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: const Color(0xFF888888).withOpacity(0.75),
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.115,
            ),
          ),
        ],
      ),
    );
  }
}