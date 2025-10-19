import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/profile/data/models/app_review_model.dart';

abstract class AppReviewRemoteDataSource {
  Future<void> submitReview(AppReviewModel review);
}

class AppReviewRemoteDataSourceImpl extends BaseDataSource
    implements AppReviewRemoteDataSource {
  AppReviewRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<void> submitReview(AppReviewModel review) async {
    await postData<void>(
      '/app-reviews',
      data: review.toJson(),
    );
  }
}
