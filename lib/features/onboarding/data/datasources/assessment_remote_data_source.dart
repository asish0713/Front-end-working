import 'dart:convert';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/core/error/exceptions.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';

/// Remote data source for assessment-related API calls
abstract class AssessmentRemoteDataSource {
  /// Submit assessment answers and get personality analysis
  Future<AssessmentData> submitAssessment({
    required List<AssessmentResult> answers,
    required String userId,
  });

  /// Get existing assessment results for a user
  Future<AssessmentData> getAssessmentResults({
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
}

/// Implementation of assessment remote data source
class AssessmentRemoteDataSourceImpl extends BaseDataSource implements AssessmentRemoteDataSource {
  AssessmentRemoteDataSourceImpl(super.apiClient);

  @override
  Future<AssessmentData> submitAssessment({
    required List<AssessmentResult> answers,
    required String userId,
  }) async {
    try {
      final requestData = {
        'userId': userId,
        'answers': answers.map((answer) => answer.toJson()).toList(),
        'submittedAt': DateTime.now().toIso8601String(),
      };

      final response = await apiClient.post(
        Endpoints.submitAssessment,
        data: requestData,
      );

      if (response.data != null) {
        return AssessmentData.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(message: 'No data received from assessment submission');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to submit assessment: $e');
    }
  }

  @override
  Future<AssessmentData> getAssessmentResults({
    required String userId,
  }) async {
    try {
      final response = await apiClient.get(
        '${Endpoints.assessmentResults}/$userId',
      );

      if (response.data != null) {
        return AssessmentData.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(message: 'No assessment results found for user');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to get assessment results: $e');
    }
  }

  @override
  Future<bool> hasCompletedAssessment({
    required String userId,
  }) async {
    try {
      final response = await apiClient.get(
        '${Endpoints.assessmentStatus}/$userId',
      );

      if (response.data != null) {
        final data = response.data as Map<String, dynamic>;
        return data['hasCompleted'] as bool? ?? false;
      }
      return false;
    } catch (e) {
      // If the endpoint fails, assume no assessment completed
      return false;
    }
  }

  @override
  Future<void> clearAssessmentResults({
    required String userId,
  }) async {
    try {
      await apiClient.delete(
        '${Endpoints.assessmentResults}/$userId',
      );
    } catch (e) {
      throw ServerException(message: 'Failed to clear assessment results: $e');
    }
  }
}

/// Local data source for caching assessment results
abstract class AssessmentLocalDataSource {
  /// Cache assessment results locally
  Future<void> cacheAssessmentResults(AssessmentData data);

  /// Get cached assessment results
  Future<AssessmentData?> getCachedAssessmentResults(String userId);

  /// Clear cached assessment results
  Future<void> clearCachedAssessmentResults(String userId);

  /// Check if assessment results are cached
  Future<bool> hasAssessmentResultsCached(String userId);
}

/// Implementation of assessment local data source using Hive
class AssessmentLocalDataSourceImpl implements AssessmentLocalDataSource {

  @override
  Future<void> cacheAssessmentResults(AssessmentData data) async {
    try {
      // Note: You'd need to register AssessmentData as a Hive type
      // For now, we'll store as JSON string
      final box = await _getBox();
      await box.put(data.userId, jsonEncode(data.toJson()));
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<AssessmentData?> getCachedAssessmentResults(String userId) async {
    try {
      final box = await _getBox();
      final jsonString = box.get(userId) as String?;
      
      if (jsonString != null) {
        final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
        return AssessmentData.fromJson(jsonData);
      }
      return null;
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> clearCachedAssessmentResults(String userId) async {
    try {
      final box = await _getBox();
      await box.delete(userId);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<bool> hasAssessmentResultsCached(String userId) async {
    try {
      // Note: For now, returning false until Hive implementation is complete
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<dynamic> _getBox() async {
    // Note: In a real implementation, you'd use Hive.openBox
    // For now, we'll use a simple in-memory storage approach
    throw UnimplementedError('Hive box implementation needed');
  }
}