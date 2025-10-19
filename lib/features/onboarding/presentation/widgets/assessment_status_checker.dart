import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/enhanced_assessment_results_page.dart';
import 'package:sona_mobile/features/onboarding/domain/services/assessment_service.dart';

/// A widget that automatically checks assessment status and navigates accordingly
class AssessmentStatusChecker extends StatefulWidget {
  final String userId;
  final String? userToken;
  final String? userName;
  final String? profileImageUrl;
  final AssessmentService assessmentService;

  const AssessmentStatusChecker({
    super.key,
    required this.userId,
    this.userToken,
    this.userName,
    this.profileImageUrl,
    required this.assessmentService,
  });

  @override
  State<AssessmentStatusChecker> createState() => _AssessmentStatusCheckerState();
}

class _AssessmentStatusCheckerState extends State<AssessmentStatusChecker> {
  @override
  void initState() {
    super.initState();
    _checkAssessmentStatus();
  }

  Future<void> _checkAssessmentStatus() async {
    try {
      // Check if user has completed assessment by trying to fetch results
      final assessmentData = await widget.assessmentService.getAssessmentResults(
        userId: widget.userId,
      );

      if (!mounted) return;

      if (assessmentData != null) {
        // User has completed assessment, show results
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => EnhancedAssessmentResultsPage(
              userId: widget.userId,
              userToken: widget.userToken,
              userName: widget.userName ?? 'User',
              profileImageUrl: widget.profileImageUrl,
              assessmentService: widget.assessmentService,
            ),
          ),
        );
      } else {
        // User hasn't completed assessment, redirect to assessment onboarding
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (e) {
      if (!mounted) return;
      
      // On error, default to assessment onboarding with error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error checking assessment status. Please try again.'),
          action: SnackBarAction(
            label: 'Go to Home',
            onPressed: () => context.go(AppRoutes.home),
          ),
        ),
      );
      
      // Still redirect to assessment onboarding as fallback
      context.go(AppRoutes.assessmentOnboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF28C46A)),
            ),
            const SizedBox(height: 24),
            Text(
              'Checking your assessment status...',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper class for handling post-login navigation with assessment checking
class SmartNavigationHelper {
  /// Navigate to appropriate screen based on assessment completion
  static Future<void> navigateAfterLogin({
    required BuildContext context,
    required String userId,
    String? userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
  }) async {
    try {
      // Quick check for assessment completion
      final hasCompleted = await assessmentService.hasCompletedAssessment(
        userId: userId,
      );

      if (!context.mounted) return;

      if (hasCompleted) {
        // Navigate directly to results page
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => EnhancedAssessmentResultsPage(
              userId: userId,
              userToken: userToken,
              userName: userName ?? 'User',
              profileImageUrl: profileImageUrl,
              assessmentService: assessmentService,
            ),
          ),
        );
      } else {
        // Navigate to assessment onboarding
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (e) {
      if (!context.mounted) return;
      
      // On error, use the status checker widget for more detailed checking
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => AssessmentStatusChecker(
            userId: userId,
            userToken: userToken,
            userName: userName,
            profileImageUrl: profileImageUrl,
            assessmentService: assessmentService,
          ),
        ),
      );
    }
  }

  /// Check assessment status and return appropriate route
  static Future<String> getPostLoginRoute({
    required String userId,
    required AssessmentService assessmentService,
  }) async {
    try {
      final hasCompleted = await assessmentService.hasCompletedAssessment(
        userId: userId,
      );
      
      return hasCompleted ? AppRoutes.home : AppRoutes.assessmentOnboarding;
    } catch (e) {
      // Default to assessment onboarding on error
      return AppRoutes.assessmentOnboarding;
    }
  }
}