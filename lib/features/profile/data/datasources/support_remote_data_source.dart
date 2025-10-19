import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/profile/data/models/faq_model.dart';
import 'package:sona_mobile/features/profile/data/models/getting_started_model.dart';

abstract class SupportRemoteDataSource {
  Future<FaqListModel> getFaqs();
  Future<GettingStartedModel> getGettingStarted();
}

class SupportRemoteDataSourceImpl extends BaseDataSource
    implements SupportRemoteDataSource {
  SupportRemoteDataSourceImpl({required BaseApiClient apiClient})
      : super(apiClient);

  @override
  Future<FaqListModel> getFaqs() async {
    return getData<FaqListModel>(
      '/support/faqs',
      fromJson: (json) => FaqListModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<GettingStartedModel> getGettingStarted() async {
    return getData<GettingStartedModel>(
      '/support/getting-started',
      fromJson: (json) => GettingStartedModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
