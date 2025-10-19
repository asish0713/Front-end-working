import 'package:sona_mobile/features/profile/domain/entities/app_review_entity.dart';

class AppReviewModel extends AppReviewEntity {
  const AppReviewModel({
    required super.rating,
    super.title,
    super.comment,
    required super.appVersion,
    required super.device,
  });

  Map<String, dynamic> toJson() {
    return {
      'rating': rating,
      if (title?.isNotEmpty == true) 'title': title,
      if (comment?.isNotEmpty == true) 'comment': comment,
      'appVersion': appVersion,
      'device': (device as DeviceInfoModel).toJson(),
    };
  }
}

class DeviceInfoModel extends DeviceInfoEntity {
  const DeviceInfoModel({
    required super.deviceModel,
    required super.osVersion,
    required super.locale,
  });

  Map<String, dynamic> toJson() {
    return {
      'deviceModel': deviceModel,
      'osVersion': osVersion,
      'locale': locale,
    };
  }
}
