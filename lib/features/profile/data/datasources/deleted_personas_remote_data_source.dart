import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/dashboard_response_model.dart';

abstract class DeletedPersonasRemoteDataSource {
  Future<DashboardResponseModel> getDeletedPersonas();
  Future<void> restorePersona(String personaId);
}

class DeletedPersonasRemoteDataSourceImpl extends BaseDataSource
    implements DeletedPersonasRemoteDataSource {
  DeletedPersonasRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<DashboardResponseModel> getDeletedPersonas() async {
    return getData<DashboardResponseModel>(
      '/user-preferences/tones-personas?category=All&isDeleted=true',
      fromJson: (json) =>
          DashboardResponseModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<void> restorePersona(String personaId) async {
    await patchData<Map<String, dynamic>>(
      '/user-preferences/tones-personas/persona/$personaId/restore',
      fromJson: (json) => json as Map<String, dynamic>,
    );
  }
}
