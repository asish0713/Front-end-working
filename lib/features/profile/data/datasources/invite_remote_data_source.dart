import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/profile/data/models/invite_response_model.dart';
import 'package:sona_mobile/features/profile/data/models/invitee_model.dart';

abstract class InviteRemoteDataSource {
  Future<InviteResponseModel> inviteContact({
    required String contactType,
    required String contactValue,
  });

  Future<InviteeListModel> getInviteeList();
}

class InviteRemoteDataSourceImpl extends BaseDataSource
    implements InviteRemoteDataSource {
  InviteRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  @override
  Future<InviteResponseModel> inviteContact({
    required String contactType,
    required String contactValue,
  }) async {
    return getData<InviteResponseModel>(
      '/referrals/invite',
      queryParameters: {
        'contactType': contactType,
        'contactValue': contactValue,
      },
      fromJson: (json) =>
          InviteResponseModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<InviteeListModel> getInviteeList() async {
    return getData<InviteeListModel>(
      '/referrals/list',
      fromJson: (json) =>
          InviteeListModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
