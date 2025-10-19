import 'package:equatable/equatable.dart';

class AppReviewEntity extends Equatable {
  final int rating;
  final String? title;
  final String? comment;
  final String appVersion;
  final DeviceInfoEntity device;

  const AppReviewEntity({
    required this.rating,
    this.title,
    this.comment,
    required this.appVersion,
    required this.device,
  });

  @override
  List<Object?> get props => [
        rating,
        title,
        comment,
        appVersion,
        device,
      ];
}

class DeviceInfoEntity extends Equatable {
  final String deviceModel;
  final String osVersion;
  final String locale;

  const DeviceInfoEntity({
    required this.deviceModel,
    required this.osVersion,
    required this.locale,
  });

  @override
  List<Object> get props => [deviceModel, osVersion, locale];
}
