import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/persona_builder/data/models/create_persona_request_model.dart';

/// Remote data source for persona builder-related API calls
/// Handles communication with persona builder endpoints
/// Manages categories, traits, and persona creation operations
abstract class PersonaBuilderRemoteDataSource {
  Future<CreatePersonaResponseModel> createPersona(
    CreatePersonaRequestModel request,
  );
}

class PersonaBuilderRemoteDataSourceImpl extends BaseDataSource
    implements PersonaBuilderRemoteDataSource {
  PersonaBuilderRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<CreatePersonaResponseModel> createPersona(
    CreatePersonaRequestModel request,
  ) async {
    return postData<CreatePersonaResponseModel>(
      '/user-preferences/personas',
      data: request.toJson(),
      fromJson: (json) =>
          CreatePersonaResponseModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
