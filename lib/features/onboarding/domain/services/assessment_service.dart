import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';
import 'package:sona_mobile/features/onboarding/domain/repositories/assessment_repository.dart';

/// Assessment service/use case for handling assessment operations
class AssessmentService {
  final AssessmentRepository repository;

  AssessmentService({required this.repository});

  /// Submit assessment answers and get personality analysis
  Future<AssessmentData> submitAssessment({
    required List<AssessmentResult> answers,
    required String userId,
  }) async {
    if (answers.isEmpty) {
      throw ArgumentError('Assessment answers cannot be empty');
    }
    
    return await repository.submitAssessment(
      answers: answers,
      userId: userId,
    );
  }

  /// Get existing assessment results for a user
  /// Returns null if no assessment has been completed
  Future<AssessmentData?> getAssessmentResults({
    required String userId,
  }) async {
    return await repository.getAssessmentResults(userId: userId);
  }

  /// Check if user has completed assessment
  Future<bool> hasCompletedAssessment({
    required String userId,
  }) async {
    return await repository.hasCompletedAssessment(userId: userId);
  }

  /// Retake assessment (clear previous results)
  Future<void> retakeAssessment({
    required String userId,
  }) async {
    return await repository.clearAssessmentResults(userId: userId);
  }

  /// Get cached assessment results (for offline viewing)
  Future<AssessmentData?> getCachedResults({
    required String userId,
  }) async {
    return await repository.getCachedAssessmentResults(userId: userId);
  }

  /// Validate assessment answers before submission
  bool validateAssessmentAnswers(List<AssessmentResult> answers) {
    if (answers.isEmpty) return false;
    
    // Check if all questions are answered
    for (int i = 0; i < answers.length; i++) {
      final answer = answers[i];
      if (answer.questionIndex != i) return false;
      if (answer.selectedAnswerIndex < 0) return false;
      if (answer.selectedAnswerText.trim().isEmpty) return false;
    }
    
    return true;
  }

  /// Get assessment completion percentage
  double getCompletionPercentage(List<AssessmentResult> answers, int totalQuestions) {
    if (totalQuestions <= 0) return 0.0;
    return (answers.length / totalQuestions).clamp(0.0, 1.0);
  }
}