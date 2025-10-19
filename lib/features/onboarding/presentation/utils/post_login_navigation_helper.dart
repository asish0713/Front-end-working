import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/features/onboarding/domain/services/assessment_service.dart';

/// Example of how to integrate assessment results navigation after login
class PostLoginNavigationHelper {
  static Future<void> handlePostLoginNavigation({
    required BuildContext context,
    required String userId,
    required String? userToken,
    required AssessmentService assessmentService,
  }) async {
    try {
      // Check if user has completed assessment
      final hasCompleted = await assessmentService.hasCompletedAssessment(
        userId: userId,
      );

      if (!context.mounted) return;

      if (hasCompleted) {
        // User has completed assessment, show results
        context.go(
          '/assessment-results',
          extra: {
            'userId': userId,
            'userToken': userToken,
            'assessmentService': assessmentService,
          },
        );
      } else {
        // User hasn't completed assessment, redirect to assessment onboarding
        context.go(AppRoutes.assessmentOnboarding);
      }
    } catch (e) {
      if (!context.mounted) return;
      
      // Error checking assessment status, show error or go to default route
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading assessment status: $e'),
          action: SnackBarAction(
            label: 'Go to Home',
            onPressed: () => context.go(AppRoutes.home),
          ),
        ),
      );
    }
  }

  /// Handle successful Google Sign-In
  static Future<void> onGoogleSignInSuccess({
    required BuildContext context,
    required String userId,
    required String userToken,
    required AssessmentService assessmentService,
    String? userName,
    String? profileImageUrl,
  }) async {
    // Store authentication data if needed
    // await AuthLocalStorage.setToken(userToken);
    // await AuthLocalStorage.setUserId(userId);

    // Navigate based on assessment completion
    await handlePostLoginNavigation(
      context: context,
      userId: userId,
      userToken: userToken,
      assessmentService: assessmentService,
    );
  }

  /// Navigate to assessment results with user data
  static void navigateToAssessmentResults({
    required BuildContext context,
    required String userId,
    String? userToken,
    String? userName,
    String? profileImageUrl,
    required AssessmentService assessmentService,
  }) {
    context.go(
      '/assessment-results',
      extra: {
        'userId': userId,
        'userToken': userToken,
        'userName': userName ?? 'User',
        'profileImageUrl': profileImageUrl,
        'assessmentService': assessmentService,
      },
    );
  }

  /// Navigate to retake assessment
  static void navigateToRetakeAssessment({
    required BuildContext context,
    required String userId,
    required AssessmentService assessmentService,
  }) async {
    try {
      // Clear existing assessment results
      await assessmentService.retakeAssessment(userId: userId);
      
      if (!context.mounted) return;
      
      // Navigate to assessment onboarding
      context.go(AppRoutes.assessmentOnboarding);
    } catch (e) {
      if (!context.mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error clearing assessment: $e')),
      );
    }
  }
}

/// Example login screen integration
class ExampleLoginScreen extends StatelessWidget {
  final AssessmentService assessmentService;

  const ExampleLoginScreen({
    super.key,
    required this.assessmentService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _handleGoogleSignIn(context),
              child: const Text('Sign in with Google'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleGoogleSignIn(BuildContext context) async {
    try {
      // Simulate Google Sign-In process
      // In real implementation, you'd use your authentication service
      
      // Mock successful sign-in response
      const mockUserId = 'user_123';
      const mockUserToken = 'token_abc';
      const mockUserName = 'John Doe';
      const mockProfileImageUrl = 'https://example.com/profile.jpg';
      
      // Handle post-login navigation
      await PostLoginNavigationHelper.onGoogleSignInSuccess(
        context: context,
        userId: mockUserId,
        userToken: mockUserToken,
        assessmentService: assessmentService,
        userName: mockUserName,
        profileImageUrl: mockProfileImageUrl,
      );
    } catch (e) {
      if (!context.mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: $e')),
      );
    }
  }
}

/// Example of adding assessment results route to GoRouter
/*
Add this to your GoRouter configuration in app_router.dart:

GoRoute(
  path: '/assessment-results',
  builder: (context, state) {
    final extra = state.extra as Map<String, dynamic>?;
    
    if (extra == null) {
      // Redirect to home if no data provided
      return const Scaffold(
        body: Center(child: Text('Invalid navigation')),
      );
    }
    
    return EnhancedAssessmentResultsPage(
      userId: extra['userId'] as String,
      userToken: extra['userToken'] as String?,
      userName: extra['userName'] as String? ?? 'User',
      profileImageUrl: extra['profileImageUrl'] as String?,
      assessmentService: extra['assessmentService'] as AssessmentService,
    );
  },
),
*/