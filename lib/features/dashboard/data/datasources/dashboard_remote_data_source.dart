import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/dashboard_response_model.dart';

/// Remote data source for dashboard-related API calls
/// Handles communication with dashboard endpoints
/// Manages tones and personas data retrieval and updates
abstract class DashboardRemoteDataSource {
  Future<DashboardResponseModel> fetchTonesAndPersonas();
  Future<String> toggleTone(String toneId, bool isEnabled);
  Future<String> togglePersona(String personaId, bool isEnabled);
  Future<String> deleteTone(String toneId);
  Future<String> deletePersona(String personaId);
}

class DashboardRemoteDataSourceImpl extends BaseDataSource
    implements DashboardRemoteDataSource {
  DashboardRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<DashboardResponseModel> fetchTonesAndPersonas() async {
    return getData<DashboardResponseModel>(
      '/user-preferences/tones-personas',
      fromJson: (json) =>
          DashboardResponseModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<String> toggleTone(String toneId, bool isEnabled) async {
    final response = await patchData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/tone/$toneId/toggle',
      data: {'isEnabled': isEnabled},
      fromJson: (json) => json as Map<String, dynamic>,
    );
    return response['message'] as String? ?? 'Toggle successful';
  }

  @override
  Future<String> togglePersona(String personaId, bool isEnabled) async {
    final response = await patchData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/persona/$personaId/toggle',
      data: {'isEnabled': isEnabled},
      fromJson: (json) => json as Map<String, dynamic>,
    );
    return response['message'] as String? ?? 'Toggle successful';
  }

  @override
  Future<String> deleteTone(String toneId) async {
    final response = await deleteData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/tone/$toneId',
      fromJson: (json) => json as Map<String, dynamic>,
    );
    return response['message'] as String? ?? 'Delete successful';
  }

  @override
  Future<String> deletePersona(String personaId) async {
    final response = await deleteData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/persona/$personaId',
      fromJson: (json) => json as Map<String, dynamic>,
    );
    return response['message'] as String? ?? 'Delete successful';
  }
}
