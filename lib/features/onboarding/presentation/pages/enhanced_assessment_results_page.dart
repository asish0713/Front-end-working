import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/services/assessment_service.dart';

/// Enhanced Assessment Results Page that fetches data from API
class EnhancedAssessmentResultsPage extends StatefulWidget {
  final String? profileImageUrl;
  final String userName;
  final String userId;
  final String? userToken;
  final AssessmentService assessmentService;

  const EnhancedAssessmentResultsPage({
    super.key,
    this.profileImageUrl,
    this.userName = "User",
    required this.userId,
    this.userToken,
    required this.assessmentService,
  });

  @override
  State<EnhancedAssessmentResultsPage> createState() => _EnhancedAssessmentResultsPageState();
}

class _EnhancedAssessmentResultsPageState extends State<EnhancedAssessmentResultsPage> {
  late Future<AssessmentData?> _assessmentFuture;

  String get initials {
    final names = widget.userName.split(' ');
    if (names.length > 1 && names[1].isNotEmpty) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    } else if (names.isNotEmpty && names[0].isNotEmpty) {
      return names[0][0].toUpperCase();
    }
    return 'U';
  }

  @override
  void initState() {
    super.initState();
    _assessmentFuture = widget.assessmentService.getAssessmentResults(
      userId: widget.userId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: FutureBuilder<AssessmentData?>(
        future: _assessmentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState();
          } else if (snapshot.hasError) {
            return _buildErrorState(snapshot.error.toString());
          } else if (snapshot.hasData && snapshot.data != null) {
            return _buildSuccessState(snapshot.data!);
          } else {
            // Data is null - user hasn't completed assessment
            return _buildAssessmentIncompleteState();
          }
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => context.pop(),
      ),
      title: Text(
        'Assessment Results',
        style: GoogleFonts.inter(
          color: Colors.black,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.black),
          onPressed: _refreshResults,
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Analyzing your personality...',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            'This may take a few moments',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.r,
              color: Colors.red,
            ),
            SizedBox(height: 16.h),
            Text(
              'Unable to Load Results',
              style: GoogleFonts.inter(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'There was a problem loading your assessment results. Please check your connection and try again.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: _refreshResults,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF28C46A),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
            ),
            SizedBox(height: 12.h),
            TextButton(
              onPressed: () => _showCachedResults(),
              child: const Text('View Cached Results'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssessmentIncompleteState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: const Color(0xFF28C46A).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.psychology_outlined,
                size: 64.r,
                color: const Color(0xFF28C46A),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Ready to Discover Yourself?',
              style: GoogleFonts.inter(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Hello ${widget.userName}! 👋',
              style: GoogleFonts.inter(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF28C46A),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Complete our personality assessment to unlock insights about your work style, strengths, and unique traits.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: 32.h),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF28C46A), Color(0xFF20A85A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: ElevatedButton(
                onPressed: () => context.go(AppRoutes.assessmentOnboarding),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.play_arrow, color: Colors.white, size: 24.r),
                    SizedBox(width: 8.w),
                    Text(
                      'Start Assessment',
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timer_outlined, size: 16.r, color: Colors.grey[500]),
                SizedBox(width: 4.w),
                Text(
                  'Takes about 5-10 minutes',
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessState(AssessmentData data) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 16.h),
                _buildProfileSection(),
                SizedBox(height: 24.h),
                _buildSoftAnchorSection(data),
                SizedBox(height: 32.h),
                _buildWorkTraitsSection(data),
                SizedBox(height: 100.h), // Space for bottom button
              ],
            ),
          ),
        ),
        _buildBottomButton(),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Column(
      children: [
        if (widget.profileImageUrl != null)
          CircleAvatar(
            radius: 45.r,
            backgroundImage: NetworkImage(widget.profileImageUrl!),
          )
        else
          CircleAvatar(
            radius: 45.r,
            backgroundColor: Colors.grey[200],
            child: Text(
              initials,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
        SizedBox(height: 16.h),
        Text(
          'Hello, ${widget.userName}!',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildSoftAnchorSection(AssessmentData data) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Text(
            data.softAnchor.isNotEmpty ? data.softAnchor : "Your Personality Type",
            style: GoogleFonts.inter(
              color: Colors.black,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "Primary Personality Profile",
            style: GoogleFonts.inter(
              color: const Color(0xFF28C46A),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            data.softAnchorDescription.isNotEmpty
                ? data.softAnchorDescription
                : "Your personality analysis will appear here once completed.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.black87,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkTraitsSection(AssessmentData data) {
    if (data.workTraits.isEmpty) {
      return Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Text(
          'Work traits analysis will appear here once available.',
          style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Work Style Traits',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.h),
          ...data.workTraits.map((trait) => _buildTraitItem(trait)).toList(),
        ],
      ),
    );
  }

  Widget _buildTraitItem(WorkTrait trait) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  trait.name,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Color(int.parse('0xFF${trait.levelColor.substring(1)}')),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  '${trait.percentage}%',
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          LinearProgressIndicator(
            value: trait.value,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              Color(int.parse('0xFF${trait.levelColor.substring(1)}')),
            ),
          ),
          if (trait.description.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              trait.description,
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                color: Colors.grey[600],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Positioned(
      bottom: 24.h,
      left: 24.w,
      right: 24.w,
      child: ElevatedButton(
        onPressed: () => context.go(AppRoutes.home),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF28C46A),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          'Continue to Home',
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _refreshResults() {
    setState(() {
      _assessmentFuture = widget.assessmentService.getAssessmentResults(
        userId: widget.userId,
      );
    });
  }

  void _showCachedResults() async {
    try {
      final cachedData = await widget.assessmentService.getCachedResults(
        userId: widget.userId,
      );
      if (cachedData != null && mounted) {
        // Show cached results in a dialog or navigate to a cached results page
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Cached Results'),
            content: Text('Found cached results from ${cachedData.completedAt.toString()}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No cached results available')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to load cached results')),
      );
    }
  }
}