import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/features/onboarding/domain/services/assessment_service.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/enhanced_assessment_results_page.dart';

/// Example of how to integrate the new assessment system into your existing app
/// 
/// This file shows how to:
/// 1. Handle post-login navigation based on assessment status
/// 2. Show appropriate screens for completed vs incomplete assessments
/// 3. Gracefully handle API errors

class AssessmentIntegrationExample {
  /// Example: Handle navigation after successful Google Sign-In
  static Future<void> handlePostGoogleSignIn({
    required BuildContext context,
    required String userId,
    required String userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
  }) async {
    try {
      // Method 1: Quick boolean check
      final hasCompleted = await assessmentService.hasCompletedAssessment(
        userId: userId,
      );

      if (!context.mounted) return;

      if (hasCompleted) {
        // User has completed assessment - navigate to results
        _navigateToResults(
          context: context,
          userId: userId,
          userToken: userToken,
          userName: userName,
          profileImageUrl: profileImageUrl,
          assessmentService: assessmentService,
        );
      } else {
        // User hasn't completed assessment - navigate to onboarding
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (e) {
      if (!context.mounted) return;
      
      // Method 2: Fallback - try to fetch actual results
      await _handleAssessmentCheckFallback(
        context: context,
        userId: userId,
        userToken: userToken,
        userName: userName,
        profileImageUrl: profileImageUrl,
        assessmentService: assessmentService,
        error: e,
      );
    }
  }

  /// Alternative: Direct assessment data fetching approach
  static Future<void> handlePostLoginWithDataFetch({
    required BuildContext context,
    required String userId,
    required String userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
  }) async {
    try {
      // Directly try to fetch assessment data
      final assessmentData = await assessmentService.getAssessmentResults(
        userId: userId,
      );

      if (!context.mounted) return;

      if (assessmentData != null) {
        // Data exists - show results page
        _navigateToResults(
          context: context,
          userId: userId,
          userToken: userToken,
          userName: userName,
          profileImageUrl: profileImageUrl,
          assessmentService: assessmentService,
        );
      } else {
        // No data (null returned) - show assessment onboarding
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (e) {
      if (!context.mounted) return;
      
      // Error occurred - handle gracefully
      _handleAssessmentError(context, e);
    }
  }

  /// Navigate to assessment results page
  static void _navigateToResults({
    required BuildContext context,
    required String userId,
    String? userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
  }) {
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
  }

  /// Handle fallback when initial check fails
  static Future<void> _handleAssessmentCheckFallback({
    required BuildContext context,
    required String userId,
    String? userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
    required dynamic error,
  }) async {
    try {
      // Try to fetch cached results as fallback
      final cachedData = await assessmentService.getCachedResults(
        userId: userId,
      );

      if (cachedData != null && context.mounted) {
        // Found cached data - show results
        _navigateToResults(
          context: context,
          userId: userId,
          userToken: userToken,
          userName: userName,
          profileImageUrl: profileImageUrl,
          assessmentService: assessmentService,
        );
      } else if (context.mounted) {
        // No cached data - assume assessment incomplete
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (fallbackError) {
      if (context.mounted) {
        _handleAssessmentError(context, fallbackError);
      }
    }
  }

  /// Handle assessment-related errors
  static void _handleAssessmentError(BuildContext context, dynamic error) {
    // Show error message and provide options
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Unable to check assessment status'),
        action: SnackBarAction(
          label: 'Take Assessment',
          onPressed: () => context.go(AppRoutes.assessmentOnboarding),
        ),
      ),
    );
    
    // Default to assessment onboarding
    context.go(AppRoutes.assessmentOnboarding);
  }

  /// Example widget showing how to use the assessment system
  static Widget buildAssessmentAwareWidget({
    required String userId,
    required AssessmentService assessmentService,
    required Widget Function(bool hasCompleted) builder,
  }) {
    return FutureBuilder<bool>(
      future: assessmentService.hasCompletedAssessment(userId: userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        final hasCompleted = snapshot.data ?? false;
        return builder(hasCompleted);
      },
    );
  }
}

/// Example usage in a login screen or auth bloc:
/*
class ExampleLoginScreen extends StatelessWidget {
  final AssessmentService assessmentService;

  const ExampleLoginScreen({super.key, required this.assessmentService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => _handleGoogleSignIn(context),
          child: Text('Sign in with Google'),
        ),
      ),
    );
  }

  void _handleGoogleSignIn(BuildContext context) async {
    try {
      // Your existing Google Sign-In logic here
      final user = await GoogleSignIn().signIn();
      final auth = await user?.authentication;
      
      if (user != null && auth != null) {
        // After successful authentication:
        await AssessmentIntegrationExample.handlePostGoogleSignIn(
          context: context,
          userId: user.id,
          userToken: auth.accessToken ?? '',
          userName: user.displayName,
          profileImageUrl: user.photoUrl,
          assessmentService: assessmentService,
        );
      }
    } catch (e) {
      // Handle sign-in error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sign in failed: $e')),
      );
    }
  }
}
*/