import 'package:sona_mobile/core/error/exceptions.dart';
import 'package:sona_mobile/features/onboarding/data/datasources/assessment_remote_data_source.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';
import 'package:sona_mobile/features/onboarding/domain/repositories/assessment_repository.dart';

/// Implementation of assessment repository
class AssessmentRepositoryImpl implements AssessmentRepository {
  final AssessmentRemoteDataSource remoteDataSource;
  final AssessmentLocalDataSource localDataSource;

  AssessmentRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<AssessmentData> submitAssessment({
    required List<AssessmentResult> answers,
    required String userId,
  }) async {
    try {
      // Submit to remote API
      final result = await remoteDataSource.submitAssessment(
        answers: answers,
        userId: userId,
      );

      // Cache the result locally
      try {
        await localDataSource.cacheAssessmentResults(result);
      } catch (e) {
        // Cache failure shouldn't block the main operation
        // Log the error but continue
      }

      return result;
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to submit assessment: $e');
    }
  }

  @override
  Future<AssessmentData?> getAssessmentResults({
    required String userId,
  }) async {
    try {
      // Try to get from remote first
      final result = await remoteDataSource.getAssessmentResults(userId: userId);
      
      // Update local cache
      try {
        await localDataSource.cacheAssessmentResults(result);
      } catch (e) {
        // Cache failure shouldn't block the main operation
      }

      return result;
    } catch (e) {
      // If it's a ServerException with a 404-like message, return null (assessment not completed)
      if (e is ServerException && 
          (e.message.toLowerCase().contains('not found') || 
           e.message.toLowerCase().contains('404'))) {
        return null;
      }
      
      // If remote fails with other errors, try to get from cache
      try {
        final cachedResult = await localDataSource.getCachedAssessmentResults(userId);
        if (cachedResult != null) {
          return cachedResult;
        }
      } catch (cacheError) {
        // Both remote and cache failed
      }
      
      // For non-404 errors, still throw the exception
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to get assessment results: $e');
    }
  }

  @override
  Future<bool> hasCompletedAssessment({
    required String userId,
  }) async {
    try {
      // Check remote first
      return await remoteDataSource.hasCompletedAssessment(userId: userId);
    } catch (e) {
      // If remote fails, check cache
      try {
        return await localDataSource.hasAssessmentResultsCached(userId);
      } catch (cacheError) {
        // If both fail, return false
        return false;
      }
    }
  }

  @override
  Future<void> clearAssessmentResults({
    required String userId,
  }) async {
    try {
      // Clear from remote
      await remoteDataSource.clearAssessmentResults(userId: userId);
      
      // Clear from cache
      try {
        await localDataSource.clearCachedAssessmentResults(userId);
      } catch (e) {
        // Cache clear failure shouldn't block the main operation
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to clear assessment results: $e');
    }
  }

  @override
  Future<AssessmentData?> getCachedAssessmentResults({
    required String userId,
  }) async {
    try {
      return await localDataSource.getCachedAssessmentResults(userId);
    } catch (e) {
      // Return null if cache retrieval fails
      return null;
    }
  }
}