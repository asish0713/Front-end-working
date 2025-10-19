import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/simple_trait_slider.dart';

class PersonaDetailsPage extends StatefulWidget {
  final PersonaType personaType;
  final String userName;

  const PersonaDetailsPage({
    super.key,
    required this.personaType,
    this.userName = "User", // Default name
  });

  @override
  State<PersonaDetailsPage> createState() => _PersonaDetailsPageState();
}

class _PersonaDetailsPageState extends State<PersonaDetailsPage> {
  Offset _draggablePosition = const Offset(200, 100);
  final GlobalKey _wheelKey = GlobalKey();

  String getInitials(String userName) {
    final names = userName.split(' ');
    if (names.length > 1 && names[1].isNotEmpty) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    } else if (names.isNotEmpty && names[0].isNotEmpty) {
      return names[0][0].toUpperCase();
    }
    return '';
  }

  String _getTitle() {
    switch (widget.personaType) {
      case PersonaType.work: return 'Work';
      case PersonaType.family: return 'Family';
      case PersonaType.personal: return 'Personal';
    }
  }

  @override
  Widget build(BuildContext context) {
    final traits = personaTraits[widget.personaType]!;
    
    // Get the actual logged-in user's name from AuthBloc
    final authState = context.watch<AuthBloc>().state;
    final actualUserName = authState.profile?.name ?? widget.userName;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 16.h),
                  // Header text with styled persona type
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.inter(color: Colors.black, fontSize: 22.sp, fontWeight: FontWeight.w600),
                      children: [
                        const TextSpan(text: 'Your '),
                        TextSpan(
                          text: _getTitle(),
                          style: GoogleFonts.inter(
                            color: const Color(0xFF28C46A),
                            decoration: TextDecoration.underline,
                            decorationColor: const Color(0xFF28C46A),
                          ),
                        ),
                        const TextSpan(text: ' Persona'),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  // Longer description with bold keywords
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.inter(color: Colors.black, fontSize: 15.sp, height: 1.4),
                      children: [
                        TextSpan(text: 'Your tone is likely ', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                        const TextSpan(text: 'clear, steady, and emotionally intelligent, warm without being overly personal. '),
                        TextSpan(text: 'Your persona role is likely ', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                        const TextSpan(text: 'harmonizer, quiet leader, and bridge-builder.'),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  // Interactive Color Wheel
                  SizedBox(
                    width: 310.w,
                    height: 310.w,
                    child: Stack(
                      key: _wheelKey,
                      alignment: Alignment.center,
                      children: [
                        Image.asset('assets/images/onboarding/color_wheel_with_text.png'),
                        // Black Sona Logo background
                        Container(
                          width: 80.r,
                          height: 80.r,
                          decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            Assets.appName,
                            height: 20.h,
                            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                          ),
                        ),
                        // Black Draggable "MD" circle
                        Positioned(
                          left: _draggablePosition.dx - (40.r / 2),
                          top: _draggablePosition.dy - (40.r / 2),
                          child: GestureDetector(
                            onPanUpdate: (details) { /* Drag logic */ },
                            child: Container(
                              width: 40.r,
                              height: 40.r,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                getInitials(actualUserName),
                                style: GoogleFonts.inter(color: Colors.white, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Chip(
                    label: Text('Drag icon to adjust traits', style: GoogleFonts.inter(color: const Color(0xFF6D6D72), fontSize: 12.sp, fontWeight: FontWeight.w500)),
                    backgroundColor: const Color(0xFFCBC9C3).withOpacity(0.3),
                    shape: const StadiumBorder(),
                  ),
                  SizedBox(height: 20.h),
                  Text('Reset Traits', style: GoogleFonts.inter(color: Colors.black, fontSize: 13.sp, fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                  SizedBox(height: 30.h),
                  // Divider line
                  const Divider(color: Color(0xFFE1DFDB), thickness: 0.75),
                  SizedBox(height: 30.h),
                  // Sliders Section
                  Text("Your ${_getTitle()} Traits", style: GoogleFonts.inter(fontSize: 18.sp, fontWeight: FontWeight.w600)),
                  SizedBox(height: 8.h),
                  Text("Drag sliders to adjust trait strengths and personality balance", style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.grey[600])),
                  SizedBox(height: 24.h),
                  ListView.separated(
                    itemCount: traits.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (context, index) => SizedBox(height: 16.h),
                    itemBuilder: (context, index) {
                      return SimpleTraitSlider(
                        leftLabel: traits[index]['left']!,
                        rightLabel: traits[index]['right']!,
                      );
                    },
                  ),
                  SizedBox(height: 150.h), // Space for floating button
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildFloatingButton(context),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingButton(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 17.h, 16.w, 24.h), // Adjusted bottom padding
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.45),
            border: Border.all(color: const Color(0xFFE1DFDB), width: 0.75),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          ),
          child: SizedBox(
            height: 48.h,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // --- NAVIGATION LOGIC ---
                if (widget.personaType == PersonaType.work) {
                  context.push('/persona-details/family');
                } else if (widget.personaType == PersonaType.family) {
                  context.push('/persona-details/personal');
                } else {
                  // After the last persona, go to trial payment
                  context.go('/trial');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.r),
                ),
              ),
              child: Text(
                'This Is Me',
                style: GoogleFonts.inter(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      // Always show the back button on this page
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => context.pop(),
      ),
      title: SvgPicture.asset(
        Assets.appName,
        height: 20.h,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 24.w),
          child: Text(
            '2 of 7', // Step counter
            style: GoogleFonts.inter(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}