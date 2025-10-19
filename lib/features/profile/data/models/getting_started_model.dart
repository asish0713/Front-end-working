import 'package:sona_mobile/features/profile/domain/entities/getting_started_entity.dart';

class GettingStartedModel extends GettingStartedEntity {
  const GettingStartedModel({
    required super.title,
    required super.content,
    required super.lastUpdated,
    required super.version,
    required super.contentType,
  });

  factory GettingStartedModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return GettingStartedModel(
      title: data['title'] as String,
      content: data['content'] as String,
      lastUpdated: DateTime.parse(data['lastUpdated'] as String),
      version: data['version'] as String,
      contentType: data['contentType'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'title': title,
        'content': content,
        'lastUpdated': lastUpdated.toIso8601String(),
        'version': version,
        'contentType': contentType,
      }
    };
  }
}
