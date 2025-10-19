import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';

/// Repository interface for assessment operations
abstract class AssessmentRepository {
  /// Submit assessment answers and get personality analysis
  Future<AssessmentData> submitAssessment({
    required List<AssessmentResult> answers,
    required String userId,
  });

  /// Get existing assessment results for a user
  /// Returns null if no assessment has been completed
  Future<AssessmentData?> getAssessmentResults({
    required String userId,
  });

  /// Check if user has completed assessment
  Future<bool> hasCompletedAssessment({
    required String userId,
  });

  /// Retake assessment (clear previous results)
  Future<void> clearAssessmentResults({
    required String userId,
  });

  /// Get cached assessment results (offline capability)
  Future<AssessmentData?> getCachedAssessmentResults({
    required String userId,
  });
}