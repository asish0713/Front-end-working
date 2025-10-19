import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:sona_mobile/features/onboarding/presentation/widgets/simple_trait_slider.dart'; // COMMENTED OUT - sliders disabled

class AssessmentResultsPage extends StatefulWidget {
  final String? profileImageUrl;
  final String userName;
  final PersonaType personaType;

  const AssessmentResultsPage({
    super.key,
    this.profileImageUrl,
    this.userName = "User", // Default name
    this.personaType = PersonaType.work, // Default to work persona
  });

  @override
  State<AssessmentResultsPage> createState() => _AssessmentResultsPageState();
}

class _AssessmentResultsPageState extends State<AssessmentResultsPage> {
  late Offset _draggablePosition; // Changed to late for random initialization
  late Offset _initialPosition; // Store the original random starting position
  bool _isPositionInitialized = false; // Track if position calculation is complete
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

  @override
  void initState() {
    super.initState();
    // Set default positions
    _draggablePosition = const Offset(0, 0); 
    _initialPosition = const Offset(0, 0);
    _isPositionInitialized = false;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('1. Post-frame callback initiated...');

      // Add a null check for the context
      final context = _wheelKey.currentContext;
      if (context == null) {
        print('Error: The context for _wheelKey is null. The widget might not be on screen.');
        return;
      }
      print('2. Context found successfully.');

      // Add a null check for the RenderBox
      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox == null) {
        print('Error: findRenderObject() returned null. Check if the key is on a valid widget.');
        return;
      }
      print('3. RenderBox found. Size: ${renderBox.size}');

      final center = Offset(renderBox.size.width / 2, renderBox.size.height / 2);
      final random = Random();

      // Boundaries
      const double minRadius = 45.0;
      final double maxRadius = (renderBox.size.width / 2) - 20.r;

      // Generate the initial random coordinates
      final randomAngle = random.nextDouble() * 2 * pi;
      final randomRadius = minRadius + random.nextDouble() * (maxRadius - minRadius);
      final initialPosition = Offset(
        center.dx + randomRadius * cos(randomAngle),
        center.dy + randomRadius * sin(randomAngle),
      );

      print('4. Position calculated. Updating state...');

      // Update state and enable the button
      setState(() {
        _initialPosition = initialPosition;
        _draggablePosition = initialPosition;
        _isPositionInitialized = true;
      });

      print('5. State updated. Button should now be enabled.');
    });
  }

  void _resetToInitialPosition() {
    setState(() {
      _draggablePosition = _initialPosition;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get the actual logged-in user's name from AuthBloc
    final authState = context.watch<AuthBloc>().state;
    final actualUserName = authState.profile?.name ?? widget.userName;
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          // 1. THE SCROLLABLE CONTENT (everything except the button)
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 41.94),
                  if (widget.profileImageUrl != null)
                    CircleAvatar(
                      radius: 45.r,
                      backgroundImage: NetworkImage(widget.profileImageUrl!),
                    )
                  else
                    CircleAvatar(
                      radius: 45.r,
                      backgroundColor: const Color(0xFFE8E8E8), // CHANGED: Better placeholder background
                      child: Icon(Icons.account_circle, size: 80.r, color: const Color(0xFF666666)), // CHANGED: Better icon and color
                    ),

                  SizedBox(height: 31),
                  Text(
                    "The Soft Anchor",
                    style: GoogleFonts.inter(
                        color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "(SI) Steadiness Influence Personality",
                    style: GoogleFonts.inter(
                        color: const Color(0xFF28C48A), // CHANGED: Dark gray/black instead of bright green
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 22.h),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      // This is the default style for the whole paragraph
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                      children: <TextSpan>[
                        // This is the bold part
                        TextSpan(
                          text: 'You are likely',
                          style: TextStyle(fontWeight: FontWeight.bold), // This overrides the default style to be bold
                        ),
                        // This is the rest of the text, which uses the default style
                        TextSpan(
                          text: ' peaceful and cooperative when working closely with others. You may tend to enjoy checking in regularly with your friends and colleagues, often asking mindful, personal questions.',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(
                    width: 310.w,
                    height: 310.w,
                    child: Stack(
                      key: _wheelKey,
                      alignment: Alignment.center,
                      children: [
                        Image.asset('assets/images/onboarding/color_wheel_with_text.png'),
                        Container(
                          width: 80.r,
                          height: 80.r,
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            Assets.appName,
                            height: 20.h,
                            colorFilter:
                                const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                          ),
                        ),
                        Positioned(
                          left: _draggablePosition.dx - (40.r / 2),
                          top: _draggablePosition.dy - (40.r / 2),
                          child: GestureDetector(
                            onPanUpdate: (details) {
                              final RenderBox renderBox =
                                  _wheelKey.currentContext!.findRenderObject() as RenderBox;
                              final center = Offset(renderBox.size.width / 2, renderBox.size.height / 2);
                              final newPosition = _draggablePosition + details.delta;
                              final distance = (newPosition - center).distance;
                              const double minRadius = 40.0; // Radius of the center circle
                              final double maxRadius = (renderBox.size.width / 2) - 20.r;

                              // Check if the new position is between the inner and outer boundaries
                              if (distance >= minRadius && distance <= maxRadius) {
                                setState(() {
                                  _draggablePosition = newPosition;
                                });
                              }
                            },
                            child: Container(
                              width: 40.r,
                              height: 40.r,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                getInitials(actualUserName),
                                style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 23.h),
                  Chip(
                    label: Text(
                      'Drag icon to adjust traits',
                      style: GoogleFonts.inter(
                          color: const Color(0xFF6D6D72),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    // CORRECTED: Using modern .withAlpha() instead of deprecated .withOpacity()
                    backgroundColor: const Color(0xFFCBC9C3).withAlpha(77), // 30% opacity (0.3 * 255 = 77)
                    // ADD THIS LINE TO MAKE IT MORE ROUNDED
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20), // More rounded pill shape
                    ),
                  ),
                  SizedBox(height: 14.h), // Reduced from 40.h to bring Reset Traits closer to drag icon
                  
                  // Trait Sliders Section - COMMENTED OUT
                  // _buildSlidersSection(context),
                  
                  TextButton(
                    // If not initialized, onPressed is null (disabled). Otherwise, it's the reset function.
                    onPressed: _isPositionInitialized ? _resetToInitialPosition : null,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Reset Traits',
                      style: GoogleFonts.inter(
                        // Change color based on whether the button is enabled
                        color: _isPositionInitialized ? Colors.black : Colors.grey,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  // Add extra padding at the bottom to ensure the last
                  // item can scroll up from behind the floating button.
                  SizedBox(height: 200.h),
                ],
              ),
            ),
          ),

          // 2. THE FLOATING "THIS IS ME" BUTTON
          Positioned(
            left: 0,
            right: 0,
            bottom: 16.h, // <-- LIFTED UP BY 16 PIXELS
            child: _buildFloatingButton(context),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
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
            '1 of 7',
            style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  // COMMENTED OUT: Helper method only used by sliders
  // String _getTitle() {
  //   switch (widget.personaType) {
  //     case PersonaType.work:
  //       return 'Work';
  //     case PersonaType.family:
  //       return 'Family';
  //     case PersonaType.personal:
  //       return 'Personal';
  //   }
  // }

  // COMMENTED OUT: _buildSlidersSection method
  // Widget _buildSlidersSection(BuildContext context) {
  //   // Get the correct list of traits based on the personaType
  //   final traits = personaTraits[widget.personaType]!;
  //
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         "Your ${_getTitle()} Traits", // Dynamic title
  //         style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.w600),
  //       ),
  //       SizedBox(height: 8.h),
  //       Text(
  //         "Drag sliders to adjust trait strengths and personality balance",
  //         style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.grey[600]),
  //       ),
  //       SizedBox(height: 24.h),
  //       ListView.separated(
  //         itemCount: traits.length,
  //         shrinkWrap: true,
  //         physics: const NeverScrollableScrollPhysics(),
  //         separatorBuilder: (context, index) => SizedBox(height: 16.h),
  //         itemBuilder: (context, index) {
  //           return SimpleTraitSlider(
  //             leftLabel: traits[index]['left']!,
  //             rightLabel: traits[index]['right']!,
  //             onChanged: (value) {
  //               print('${_getTitle()} Trait ${index + 1}: ${traits[index]['left']} <-> ${traits[index]['right']}, Value: $value');
  //             },
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }

  Widget _buildFloatingButton(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 17.h, 16.w, 17.h),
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
                context.go(AppRoutes.personaDetailsPath(widget.personaType));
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
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}