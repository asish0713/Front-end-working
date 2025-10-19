import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/dashboard_response_model.dart';

abstract class DeactivatedPersonasRemoteDataSource {
  Future<DashboardResponseModel> getDeactivatedPersonas();
  Future<void> togglePersona(String personaId, bool isEnabled);
}

class DeactivatedPersonasRemoteDataSourceImpl extends BaseDataSource
    implements DeactivatedPersonasRemoteDataSource {
  DeactivatedPersonasRemoteDataSourceImpl({required BaseApiClient apiClient})
      : super(apiClient);

  @override
  Future<DashboardResponseModel> getDeactivatedPersonas() async {
    return getData<DashboardResponseModel>(
      '/user-preferences/tones-personas?category=All&enabledOnly=false',
      fromJson: (json) =>
          DashboardResponseModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<void> togglePersona(String personaId, bool isEnabled) async {
    await patchData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/persona/$personaId/toggle',
      data: {'isEnabled': isEnabled},
      fromJson: (json) => json as Map<String, dynamic>,
    );
  }
}
