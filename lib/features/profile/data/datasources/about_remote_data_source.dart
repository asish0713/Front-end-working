import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/profile/data/models/legal_document_model.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';

abstract class AboutRemoteDataSource {
  Future<LegalDocumentModel> getLegalDocument(LegalDocumentType type);
}

class AboutRemoteDataSourceImpl extends BaseDataSource
    implements AboutRemoteDataSource {
  AboutRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<LegalDocumentModel> getLegalDocument(LegalDocumentType type) async {
    final endpoint = _getEndpointForType(type);
    return getData<LegalDocumentModel>(
      endpoint,
      fromJson: (json) =>
          LegalDocumentModel.fromJson(json as Map<String, dynamic>),
    );
  }

  String _getEndpointForType(LegalDocumentType type) {
    switch (type) {
      case LegalDocumentType.privacyPolicy:
        return '/user/privacy-policy';
      case LegalDocumentType.termsOfUse:
        return '/user/terms-of-use';
      case LegalDocumentType.licenses:
        return '/user/third-party-notices';
    }
  }
}
